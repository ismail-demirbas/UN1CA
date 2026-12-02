DELETE_FROM_WORK_DIR "system" "system/saiv"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/saiv" 0 0 755 "u:object_r:system_file:s0"

mkdir -p "$WORK_DIR/vendor/etc"
cp -a "$MODPATH/files/vendor/etc/." "$WORK_DIR/vendor/etc/"

for d in etc/midas etc/singletake etc/singletake/ClarityScorer; do
    SET_METADATA "vendor" "$d" 0 2000 755 "u:object_r:vendor_configs_file:s0"
done
for f in etc/midas/midas_config.json etc/singletake/ClarityScorer/.stub; do
    SET_METADATA "vendor" "$f" 0 0 644 "u:object_r:vendor_configs_file:s0"
done
