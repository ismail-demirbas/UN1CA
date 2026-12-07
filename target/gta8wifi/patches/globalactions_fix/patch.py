import re, sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
pat = re.compile(
    r"(IS_SUPPORT_CAPTURED_BLUR:[^\n]*\n\n"
    r"[^\n]*->isEnabled\(Ljava/lang/Object;\)Z\n\n"
    r"[^\n]*move-result v0\n\n)"
    r"    if-eqz v0, :cond_1\n"
    r"(\n    goto :goto_0\n)")
n = len(pat.findall(s))
if n == 0:
    if re.search(r"IS_SUPPORT_CAPTURED_BLUR:[^\n]*\n\n[^\n]*->isEnabled[^\n]*\n\n[^\n]*move-result v0\n\n    goto :goto_0", s):
        print("it’s already patched")
        sys.exit(0)
    print("ERROR: expected pattern not found")
    sys.exit(1)
if n != 1:
    print("ERROR: %d matching" % n)
    sys.exit(1)
open(p, "w", encoding="utf-8").write(pat.sub(r"\1\2", s, count=1))
print("patched")
