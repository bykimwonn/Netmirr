#!/usr/bin/env python3
"""Align uncompressed APK entries like Android SDK's `zipalign -p 4`.

Android requires:
  * `resources.arsc` to be uncompressed and 4-byte aligned (Android 11+ / targetSdk 30+)
  * native `.so` libraries to be uncompressed and 4096-byte page aligned when
    `android:extractNativeLibs="false"` (this app's manifest)

apktool does not zipalign its output, so this step is mandatory before signing;
otherwise PackageInstaller rejects the APK with "App not installed as package
appears to be invalid" (INSTALL_FAILED_INVALID_APK) even after uninstalling.
"""
import os
import struct
import sys
import zipfile

LPH = struct.Struct('<IHHHHHIIIHH')
CDH = struct.Struct('<IHHHHHHIIIHHHHHII')
EOCD = struct.Struct('<IHHHHIIH')


def local_data_offset(path, info):
    with open(path, 'rb') as f:
        f.seek(info.header_offset)
        hdr = f.read(30)
        if len(hdr) < 30 or struct.unpack('<I', hdr[:4])[0] != 0x04034b50:
            raise ValueError(f'bad local header for {info.filename}')
        fn_len, ex_len = struct.unpack('<HH', hdr[26:30])
        return info.header_offset + 30 + fn_len + ex_len


def align(input_apk, output_apk):
    """Rewrite the APK so uncompressed entries are aligned, padding via local
    extra fields (the same technique the Android SDK zipalign tool uses)."""
    PAD_ID = 0xD935
    with zipfile.ZipFile(input_apk) as zin:
        infos = zin.infolist()
    with open(input_apk, 'rb') as fin, open(output_apk, 'wb') as fout:
        cd = bytearray()
        for info in infos:
            name = info.filename.encode('utf-8')
            fin.seek(info.header_offset)
            hdr = fin.read(30)
            fn_len, ex_len = struct.unpack('<HH', hdr[26:30])
            fin.seek(info.header_offset + 30 + fn_len)
            orig_local_extra = fin.read(ex_len)
            data_start = info.header_offset + 30 + fn_len + ex_len
            fin.seek(data_start)
            data = fin.read(info.compress_size)
            if len(data) != info.compress_size:
                raise ValueError(f'short read for {info.filename}')

            alignment = 4096 if (name.endswith(b'.so') and info.compress_type == zipfile.ZIP_STORED) else (4 if info.compress_type == zipfile.ZIP_STORED else 0)
            local_extra = bytearray(orig_local_extra)
            if alignment:
                header_off = fout.tell()
                base = header_off + 30 + len(name) + len(local_extra)
                pad = (-base) % alignment
                if 0 < pad < 4:  # an extra-field header needs 4 bytes; pad a full block instead
                    pad += alignment
                if pad:
                    body = pad - 4
                    local_extra += struct.pack('<HH', PAD_ID, body) + b'\x00' * body
                assert (header_off + 30 + len(name) + len(local_extra)) % alignment == 0
            header_off = fout.tell()

            # The local header now carries real CRC/sizes, so the data descriptor
            # (flag bit 3) is not written; clear the flag to keep the entry self-consistent.
            flags = info.flag_bits & ~0x08
            dosdate = ((info.date_time[0] - 1980) << 9) | (info.date_time[1] << 5) | info.date_time[2]
            dostime = (info.date_time[3] << 11) | (info.date_time[4] << 5) | (info.date_time[5] // 2)
            fout.write(LPH.pack(
                0x04034b50, info.extract_version, flags,
                info.compress_type, dostime, dosdate,
                info.CRC, info.compress_size, info.file_size,
                len(name), len(local_extra),
            ))
            fout.write(name)
            fout.write(bytes(local_extra))
            fout.write(data)

            extra = info.extra or b''
            comment = info.comment or b''
            cd.extend(CDH.pack(
                0x02014b50, info.create_version, info.extract_version,
                flags, info.compress_type, dostime, dosdate,
                info.CRC, info.compress_size, info.file_size,
                len(name), len(extra), len(comment),
                getattr(info, 'disk_num_start', 0), info.internal_attr, info.external_attr,
                header_off,
            ))
            cd.extend(name)
            cd.extend(extra)
            cd.extend(comment)

        cd_offset = fout.tell()
        fout.write(cd)
        fout.write(EOCD.pack(0x06054b50, 0, 0, len(infos), len(infos), len(cd), cd_offset, 0))
    return output_apk


if __name__ == '__main__':
    if len(sys.argv) != 3:
        print('usage: zipalign_apk.py <input.apk> <aligned.apk>', file=sys.stderr)
        sys.exit(2)
    align(sys.argv[1], sys.argv[2])
