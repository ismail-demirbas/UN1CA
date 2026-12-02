: "${WORK_DIR:?WORK_DIR tanimsiz}"
python3 - "$WORK_DIR" <<'PY'
import sys, glob, re
w = sys.argv[1]

# libgui GedKpiDebug onAcquire/onDequeue/onQueue -> mov w0,#0; ret (vaddr == file offset)
p = w + "/system/system/lib64/libgui.so"
patches = {
    0x14e4e0: ("480040f9c80100b4091840f9690200b4", "00008052c0035fd6091840f9690200b4"),
    0x14e550: ("fd7bbda9f65701a9f44f02a9fd030091", "00008052c0035fd6f44f02a9fd030091"),
    0x14e630: ("fd7bbca9f70b00f9f65702a9f44f03a9", "00008052c0035fd6f65702a9f44f03a9"),
}
d = bytearray(open(p, "rb").read())
for o, (a, b) in patches.items():
    a, b = bytes.fromhex(a), bytes.fromhex(b)
    cur = bytes(d[o:o+16])
    if cur == b:
        continue
    if cur != a:
        sys.exit("libgui ofset uyusmuyor: %#x" % o)
    d[o:o+16] = b
open(p, "wb").write(d)

# thermald crash döngüsünü durdur: servis oneshot (yeniden başlatma yok)
for f in glob.glob(w + "/vendor/etc/init/*.rc"):
    s = open(f, errors="ignore").read()
    m = re.search(r"^service thermald [^\n]*\n(?:[ \t]+[^\n]*\n)*", s, re.M)
    if m and "oneshot" not in m.group(0):
        s = s[:m.end()] + "    oneshot\n" + s[m.end():]
        open(f, "w").write(s)
PY
