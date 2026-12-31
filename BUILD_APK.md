# Building & Signing the NetMirror APK

This repository contains an apktool-decompiled Android project (`app.netmirror.nmv2`).
The signed APK is produced from the patched sources with **apktool** + **apksigner**
(APK Signature Schemes v2 and v3; minSdk 24 / targetSdk 35).

## Reproducing the build

Requirements: Java 17+ (JDK or JRE), `apktool.jar` (3.0.3 / 2.9.3), `apksigner.jar`, `keytool`.

```bash
# 1. Rebuild smali + resources + assets into an unsigned APK
java -jar apktool.jar b . -o /tmp/NetMirror_unsigned.apk

# 1b. Align the APK (REQUIRED). apktool does not zipalign, and Android rejects
#     unaligned packages with "App not installed as package appears to be invalid".
#     resources.arsc must be 4-byte aligned and lib/*.so (extractNativeLibs=false)
#     must be 4096-byte aligned and stored uncompressed.
python3 scripts/zipalign_apk.py /tmp/NetMirror_unsigned.apk /tmp/NetMirror_aligned.apk

# 2. Create a signing key (once)
keytool -genkeypair -v -keystore /tmp/netmirror.jks -alias netmirror \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "<password>" -keypass "<password>" \
  -dname "CN=NetMirror, OU=Android, O=NetMirror, L=Harare, ST=Harare, C=ZW"

# 3. Sign with v2 + v3 schemes
java --enable-native-access=ALL-UNNAMED -jar apksigner.jar sign \
  --ks /tmp/netmirror.jks --ks-key-alias netmirror \
  --ks-pass pass:"<password>" --key-pass pass:"<password>" \
  --v2-signing-enabled true --v3-signing-enabled true \
  --out dist/NetMirror_v3.8.6.apk /tmp/NetMirror_unsigned.apk

# 4. Verify
java --enable-native-access=ALL-UNNAMED -jar apksigner.jar verify --verbose NetMirror_v3.8.6.apk
```

In this sandbox (no system JDK/apktool), `jdk4py` (PyPI), `apktool.jar` and
`apksigner.jar` from `@postar/apktool-node` (npm registry) provided the full toolchain.

## Fixes included in v3.8.6 activation-fix

- **Installable package (fixes "App not installed as package appears to be invalid")**:
  the APK is now zipaligned by `scripts/zipalign_apk.py` before signing.
  The previous build left `resources.arsc` and native libraries unaligned, which
  PackageInstaller rejects on Android 11+. Signing uses the same key as the previous
  build, so updating an existing install of that build works in place.

- **Activation stage always proceeds** (`assets/enhancer.js`, `checkAndBypassAd`):
  real server diagnostics (HTTP status / fetch error), `Test connection` and
  `Continue to app` controls, no endless auto-reload loop, automatic fail-safe
  when `userver.<domain>` or `/mobile/verify2.php` is unavailable, rate-limited,
  or when `data-addhash` disappears. A session-scoped deferral notice offers
  `Verify now` and `Offline library`, and re-entry into the blocking loader is
  prevented for the rest of the session.
- **Updated outdated Android sources** to the v3.8.6 upstream codebase
  (native settings/download/display improvements, faster verification timing,
  1080p stream probe, multi-episode downloads, Skia tile blanking fix).
- **Stale domain fix**: `net52.cc` -> `net89.cc` in `UIEnhancer.smali`
  (cookie cleanup) and `NMDownloadManager.smali` (default referer).
- **Android 15 edge-to-edge safe-area fix** (`MainActivity.smali`,
  `NetMirrorBridge.smali`, `res/values*/styles.xml`, `assets/nm_intro.html`,
  `assets/offline.html`, `assets/enhancer.js`).
- **Consistent version metadata**: versionName `3.8.6`, versionCode `386`,
  `NM_VERSION = '3.8.6'`, `NM_BUILD = 386`, `NM_CHANNEL = 'Stable'`,
  and `NetMirror-Android/3.8.6` User-Agent.
