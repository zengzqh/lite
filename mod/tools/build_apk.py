#!/usr/bin/env python3
"""Repackage the TikTok Lite GO mod APK from the 3 source zips.

Usage:
  python3 build_apk.py --src <dir with the 3 zips> --work <workdir> [--out out.apk]

Steps:
  1. Collect entries from tiktok.zip / assets.zip / classes附包.zip
  2. Apply overrides: patched AndroidManifest.xml + classes15.dex (with janitor merged)
  3. Write a zipalign-style APK (resources.arsc STORED + 4-byte aligned, required
     for targetSdk >= 30 installs)
  4. (signing) run: java -jar apksigner.jar sign --ks mod/tools/mod-signkey.p12 ...

The manifest patch (axml_edit.py) and the classes15 dex merge (smali) must be run
first; see mod/README.md for the full pipeline.
"""
import argparse
import os
import struct
import sys
import zlib
import zipfile

DOS_TIME = (12 << 11) | (0 << 5) | 0
DOS_DATE = ((2026 - 1980) << 9) | (12 << 5) | 6

SIG_EXTS = (".SF", ".RSA", ".DSA", ".EC")


def norm(entry):
    entry = entry.replace("\\", "/")
    if "/" not in entry:
        return None
    top, rest = entry.split("/", 1)
    return rest or None


def collect_entries(src_dir, patched_manifest, patched_classes15):
    entries = {}

    z = zipfile.ZipFile(os.path.join(src_dir, "tiktok.zip"))
    for info in z.infolist():
        name = norm(info.filename)
        if name is None:
            continue
        if name == "META-INF/MANIFEST.MF" or (
            name.startswith("META-INF/")
            and "/" not in name[len("META-INF/"):]
            and name.endswith(SIG_EXTS)
        ):
            continue  # strip old signature files
        entries[name] = z.read(info.filename)

    z = zipfile.ZipFile(os.path.join(src_dir, "assets.zip"))
    for info in z.infolist():
        name = norm(info.filename)
        if name is None:
            continue
        if name in entries:
            raise SystemExit("duplicate entry: " + name)
        entries[name] = z.read(info.filename)

    z = zipfile.ZipFile(os.path.join(src_dir, "classes附包.zip"))
    for info in z.infolist():
        name = norm(info.filename)
        if name is None:
            continue
        if name in entries:
            raise SystemExit("duplicate entry: " + name)
        entries[name] = z.read(info.filename)

    entries["AndroidManifest.xml"] = open(patched_manifest, "rb").read()
    entries["classes15.dex"] = open(patched_classes15, "rb").read()
    return entries


def entry_order(names):
    def rank(n):
        if n == "AndroidManifest.xml":
            return (0, n)
        if n == "resources.arsc":
            return (1, n)
        if n.endswith(".dex"):
            return (2, n)
        if n.startswith("res/"):
            return (3, n)
        if n.startswith("assets/"):
            return (4, n)
        if n.startswith("lib/"):
            return (5, n)
        if n.startswith("META-INF/"):
            return (6, n)
        return (7, n)
    return sorted(names, key=rank)


def build_zip(entries, out_path):
    out = bytearray()
    central = bytearray()
    offsets = []

    for name in entry_order(entries.keys()):
        data = entries[name]
        crc = zlib.crc32(data) & 0xFFFFFFFF
        usize = len(data)
        nameb = name.encode("utf-8")

        store = name == "resources.arsc"  # must be uncompressed for targetSdk>=30
        if store:
            method = 0
            payload = data
        else:
            method = 8
            co = zlib.compressobj(9, zlib.DEFLATED, -15)
            payload = co.compress(data) + co.flush()
            if len(payload) >= usize:
                method = 0
                payload = data

        align = 4 if method == 0 else 1
        data_start = len(out) + 30 + len(nameb)
        pad = (align - data_start % align) % align
        extra = b"\x00" * pad

        offsets.append(len(out))
        out += struct.pack("<IHHHHHIIIHH", 0x04034B50, 20, 0, method,
                           DOS_TIME, DOS_DATE, crc, len(payload), usize,
                           len(nameb), len(extra))
        out += nameb
        out += extra
        out += payload

        central += struct.pack("<IHHHHHHIIIHHHHHII", 0x02014B50,
                               20, 20, 0, method, DOS_TIME, DOS_DATE, crc,
                               len(payload), usize, len(nameb), 0, 0, 0, 0, 0,
                               offsets[-1])
        central += nameb

    cd_offset = len(out)
    out += central
    out += struct.pack("<IHHHHIIH", 0x06054B50, 0, 0, len(entries),
                       len(entries), len(central), cd_offset, 0)
    with open(out_path, "wb") as f:
        f.write(out)
    return len(out)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True, help="dir containing the 3 source zips")
    ap.add_argument("--work", required=True, help="workdir with patched manifest/dex")
    ap.add_argument("--out", default="tiktok_lite_aligned.apk")
    args = ap.parse_args()

    entries = collect_entries(
        args.src,
        os.path.join(args.work, "AndroidManifest_patched.xml"),
        os.path.join(args.work, "classes15_new.dex"),
    )
    print("entries:", len(entries))
    size = build_zip(entries, args.out)
    print("wrote", args.out, size, "bytes")

    z = zipfile.ZipFile(args.out)
    assert z.testzip() is None
    info = z.getinfo("resources.arsc")
    assert info.compress_type == 0, "arsc must be stored"
    with open(args.out, "rb") as f:
        f.seek(info.header_offset + 26)
        fnlen, exlen = struct.unpack("<HH", f.read(4))
        data_off = info.header_offset + 30 + fnlen + exlen
    assert data_off % 4 == 0, "arsc not aligned"
    print("zip self-check OK; resources.arsc STORED + aligned")


if __name__ == "__main__":
    main()
