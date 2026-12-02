add_prop() {
    sed -i "/^$2=/d" "$1"
    echo "$2=$3" >> "$1"
}
add_prop "$WORK_DIR/vendor/build.prop" ro.surface_flinger.supports_background_blur 0
add_prop "$WORK_DIR/product/etc/build.prop" persist.sysui.disableBlur 1
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_CAPTURED_BLUR" "FALSE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_PARTIAL_BLUR" "FALSE"
unset -f add_prop
# vendor blur
for k in CAPTURED_BLUR PARTIAL_BLUR; do
  sed -i "s|\(<SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_${k}>\)[^<]*|\1FALSE|" \
    "$WORK_DIR/vendor/etc/floating_feature.xml"
done
