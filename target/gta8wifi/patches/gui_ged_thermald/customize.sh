: "${WORK_DIR:?WORK_DIR tanimsiz}"
python3 - "$WORK_DIR" <<'PY'
import sys, glob, re
w = sys.argv[1]

for f in glob.glob(w + "/vendor/etc/init/*.rc"):
    s = open(f, errors="ignore").read()
    m = re.search(r"^service thermald [^\n]*\n(?:[ \t]+[^\n]*\n)*", s, re.M)
    if m and "oneshot" not in m.group(0):
        s = s[:m.end()] + "    oneshot\n" + s[m.end():]
        open(f, "w").write(s)
PY
