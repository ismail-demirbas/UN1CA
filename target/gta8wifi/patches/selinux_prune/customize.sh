python3 - "$WORK_DIR" <<'EOF'
import re, glob, sys
W = sys.argv[1]
declared = set()
for p in ("vendor", "odm"):
    for f in glob.glob(f"{W}/{p}/etc/selinux/*.cil"):
        for l in open(f, errors="ignore"):
            m = re.match(r"\s*\(typeattribute\s+(\S+?)\)\s*$", l)
            if m: declared.add(m.group(1))
for mp in glob.glob(f"{W}/*/etc/selinux/mapping/30.0.cil"):
    keep, n = [], 0
    for l in open(mp):
        m = re.match(r"\s*\(expandtypeattribute\s+\((\S+)\)", l) or re.match(r"\s*\(typeattributeset\s+(\S+_30_0)\s", l)
        if m and m.group(1) not in declared:
            n += 1; continue
        keep.append(l)
    open(mp, "w").writelines(keep)
    print(f"selinux_prune: {mp}: {n} satir silindi")
EOF

python3 - "$WORK_DIR" <<'EOF2'
import re, glob, sys
W = sys.argv[1]
rx = re.compile(r'^\s*\(genfscon\s+(\S+)\s+("[^"]*"|\S+)')
def key(l):
    m = rx.match(l)
    return (m.group(1), m.group(2).strip('"')) if m else None
vend = set()
for p in ("vendor", "odm"):
    for f in glob.glob(f"{W}/{p}/etc/selinux/*.cil"):
        for l in open(f, errors="ignore"):
            k = key(l)
            if k: vend.add(k)
for p in ("system_ext", "product"):
    for f in glob.glob(f"{W}/{p}/etc/selinux/*.cil"):
        keep, n = [], 0
        for l in open(f, errors="ignore"):
            k = key(l)
            if k and k in vend:
                n += 1; continue
            keep.append(l)
        if n:
            open(f, "w").writelines(keep)
            print(f"selinux_prune: {f}: {n} cakisan genfscon silindi")
EOF2
