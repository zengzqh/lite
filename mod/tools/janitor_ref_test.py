#!/usr/bin/env python3
"""Python mirror of the janitor policy (JanitorRef.java) — validates the algorithm
that will be transcribed 1:1 into smali."""
import os, tempfile, shutil, time

CAP_CACHE = 400 * 1024 * 1024
CAP_LOG   = 50 * 1024 * 1024
AGE_HARD  = 7 * 24 * 3600 * 1000
AGE_SOFT  = 30 * 60 * 1000
AGE_LOG   = 3 * 24 * 3600 * 1000

PASS_AGE, PASS_SOFT, PASS_ALL = 0, 1, 2

def is_cache_name(n):
    s = n.lower()
    return (s in ("cache", "caches", "temp", "tmp") or s.endswith("cache")
            or s.endswith("caches") or s.endswith("_cache") or s.endswith("-cache"))

def is_log_name(n):
    return n.lower() in ("log", "logs", "tlog", "log2", "logs_old")

def sweep(dirpath, now, pass_code, counter):
    """Returns survivor bytes; mirrors JanitorRef.sweep."""
    survivor = 0
    try: kids = os.listdir(dirpath)
    except OSError: return 0
    for k in kids:
        f = os.path.join(dirpath, k)
        if os.path.isdir(f) and not os.path.islink(f):
            survivor += sweep(f, now, pass_code, counter)
        else:
            try: mt = os.path.getmtime(f) * 1000
            except OSError: mt = now
            age = now - mt
            if pass_code == PASS_AGE:   do_del = age > AGE_HARD
            elif pass_code == PASS_SOFT: do_del = age > AGE_SOFT
            else: do_del = True
            if do_del:
                try: os.remove(f); counter[0] += 1
                except OSError: survivor += os.path.getsize(f)
            else:
                try: survivor += os.path.getsize(f)
                except OSError: pass
    return survivor

def clean_cache_root(root, now):
    counter = [0]
    if root is None or not os.path.isdir(root): return 0
    rem = sweep(root, now, PASS_AGE, counter)
    if rem > CAP_CACHE:
        rem = sweep(root, now, PASS_SOFT, counter)
        if rem > CAP_CACHE:
            rem = sweep(root, now, PASS_ALL, counter)
    return counter[0]

def clean_log_root(root, now):
    counter = [0]
    if root is None or not os.path.isdir(root): return 0
    sweep_log(root, now, AGE_LOG, counter)
    if size_of(root) > CAP_LOG: sweep_log(root, now, 0, counter)
    return counter[0]

def sweep_log(d, now, age_limit, counter):
    survivor = 0
    try: kids = os.listdir(d)
    except OSError: return 0
    for k in kids:
        f = os.path.join(d, k)
        if os.path.isdir(f) and not os.path.islink(f):
            survivor += sweep_log(f, now, age_limit, counter)
        else:
            try: mt = os.path.getmtime(f) * 1000
            except OSError: mt = now
            if now - mt > age_limit:
                try: os.remove(f); counter[0] += 1
                except OSError: survivor += os.path.getsize(f)
            else:
                try: survivor += os.path.getsize(f)
                except OSError: pass
    return survivor

def size_of(d):
    t = 0
    try: kids = os.listdir(d)
    except OSError: return 0
    for k in kids:
        f = os.path.join(d, k)
        if os.path.isdir(f) and not os.path.islink(f): t += size_of(f)
        else:
            try: t += os.path.getsize(f)
            except OSError: pass
    return t

def scan_files_root(root, cache_out, log_out):
    if root is None or not os.path.isdir(root): return
    try: kids = os.listdir(root)
    except OSError: return
    for k in kids:
        sub = os.path.join(root, k)
        if not os.path.isdir(sub) or os.path.islink(sub): continue
        if is_cache_name(k): cache_out.append(sub); continue
        if is_log_name(k): log_out.append(sub); continue
        try: sub2 = os.listdir(sub)
        except OSError: continue
        for k2 in sub2:
            s2 = os.path.join(sub, k2)
            if not os.path.isdir(s2) or os.path.islink(s2): continue
            if is_cache_name(k2): cache_out.append(s2)
            elif is_log_name(k2): log_out.append(s2)

