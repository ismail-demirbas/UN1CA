EVAL "sed -i '/system_mtk_bluetooth_prop/s/^vendor\.bluetooth\.[[:space:]]/#MTK: &/' \"$WORK_DIR/system_ext/etc/selinux/system_ext_property_contexts\"" || exit 1
EVAL "python3 -I \"$MODPATH/dedup.py\" \"$WORK_DIR\" --apply" || exit 1
