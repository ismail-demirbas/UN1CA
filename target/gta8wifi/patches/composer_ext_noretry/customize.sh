python3 - "$WORK_DIR/system_ext/lib64/libcomposer_ext.so" <<'PYEOF'
import sys
p = sys.argv[1]
off = 0x15950
old = bytes.fromhex("ffc306d1fd7b15a9")
new = bytes.fromhex("00008012c0035fd6")
with open(p, "r+b") as f:
    f.seek(off)
    cur = f.read(8)
    if cur == new:
        print("[=] composer_ext zaten yamali")
    elif cur == old:
        f.seek(off)
        f.write(new)
        print("[+] composer_ext ClientImpl::Init yamalandi")
    else:
        print("[!] beklenmeyen bayt: " + cur.hex())
        sys.exit(1)
PYEOF
