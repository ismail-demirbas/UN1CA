import sys
from pathlib import Path
W, apply = Path(sys.argv[1]), "--apply" in sys.argv
files = [("system/system/etc/selinux/plat_property_contexts", False),
         ("system_ext/etc/selinux/system_ext_property_contexts", False),
         ("product/etc/selinux/product_property_contexts", False),
         ("vendor/etc/selinux/vendor_property_contexts", True),
         ("odm/etc/selinux/odm_property_contexts", True)]
seen = {}
for rel, editable in files:
    p = W / rel
    if not p.is_file():
        continue
    lines = p.read_text(errors="surrogateescape").split("\n")
    for i, l in enumerate(lines):
        a = l.split()
        if not a or a[0].startswith("#"):
            continue
        key = (a[0], "exact" if len(a) > 2 and a[2] == "exact" else "prefix")
        if key in seen:
            tag = "SIL" if editable else "DOKUNULMADI"
            print(f"{tag} {rel}:{i+1} {key[0]} [{key[1]}] {a[1]} <-> {seen[key]}")
            if editable:
                lines[i] = "#DUP: " + l
        else:
            seen[key] = f"{rel} {a[1]}"
    if apply and editable:
        p.write_text("\n".join(lines), errors="surrogateescape")
