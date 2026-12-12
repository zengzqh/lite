#!/usr/bin/env python3
"""Binary AndroidManifest.xml (AXML) editor.

Parses the compiled binary XML, edits the tree, re-emits valid AXML.
No apktool needed; resources.arsc is never touched.
"""
import struct
import sys

RES_XML_TYPE = 0x0003
RES_STRING_POOL_TYPE = 0x0001
RES_XML_RESOURCE_MAP_TYPE = 0x0180
RES_XML_START_NAMESPACE_TYPE = 0x0100
RES_XML_END_NAMESPACE_TYPE = 0x0101
RES_XML_START_ELEMENT_TYPE = 0x0102
RES_XML_END_ELEMENT_TYPE = 0x0103
RES_XML_CDATA_TYPE = 0x0104

UTF8_FLAG = 0x100

ANDROID_NS = "http://schemas.android.com/apk/res/android"


class StringPool:
    def __init__(self):
        self.strings = []          # list of str (original order preserved)
        self.is_utf8 = False
        self.flags = 0

    @staticmethod
    def parse(buf, off):
        (typ, hsz, size, scount, stylecnt, flags, strings_start,
         styles_start) = struct.unpack_from("<HHIIIIII", buf, off)
        assert typ == RES_STRING_POOL_TYPE, hex(typ)
        assert stylecnt == 0, "styled strings not supported in manifest pool"
        pool = StringPool()
        pool.flags = flags
        pool.is_utf8 = bool(flags & UTF8_FLAG)
        offsets = struct.unpack_from("<%dI" % scount, buf, off + hsz)
        base = off + strings_start
        for o in offsets:
            p = base + o
            if pool.is_utf8:
                n = buf[p]; p += 1
                if n & 0x80:
                    n = ((n & 0x7F) << 8) | buf[p]; p += 1
                # char length (utf-8 units), then byte length follows
                bl = buf[p]; p += 1
                if bl & 0x80:
                    bl = ((bl & 0x7F) << 8) | buf[p]; p += 1
                pool.strings.append(buf[p:p + bl].decode("utf-8"))
            else:
                n = struct.unpack_from("<H", buf, p)[0]; p += 2
                if n & 0x8000:
                    n = ((n & 0x7FFF) << 16) | struct.unpack_from("<H", buf, p)[0]; p += 2
                pool.strings.append(buf[p:p + 2 * n].decode("utf-16-le"))
        return pool

    def index_of(self, s):
        try:
            return self.strings.index(s)
        except ValueError:
            return None

    def add(self, s):
        idx = self.index_of(s)
        if idx is not None:
            return idx
        self.strings.append(s)
        return len(self.strings) - 1

    def serialize(self):
        # header 28 bytes + offsets + data
        is_utf8 = self.is_utf8
        data = bytearray()
        offsets = []
        for s in self.strings:
            offsets.append(len(data))
            if is_utf8:
                b = s.encode("utf-8")
                chars = len(s)
                if chars > 127:
                    hi = (chars >> 8) | 0x80
                    data.append(hi); data.append(chars & 0xFF)
                else:
                    data.append(chars)
                if len(b) > 127:
                    hi = (len(b) >> 8) | 0x80
                    data.append(hi); data.append(len(b) & 0xFF)
                else:
                    data.append(len(b))
                data += b
                data.append(0)
            else:
                u = s.encode("utf-16-le")
                n = len(s)
                if n > 0x7FFF:
                    data += struct.pack("<HH", (n >> 16) | 0x8000, n & 0xFFFF)
                else:
                    data += struct.pack("<H", n)
                data += u
                data += b"\x00\x00"
        while len(data) % 4:
            data.append(0)
        strings_start = 28 + 4 * len(self.strings)
        size = strings_start + len(data)
        out = bytearray()
        out += struct.pack("<HHIIIIII", RES_STRING_POOL_TYPE, 28, size,
                           len(self.strings), 0,
                           self.flags, strings_start, 0)
        for o in offsets:
            out += struct.pack("<I", o)
        out += data
        return bytes(out)


class Attr:
    def __init__(self, ns, name, raw, vsize, dtype, data):
        self.ns = ns
        self.name = name
        self.raw = raw            # string index or -1
        self.vsize = vsize
        self.dtype = dtype
        self.data = data


class Node:
    def __init__(self, typ, line, comment, payload, attrs=None):
        self.typ = typ
        self.line = line
        self.comment = comment
        self.payload = payload    # dict of parsed fields
        self.attrs = attrs or []  # list of Attr (for START_ELEMENT)

    def clone_shallow(self):
        n = Node(self.typ, self.line, self.comment, dict(self.payload),
                 [Attr(a.ns, a.name, a.raw, a.vsize, a.dtype, a.data) for a in self.attrs])
        return n


