mkdir -p "$WORK_DIR/vendor/overlay/WifiOnlyOverlay"
cp -f "$MODPATH/files/WifiOnlyOverlay.apk" "$WORK_DIR/vendor/overlay/WifiOnlyOverlay/WifiOnlyOverlay.apk"
SET_METADATA "vendor" "overlay/WifiOnlyOverlay" 0 2000 755 "u:object_r:vendor_overlay_file:s0"
SET_METADATA "vendor" "overlay/WifiOnlyOverlay/WifiOnlyOverlay.apk" 0 0 644 "u:object_r:vendor_overlay_file:s0"