# ---------- tests ----------
fails = 0
def check(ok, what):
    global fails
    print(("PASS " if ok else "FAIL ") + what)
    if not ok: fails += 1

base = tempfile.mkdtemp()
now = time.time() * 1000

# T1 old deleted, fresh kept
cache = os.path.join(base, "cache"); os.makedirs(cache)
old_f = os.path.join(cache, "old.bin"); open(old_f, "wb").write(b"0" * 100); os.utime(old_f, ((now - 8*24*3600*1000)/1000,)*2)
fresh = os.path.join(cache, "fresh.bin"); open(fresh, "wb").write(b"0" * 100)
n = clean_cache_root(cache, now)
check(not os.path.exists(old_f), "T1 old deleted")
check(os.path.exists(fresh), "T1 fresh kept")
check(n == 1, "T1 count=1")

# T2 cap escalation (pass 2 kills >30min-old)
cache2 = os.path.join(base, "cache2"); os.makedirs(cache2)
big = b"0" * (3 * 1024 * 1024)
for i in range(150):
    f = os.path.join(cache2, f"v{i}.bin"); open(f, "wb").write(big)
    mt = (now - 2*3600*1000)/1000 if i < 100 else now/1000
    os.utime(f, (mt, mt))
clean_cache_root(cache2, now)
left = len(os.listdir(cache2))
check(left == 50, f"T2 cap wiped >30min files, left={left}")

# T3 full wipe when still over cap
cache3 = os.path.join(base, "cache3"); os.makedirs(cache3)
for i in range(150):
    f = os.path.join(cache3, f"w{i}.bin"); open(f, "wb").write(big)
    os.utime(f, (now/1000,)*2)
clean_cache_root(cache3, now)
check(len(os.listdir(cache3)) == 0, "T3 full wipe")

# T4 scanFilesRoot + safety
files = os.path.join(base, "files"); os.makedirs(files)
c1 = os.path.join(files, "video_cache"); os.makedirs(c1)
os.makedirs(os.path.join(files, "data"))
c2 = os.path.join(files, "data", "cache"); os.makedirs(c2)
l1 = os.path.join(files, "tlog"); os.makedirs(l1)
keep = os.path.join(files, "downloads"); os.makedirs(keep)
cs, ls = [], []
scan_files_root(files, cs, ls)
check(len(cs) == 2 and c1 in cs and c2 in cs, f"T4 caches found {cs}")
check(len(ls) == 1 and l1 in ls, "T4 logs found")
keep_f = os.path.join(keep, "user.bin"); open(keep_f, "wb").write(b"x")
os.utime(keep_f, ((now - 30*24*3600*1000)/1000,)*2)
for cr in cs: clean_cache_root(cr, now)
for lr in ls: clean_log_root(lr, now)
check(os.path.exists(keep_f), "T4 unrelated dir untouched")

# T5 log cleaning
lo = os.path.join(l1, "old.log"); open(lo, "wb").write(b"0"); os.utime(lo, ((now - 4*24*3600*1000)/1000,)*2)
ln = os.path.join(l1, "new.log"); open(ln, "wb").write(b"0")
clean_log_root(l1, now)
check(not os.path.exists(lo) and os.path.exists(ln), "T5 logs by age")

# T6: empty/missing root doesn't crash
check(clean_cache_root(None, now) == 0, "T6 null root")
check(clean_cache_root(os.path.join(base, "nonexistent"), now) == 0, "T6 missing root")

print("ALL TESTS PASSED" if fails == 0 else f"FAILURES: {fails}")
exit(0 if fails == 0 else 1)
