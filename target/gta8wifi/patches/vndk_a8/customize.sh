ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system_ext" "apex/com.android.vndk.v30.apex" 0 0 644 "u:object_r:system_file:s0"
DELETE_FROM_WORK_DIR "system_ext" "apex/com.android.vndk.v34.apex"
LOG "- Patching /system_ext/etc/vintf/manifest.xml"
EVAL "sed -i \"s/version>34/version>30/g\" \"$WORK_DIR/system_ext/etc/vintf/manifest.xml\""
