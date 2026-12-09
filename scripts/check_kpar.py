"""
Checks a .kpar archive against the Sysand Index upload requirements
("KPAR archive validation": project metadata, archive layout, size limits,
ZIP structure, file integrity and file safety).

Usage:
    python -I -X utf8 scripts/check_kpar.py output/apollo_11_sysml_v2-1.0.0.kpar

Exit code 0 if every check passes, 1 otherwise. The script only reads the archive.
It cannot check server-side rules (for example that the publisher exists on the index).
"""

import sys, zipfile, json, re, hashlib, posixpath

path = sys.argv[1]
res = []


def chk(name, ok, detail=""):
    res.append((ok, name, detail))


raw = open(path, "rb").read()
z = zipfile.ZipFile(path)
infos = z.infolist()
names = [i.filename for i in infos]

# ---- size and ZIP structure
chk("kpar <= 1 MiB", len(raw) <= 1 << 20, "%d bytes" % len(raw))
chk("entries <= 500", len(infos) <= 500, str(len(infos)))
tot = sum(i.file_size for i in infos)
chk("total uncompressed <= 10 MiB", tot <= 10 << 20, "%d bytes" % tot)
chk("each file <= 2 MiB", all(i.file_size <= 2 << 20 for i in infos), "max %d" % max(i.file_size for i in infos))
ratios = [(i.file_size / i.compress_size if i.compress_size else 0, i.filename) for i in infos if not i.is_dir()]
worst = max(ratios)
chk("compression ratio <= 100", worst[0] <= 100, "worst %.1f (%s)" % worst)
chk("DEFLATE only", all(i.compress_type in (zipfile.ZIP_DEFLATED,) for i in infos if not i.is_dir()),
    str({i.compress_type for i in infos}))
chk("no duplicate names", len(set(names)) == len(names))


def badpath(n):
    return (n.startswith("/") or "\\" in n or re.match(r"^[A-Za-z]:", n) is not None
            or any(p in (".", "..") for p in n.split("/")))


chk("paths clean (no ., .., abs, backslash, drive)", not any(badpath(n) for n in names))
symlinks = [i.filename for i in infos if ((i.external_attr >> 16) & 0o170000) == 0o120000]
chk("no symlinks", not symlinks, str(symlinks))
execbits = [i.filename for i in infos if (i.external_attr >> 16) & 0o111]
chk("no executable permission bits", not execbits, str(execbits[:3]))
nested = [n for n in names if n.lower().endswith((".zip", ".kpar", ".jar"))]
sigs = []
for i in infos:
    if i.is_dir():
        continue
    d = z.read(i.filename)
    h = d[:4]
    if h[:2] == b"MZ" or h == b"\x7fELF" or h[:2] == b"PK" or h[:2] == b"#!" or h in (
            b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe", b"\xca\xfe\xba\xbe", b"\xfe\xed\xfa\xcf", b"\xfe\xed\xfa\xce"):
        sigs.append(i.filename)
chk("no nested archives", not nested and not [s for s in sigs if s.startswith("PK")], str(nested))
chk("no executable/zip/#! signatures", not sigs, str(sigs))

# ---- metadata
proj = json.loads(z.read(".project.json"))
meta = json.loads(z.read(".meta.json"))
chk(".project.json and .meta.json in root", ".project.json" in names and ".meta.json" in names)
pub, nm, ver, lic = proj.get("publisher"), proj.get("name"), proj.get("version"), proj.get("license")
norm = lambda s: re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")
chk("publisher set", bool(pub), "%r -> %r" % (pub, pub and norm(pub)))
chk("name set", bool(nm), "%r -> %r" % (nm, nm and norm(nm)))
semver = r"^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)(-[0-9A-Za-z.-]+)?$"
chk("version SemVer, no build metadata", bool(ver) and re.match(semver, ver) is not None, repr(ver))
chk("license set, <=255 chars", bool(lic) and len(lic) <= 255, repr(lic))
for k in ("website",):
    if k in proj:
        chk(k + " is http(s)", re.match(r"^https?://", proj[k]) is not None)
if "description" in proj:
    chk("description is string", isinstance(proj["description"], str))
for k in ("maintainer", "topic"):
    if k in proj:
        chk(k + " list of strings", isinstance(proj[k], list) and all(isinstance(x, str) for x in proj[k]))
chk("usage entries valid", all(isinstance(u, dict) and "resource" in u for u in proj.get("usage", [])),
    "%d usages" % len(proj.get("usage", [])))
mm = meta.get("metamodel", "")
m = re.match(r"^https://www\.omg\.org/spec/(KerML|SysML)/(\d{4})(\d{2})(\d{2})$", mm)
chk("metamodel pattern + valid month", bool(m) and 1 <= int(m.group(3)) <= 12, mm)

# ---- licenses
spdx_ids = [t for t in re.split(r"[\s()]+", lic or "") if t and t not in ("AND", "OR", "WITH")]
lic_files = [n for n in names if n.startswith("LICENSES/") and n.endswith(".txt")]
want = {"LICENSES/%s.txt" % t for t in spdx_ids}
chk("LICENSES/ has a .txt per license", want <= set(lic_files), str(sorted(want)))
chk("LICENSES/ has no extra .txt", set(lic_files) <= want, str(sorted(set(lic_files) - want)))
ok = True
for n in lic_files:
    try:
        z.read(n).decode("utf-8")
    except UnicodeDecodeError:
        ok = False
chk("LICENSES/*.txt UTF-8", ok)

# ---- allowed files
index, csum = meta.get("index", {}), meta.get("checksum", {})
allowed = {".project.json", ".meta.json", "README.md", "CHANGELOG.md"} | set(lic_files) | set(index.values()) | set(csum)
unknown = [n for n in names if n not in allowed and not n.endswith("/")]
chk("no unknown files in archive", not unknown, str(unknown))

# ---- integrity
chk("all checksum algos SHA256", all(v.get("algorithm") == "SHA256" for v in csum.values()))
bad = [f for f, v in csum.items() if f not in names or hashlib.sha256(z.read(f)).hexdigest() != v.get("value", "").lower()]
chk("hashes match file contents", not bad, str(bad[:3]))
chk("index files are in checksum", set(index.values()) <= set(csum), str(sorted(set(index.values()) - set(csum))[:3]))
chk("checksum/index files present", all(f in names for f in list(csum) + list(index.values())))
want_ext = ".sysml" if "SysML" in mm else ".kerml"
chk("index file extensions match metamodel", all(f.endswith(want_ext) for f in index.values()))
missing = []
for sym, f in index.items():
    txt = z.read(f).decode("utf-8", "replace")
    base = sym.split("::")[-1].strip("'")
    if base not in txt:
        missing.append((sym, f))
chk("each index symbol appears in its file", not missing, str(missing[:3]))
chk("source files covered by checksum", {n for n in names if n.endswith(".sysml")} <= set(csum))

w = max(len(n) for _, n, _ in res)
for ok, n, d in res:
    print(("PASS " if ok else "FAIL ") + n.ljust(w) + "  " + d)
print("\n%d/%d pass" % (sum(o for o, _, _ in res), len(res)))
sys.exit(0 if all(o for o, _, _ in res) else 1)
