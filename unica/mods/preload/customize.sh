# Samsung Internet Browser
# https://play.google.com/store/apps/details?id=com.sec.android.app.sbrowser
INCLUDE_SBROWSER="$(grep -s '^TARGET_INCLUDE_SAMSUNG_INTERNET=' "$SRC_DIR/target/$TARGET_CODENAME/config.sh" | cut -d "=" -f 2 | tr -d '"')"
if [ -z "$INCLUDE_SBROWSER" ]; then
    INCLUDE_SBROWSER=true
fi

if $INCLUDE_SBROWSER; then
    LOG "- Downloading Samsung Internet app"
    DOWNLOAD_FILE "$(GET_GALAXY_STORE_DOWNLOAD_URL "com.sec.android.app.sbrowser")" \
        "$WORK_DIR/system/system/preload/SBrowser/SBrowser.apk"
else
    LOG "- Skipping Samsung Internet app (TARGET_INCLUDE_SAMSUNG_INTERNET=false)"
fi

if [ -d "$WORK_DIR/system/system/preload" ]; then
while IFS= read -r i; do
    i="${i//$WORK_DIR\/system\//}"

    if [ -d "$WORK_DIR/system/$i" ]; then
        SET_METADATA "system" "$i" 0 0 755 "u:object_r:system_file:s0"
    else
        SET_METADATA "system" "$i" 0 0 644 "u:object_r:system_file:s0"
    fi

    if [[ "$i" == *".apk" ]] && \
            ! grep -q "$i" "$WORK_DIR/system/system/etc/vpl_apks_count_list.txt"; then
        LOG "- Adding \"$i\" to /system/system/etc/vpl_apks_count_list.txt"
        EVAL "echo \"$i\" >> \"$WORK_DIR/system/system/etc/vpl_apks_count_list.txt\""
    fi
done <<< "$(find "$WORK_DIR/system/system/preload")"
fi