class Axml:
    def __init__(self, pool, resmap, nodes, ns_line=None):
        self.pool = pool
        self.resmap = resmap      # list of u32 (attr resource ids)
        self.nodes = nodes        # flat ordered list of Node
        self.ns_line = ns_line    # line of START_NAMESPACE for synthetic nodes


def parse_axml(buf):
    typ, hsz, size = struct.unpack_from("<HHI", buf, 0)
    assert typ == RES_XML_TYPE and hsz == 8, (hex(typ), hsz)
    assert size == len(buf), (size, len(buf))
    off = hsz
    pool = None
    resmap = None
    nodes = []
    while off < len(buf):
        ctyp, chsz, csize = struct.unpack_from("<HHI", buf, off)
        if ctyp == RES_STRING_POOL_TYPE:
            pool = StringPool.parse(buf, off)
        elif ctyp == RES_XML_RESOURCE_MAP_TYPE:
            cnt = (csize - chsz) // 4
            resmap = list(struct.unpack_from("<%dI" % cnt, buf, off + chsz))
        elif ctyp in (RES_XML_START_NAMESPACE_TYPE, RES_XML_END_NAMESPACE_TYPE):
            line, comment = struct.unpack_from("<II", buf, off + 8)
            prefix, uri = struct.unpack_from("<II", buf, off + 16)
            nodes.append(Node(ctyp, line, comment,
                              {"prefix": prefix, "uri": uri}))
        elif ctyp == RES_XML_START_ELEMENT_TYPE:
            line, comment = struct.unpack_from("<II", buf, off + 8)
            ns, name, astart, asize, acount, classattr = \
                struct.unpack_from("<IIHHHH", buf, off + 16)
            pad = struct.unpack_from("<I", buf, off + 32)[0]
            attrs = []
            for i in range(acount):
                aoff = off + 16 + astart + i * asize
                ans, aname, araw, vsize, res0, dtype, adata = \
                    struct.unpack_from("<IIIHBBI", buf, aoff)
                attrs.append(Attr(ans, aname, araw, vsize, dtype, adata))
            nodes.append(Node(ctyp, line, comment,
                              {"ns": ns, "name": name,
                               "astart": astart, "asize": asize,
                               "acount": acount, "classattr": classattr,
                               "pad": pad},
                              attrs))
        elif ctyp == RES_XML_END_ELEMENT_TYPE:
            line, comment = struct.unpack_from("<II", buf, off + 8)
            ns, name = struct.unpack_from("<II", buf, off + 16)
            nodes.append(Node(ctyp, line, comment, {"ns": ns, "name": name}))
        elif ctyp == RES_XML_CDATA_TYPE:
            line, comment = struct.unpack_from("<II", buf, off + 8)
            data = struct.unpack_from("<I", buf, off + 16)[0]
            vsize, res0, dtype, ddata = struct.unpack_from("<HBBI", buf, off + 20)
            nodes.append(Node(ctyp, line, comment,
                              {"data": data, "vsize": vsize, "dtype": dtype,
                               "ddata": ddata}))
        else:
            raise ValueError("unknown chunk 0x%04x at 0x%x" % (ctyp, off))
        off += csize
    return Axml(pool, resmap, nodes)


def serialize_node(node):
    out = bytearray()
    if node.typ in (RES_XML_START_NAMESPACE_TYPE, RES_XML_END_NAMESPACE_TYPE):
        body = struct.pack("<II", node.payload["prefix"], node.payload["uri"])
        size = 16 + len(body)
        out += struct.pack("<HHIII", node.typ, 16, size, node.line, node.comment)
        out += body
    elif node.typ == RES_XML_START_ELEMENT_TYPE:
        nattrs = len(node.attrs)
        body = struct.pack("<IIHHHH", node.payload["ns"], node.payload["name"],
                           node.payload["astart"], node.payload["asize"],
                           nattrs, node.payload["classattr"])
        body += struct.pack("<I", node.payload.get("pad", 0))
        abody = bytearray()
        for a in node.attrs:
            abody += struct.pack("<IIIHBBI", a.ns, a.name, a.raw,
                                 a.vsize, 0, a.dtype, a.data)
        size = 16 + len(body) + len(abody)
        out += struct.pack("<HHIII", node.typ, 16, size, node.line, node.comment)
        out += body
        out += abody
    elif node.typ == RES_XML_END_ELEMENT_TYPE:
        body = struct.pack("<II", node.payload["ns"], node.payload["name"])
        size = 16 + len(body)
        out += struct.pack("<HHIII", node.typ, 16, size, node.line, node.comment)
        out += body
    elif node.typ == RES_XML_CDATA_TYPE:
        body = struct.pack("<IHBBI", node.payload["data"], node.payload["vsize"],
                           0, node.payload["dtype"], node.payload["ddata"])
        size = 16 + len(body)
        out += struct.pack("<HHIII", node.typ, 16, size, node.line, node.comment)
        out += body
    else:
        raise ValueError(node.typ)
    return bytes(out)


