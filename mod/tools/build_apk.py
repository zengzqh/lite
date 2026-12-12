#!/usr/bin/env python3
"""Assemble + align + sign the modified TikTok Lite GO APK from the 3 source zips.

- assets.zip        -> assets/**
- classes附包.zip   -> classes*.dex
- tiktok.zip        -> everything else (manifest, res, lib, resources.arsc, root files)
Overrides: patched AndroidManifest.xml, classes15.dex with the storage janitor merged.
"""
import os
import struct
import sys
import time
import zlib
import zipfile

SRC = "/home/user/lite"
WORK = "/tmp/work"
OUT_UNSIGNED = os.path.join(WORK, "tiktok_lite_unsigned.apk")
OUT_ALIGNED = os.path.join(WORK, "tiktok_lite_aligned.apk")

DOS_TIME = (2026 - 1980) << 9 | 12 << 5 | 6
DOS_DATE = 6 << 11 | 12 << 5 | 6  # fixed timestamp (y/m/d bits)

SIG_EXTS = (".SF", ".RSA", ".DSA", ".EC")


def norm(zipname, entry):
    """Strip the single top-level folder from each source zip."""
    entry = entry.replace("\\", "/")
    top, rest = entry.split("/", 1) if "/" in entry else (entry, "")
    if rest == "":
        return None  # the top-level folder entry itself
    return rest


def collect_entries():
    entries = {}  # name -> (data, method_hint)

    z = zipfile.ZipFile(os.path.join(SRC, "tiktok.zip"))
    for info in z.infolist():
        name = norm("tiktok", info.filename)
        if name is None:
            continue
        if name == "META-INF/MANIFEST.MF" or (
            name.startswith("META-INF/")
            and "/" not in name[len("META-INF/"):]
            and name.endswith(SIG_EXTS)
        ):
            continue  # old signatures
        entries[name] = z.read(info.filename)

    z = zipfile.ZipFile(os.path.join(SRC, "assets.zip"))
    for info in z.infolist():
        name = norm("assets", info.filename)
        if name is None:
            continue
        if name in entries:
            raise SystemExit("duplicate entry: " + name)
        entries[name] = z.read(info.filename)

    z = zipfile.ZipFile(os.path.join(SRC, "classes附包.zip"))
    for info in z.infolist():
        name = norm("classes附包", info.filename)
        if name is None:
            continue
        if name in entries:
            raise SystemExit("duplicate entry: " + name)
        entries[name] = z.read(info.filename)

    # ---- overrides ----
    entries["AndroidManifest.xml"] = open(
        os.path.join(WORK, "AndroidManifest_patched.xml"), "rb").read()
    # v9: drop the 24MB signature-killer payload. ApkSignatureKillerEx uses
    # assets/SignatureKiller/origin.apk only for the native open()-hook
    # (killOpen). Static evidence shows no file-level APK signature
    # verification in this app: no .so contains "APK Sig Block 42" /
    # "META-INF" (except the killer's own lib), no apksig classes, and the
    # only "META-INF/services/" hit is a ServiceLoader lookup. killPM (the
    # PackageManager spoof, base64 cert embedded in classes15.dex) is
    # unaffected. killOpen gracefully skips when the entry is missing.
    entries.pop("assets/SignatureKiller/origin.apk", None)
    # v2: classes15.dex 保持原字节（签名杀手绝不动）；
    #     清理器放入新的 classes16.dex；
    #     classes3.dex 由 classes3_orig 重建（仅 onCreate 注入）。
    entries["classes.dex"] = open(
        os.path.join(WORK, "classes1_new.dex"), "rb").read()
    entries["classes2.dex"] = open(
        os.path.join(WORK, "classes2_new.dex"), "rb").read()
    entries["classes3.dex"] = open(
        os.path.join(WORK, "classes3_new.dex"), "rb").read()
    entries["classes4.dex"] = open(
        os.path.join(WORK, "classes4_new.dex"), "rb").read()
    entries["classes16.dex"] = open(
        os.path.join(WORK, "classes16.dex"), "rb").read()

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
    """Zip writer with zipalign-style layout: STORED entries 4-byte aligned."""
    out = bytearray()
    central = bytearray()
    offsets = []
    n = len(entries)

    order = entry_order(entries.keys())
    for name in order:
        data = entries[name]
        crc = zlib.crc32(data) & 0xFFFFFFFF
        usize = len(data)
        nameb = name.encode("utf-8")

        # resources.arsc (and anything already stored) must be STORED for
        # targetSdk >= 30 installs; everything else deflate.
        store = name == "resources.arsc"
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
    out += struct.pack("<IHHHHIIH", 0x06054B50, 0, 0, n, n, len(central),
                       cd_offset, 0)
    with open(out_path, "wb") as f:
        f.write(out)
    return len(out)


def main():
    entries = collect_entries()
    print("entries:", len(entries))
    size = build_zip(entries, OUT_ALIGNED)
    print("wrote", OUT_ALIGNED, size, "bytes")

    # quick self-check with zipfile
    z = zipfile.ZipFile(OUT_ALIGNED)
    bad = z.testzip()
    assert bad is None, "bad entry: " + bad
    info = z.getinfo("resources.arsc")
    assert info.compress_type == 0, "arsc must be stored"
    # data offset alignment check for arsc
    with open(OUT_ALIGNED, "rb") as f:
        f.seek(info.header_offset + 26)
        fnlen, exlen = struct.unpack("<HH", f.read(4))
        data_off = info.header_offset + 30 + fnlen + exlen
    assert data_off % 4 == 0, "arsc not aligned"
    print("zip self-check OK; arsc stored+aligned at", data_off)


if __name__ == "__main__":
    main()
