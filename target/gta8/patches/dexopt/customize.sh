# perf_tune: dexopt modlari speed-profile
SET_PERF_PROP() {
    local KEY="$1" VAL="$2" FOUND=0 F
    for F in "$WORK_DIR/system/system/build.prop" "$WORK_DIR/product/etc/build.prop" "$WORK_DIR/system_ext/etc/build.prop" "$WORK_DIR/vendor/build.prop" "$WORK_DIR/vendor/etc/build.prop" "$WORK_DIR/odm/etc/build.prop" "$WORK_DIR/odm/build.prop"; do
        [ -f "$F" ] || continue
        if grep -q "^${KEY}=" "$F"; then
            sed -i "s|^${KEY}=.*|${KEY}=${VAL}|" "$F"
            FOUND=1
        fi
    done
    if [ "$FOUND" = 0 ]; then
        F="$WORK_DIR/system/system/build.prop"
        [ -n "$(tail -c1 "$F")" ] && echo >> "$F"
        echo "${KEY}=${VAL}" >> "$F"
    fi
    echo "perf_tune: ${KEY}=${VAL}"
}

SET_PERF_PROP "pm.dexopt.boot-after" "speed-profile"
SET_PERF_PROP "pm.dexopt.ab-ota" "speed-profile"
SET_PERF_PROP "pm.dexopt.first-boot" "speed-profile"
SET_PERF_PROP "pm.dexopt.post-boot" "speed-profile"
SET_PERF_PROP "pm.dexopt.inactive" "speed-profile"
SET_PERF_PROP "pm.dexopt.cmdline" "speed-profile"
SET_PERF_PROP "pm.dexopt.install" "speed-profile"
SET_PERF_PROP "pm.dexopt.install-bulk" "speed-profile"
SET_PERF_PROP "pm.dexopt.install-bulk-downgraded" "speed-profile"
SET_PERF_PROP "pm.dexopt.install-bulk-secondary" "speed-profile"
SET_PERF_PROP "pm.dexopt.install-bulk-secondary-downgraded" "speed-profile"
SET_PERF_PROP "pm.dexopt.bg-dexopt" "speed-profile"
SET_PERF_PROP "pm.dexopt.boot-after-ota" "speed-profile"