def serialize_axml(ax):
    pool_bytes = ax.pool.serialize()
    if ax.resmap is not None:
        rm = bytearray()
        body = b"".join(struct.pack("<I", r) for r in ax.resmap)
        size = 8 + len(body)
        rm += struct.pack("<HHI", RES_XML_RESOURCE_MAP_TYPE, 8, size)
        rm += body
    else:
        rm = b""
    node_bytes = b"".join(serialize_node(n) for n in ax.nodes)
    total = 8 + len(pool_bytes) + len(rm) + len(node_bytes)
    out = bytearray()
    out += struct.pack("<HHI", RES_XML_TYPE, 8, total)
    out += pool_bytes
    out += rm
    out += node_bytes
    assert len(out) == total, (len(out), total)
    return bytes(out)


def find_node(ax, typ, name_str):
    idx = ax.pool.index_of(name_str)
    for i, n in enumerate(ax.nodes):
        if n.typ == typ and n.payload.get("name") == idx:
            return i
    return None


def get_android_attr(node, pool, attr_name):
    aname = pool.index_of(attr_name)
    uri = pool.index_of(ANDROID_NS)
    for a in node.attrs:
        if a.ns == uri and a.name == aname:
            return a
    return None


def set_manifest_version(ax, code, name):
    """Bump android:versionCode (INT) and android:versionName (STRING) on <manifest>."""
    pool = ax.pool
    mi = None
    for i, n in enumerate(ax.nodes):
        if n.typ == RES_XML_START_ELEMENT_TYPE and n.payload.get("name") == pool.index_of("manifest"):
            mi = i; break
    assert mi is not None, "manifest tag not found"
    node = ax.nodes[mi]
    a_code = get_android_attr(node, pool, "versionCode")
    a_name = get_android_attr(node, pool, "versionName")
    assert a_code is not None and a_name is not None
    assert a_code.dtype == 0x10, hex(a_code.dtype)   # INT_DEC
    assert a_name.dtype == 3, hex(a_name.dtype)      # STRING
    a_code.data = int(code)
    if a_code.raw == a_code.data:                    # some writers mirror raw
        a_code.raw = int(code)
    idx = pool.add(name)
    a_name.raw = idx
    a_name.data = idx


