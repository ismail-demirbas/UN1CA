# shellcheck disable=SC2034
SKIPUNZIP=1
DECODE_APK "system" "system/framework/framework.jar" || ABORT "framework.jar decode"
F="$(find "$APKTOOL_DIR/system/framework/framework.jar" -name "GlobalActionsContentView.smali" -path "*globalactions/presentation/view*" 2> /dev/null | head -n 1)"
if [ -z "$F" ]; then
    ABORT "GlobalActionsContentView.smali bulunamadi (framework.jar apktool directory does not exist)"
fi
LOG "- Patching GlobalActionsContentView background view creation (blur off crash)"
if ! OUT="$(python3 "$MODPATH/patch.py" "$F")"; then
    ABORT "globalactions_fix: $OUT"
fi
PATCHED=true
