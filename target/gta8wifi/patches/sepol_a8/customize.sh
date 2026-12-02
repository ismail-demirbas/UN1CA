F="$WORK_DIR/system_ext/etc/selinux/system_ext_sepolicy.cil"
grep -q "gta8wifi_a8_rules" "$F" || cat >> "$F" <<'CIL'
; gta8wifi_a8_rules
(allow thermald vendor_file (dir (search getattr)))
(allow thermald vendor_file (file (read open getattr map execute)))
(allow hal_thermal_ext sysfs_temperature_file (file (read open getattr)))
(allow hal_audio_default persist_data_file (dir (search getattr)))
(allow hal_gnss_default self (netlink_kobject_uevent_socket (create bind setopt read write getattr)))
CIL