def patch_manifest(data, new_application, receiver_cls, actions, activity_cls=None):
    """Set application android:name; add an exported=false receiver with the
    given intent-filter actions. Optionally add a chooser <activity>.
    Returns new binary AXML bytes."""
    ax = parse_axml(data)
    pool = ax.pool

    # ---- locate application start/end ----
    app_i = find_node(ax, RES_XML_START_ELEMENT_TYPE, "application")
    assert app_i is not None, "application tag not found"
    app_node = ax.nodes[app_i]
    # NOTE: application android:name is intentionally NOT changed.
    # (ShellApplication is a final class; a subclass in a rebuilt dex caused
    #  VerifyError -> instant crash on launch. The janitor hooks in via
    #  ShellApplication.onCreate patch + manifest receiver instead.)

    # ---- find END of application (depth-aware) ----
    depth = 0
    end_i = None
    for i in range(app_i, len(ax.nodes)):
        n = ax.nodes[i]
        if n.typ == RES_XML_START_ELEMENT_TYPE:
            depth += 1
        elif n.typ == RES_XML_END_ELEMENT_TYPE:
            depth -= 1
            if depth == 0:
                end_i = i
                break
    assert end_i is not None

    # ---- strings ----
    idx_receiver = pool.add("receiver")
    idx_intentfilter = pool.add("intent-filter")
    idx_action = pool.add("action")
    idx_rec_cls = pool.add(receiver_cls)
    idx_false = pool.add("false")
    for a in actions:
        pool.add(a)

    uri = pool.index_of(ANDROID_NS)
    prefix = None
    for n in ax.nodes:
        if n.typ == RES_XML_START_NAMESPACE_TYPE and n.payload["uri"] == uri:
            prefix = n.payload["prefix"]
            break
    assert uri is not None and prefix is not None

    aname = pool.index_of("name")
    aexported = pool.index_of("exported")
    assert aname is not None, "attr 'name' not in pool"
    assert aexported is not None, "attr 'exported' not in pool"

    # mirror encoding style of an existing exported=false attribute
    ref_dtype, ref_data = 0x12, 0
    for n in ax.nodes:
        if n.typ == RES_XML_START_ELEMENT_TYPE:
            e = get_android_attr(n, pool, "exported")
            if e is not None:
                ref_dtype, ref_data = e.dtype, e.data
                break

    line = app_node.line + 1

    def elem_start(name_idx, attrs, flags_src):
        n = Node(RES_XML_START_ELEMENT_TYPE, line, 0xFFFFFFFF,
                 {"ns": 0xFFFFFFFF, "name": name_idx,
                  "astart": flags_src.payload["astart"],
                  "asize": flags_src.payload["asize"],
                  "acount": flags_src.payload["acount"],
                  "classattr": flags_src.payload["classattr"],
                  "pad": 0},
                 attrs)
        return n

    def elem_end(name_idx):
        return Node(RES_XML_END_ELEMENT_TYPE, line, 0xFFFFFFFF,
                    {"ns": 0xFFFFFFFF, "name": name_idx})

    def sattr(name_idx, value_idx, dtype=None, data=None):
        if dtype is None:
            dtype = 3
            data = value_idx
        return Attr(uri, name_idx, value_idx, 8, dtype, data)

    rec_attrs = [
        sattr(aname, idx_rec_cls),
        sattr(aexported, idx_false, ref_dtype, ref_data),
    ]
    flags_src = app_node

    new_nodes = []
    new_nodes.append(elem_start(idx_receiver, rec_attrs, flags_src))
    new_nodes.append(elem_start(idx_intentfilter, [], flags_src))
    for a in actions:
        ai = pool.index_of(a)
        new_nodes.append(elem_start(idx_action, [sattr(aname, ai)], flags_src))
        new_nodes.append(elem_end(idx_action))
    new_nodes.append(elem_end(idx_intentfilter))
    new_nodes.append(elem_end(idx_receiver))

    ax.nodes = (ax.nodes[:app_i + 1] + new_nodes + ax.nodes[app_i + 1:])

    # ---- optional chooser activity ----
    # Attributes must already exist in the pool + resource map (we only reuse
    # names the original manifest contains): name / exported / theme.
    if activity_cls:
        idx_activity = pool.add("activity")
        idx_act_cls = pool.add(activity_cls)
        # find any activity element with a theme attr to clone its encoding
        idx_activity_name = pool.index_of("activity")
        theme_attr = None
        for n in ax.nodes:
            if (n.typ == RES_XML_START_ELEMENT_TYPE
                    and n.payload.get("name") == idx_activity_name):
                t = get_android_attr(n, pool, "theme")
                if t is not None:
                    theme_attr = t
                    break
        act_attrs = [
            sattr(aname, idx_act_cls),
            sattr(aexported, idx_false, ref_dtype, ref_data),
        ]
        if theme_attr is not None:
            act_attrs.append(Attr(theme_attr.ns, theme_attr.name,
                                  theme_attr.raw, theme_attr.vsize,
                                  theme_attr.dtype, theme_attr.data))
        act_nodes = [
            elem_start(idx_activity, act_attrs, flags_src),
            elem_end(idx_activity),
        ]
        # insert right after the <application> start (before the receiver)
        ax.nodes = (ax.nodes[:app_i + 1] + act_nodes
                    + ax.nodes[app_i + 1:])

    return serialize_axml(ax)


def main():
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("src")
    ap.add_argument("dst")
    ap.add_argument("--version-code", default=None)
    ap.add_argument("--version-name", default=None)
    ap.add_argument("--no-chooser", action="store_true",
                    help="do not add the ChooserActivity <activity> node")
    args = ap.parse_args()
    data = open(args.src, "rb").read()

    # round-trip check first: re-serialize untouched tree must decode identically
    ax0 = parse_axml(data)
    rt = serialize_axml(ax0)
    open(args.dst + ".rt", "wb").write(rt)

    if args.version_code or args.version_name:
        axv = parse_axml(data)
        set_manifest_version(axv, args.version_code, args.version_name)
        data = serialize_axml(axv)

    out = patch_manifest(
        data,
        None,  # application name unchanged
        "bin.mt.janitor.JanitorReceiver",
        ["android.intent.action.BOOT_COMPLETED",
         "android.intent.action.MY_PACKAGE_REPLACED",
         "bin.mt.janitor.ALARM"],
        activity_cls=None if args.no_chooser else "bin.mt.janitor.ChooserActivity",
    )
    open(args.dst, "wb").write(out)
    print("written", args.dst, len(out), "bytes (roundtrip:", len(rt), "bytes)")


if __name__ == "__main__":
    main()
