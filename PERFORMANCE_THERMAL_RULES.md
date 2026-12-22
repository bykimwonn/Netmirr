# NetMirror Performance, Battery & Thermal Hygiene Rules (Permanent)

All future updates to NetMirror (Android Mobile, Android TV, and Windows) MUST pass these rules without compromising UI design, Liquid Glass defaults (`160 / 0.00 / 3.00 / 0.00 / 0.88 / 2.8`), or animation smoothness.

## 1. Zero Idle GPU/CPU Loops
- Never run continuous `requestAnimationFrame` loops when an animation has settled or when `document.hidden` is true.
- Never allocate new `Runnable` instances inside `ACTION_MOVE` / `MotionEvent` loops; reuse a single `Runnable` and reschedule idle drops only on `ACTION_UP`/`ACTION_CANCEL`.
- Detach `OnGlobalLayoutListener` observers as soon as their target view is found and synced.

## 2. Smart Compositor & Blur Release
- Disable `backdrop-filter` and `will-change` on **hidden/closed** surfaces (`#jw-jw-settings-menu` when closed, `#nm-floating-dock` and `#exampleModalScrollable` during `body.nm-player-active`).
- Never strip visual blur/glass from visible, active overlays.

## 3. Adaptive Refresh Rate & Playback Cooling
- Drop display refresh rate to `60Hz` during active video playback (`setVideoPlaybackActive(true)`) to cut display/GPU power draw and heat with zero visible drop for 24/30/60fps video.
- Restore the user's preferred `90Hz`/`120Hz`/`Dynamic` mode immediately on player exit (`setVideoPlaybackActive(false)`).

## 4. Adaptive Polling & Network Workers
- Poll download lists at `600ms` **only** while an active download (`downloading`/`queued`/`merging`) is running; back off to `2000ms` when idle, and cancel on detach.
- Cap concurrent HLS segment download workers at `8` with HTTP keep-alive to maximize throughput while preventing modem/SoC thermal spikes.

## 5. Observer Hygiene
- Pause `MutationObserver` callbacks when `document.hidden || body.nm-player-active`, debounce >= `500ms`, and skip DOM builders if the target node already exists.

## 6. Automated Check
Run before every release:
```bash
node scripts/check_thermal_hygiene.mjs
```
