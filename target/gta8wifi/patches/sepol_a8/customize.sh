F="$WORK_DIR/system_ext/etc/selinux/system_ext_sepolicy.cil"
grep -q "gta8wifi_a8_rules" "$F" || cat >> "$F" <<'CIL'
; gta8wifi_a8_rules
(allow thermald vendor_file (dir (search getattr)))
(allow thermald vendor_file (file (read open getattr map execute)))
(allow hal_thermal_ext sysfs_temperature_file (file (read open getattr)))
(allow hal_audio_default persist_data_file (dir (search getattr)))
(allow hal_gnss_default self (netlink_kobject_uevent_socket (create bind setopt read write getattr)))
(allow vendor_perfservice hwservicemanager_prop (file (read getattr open map)))
(allow vold metadata_file (dir (create read write open getattr setattr search add_name remove_name rename reparent rmdir)))
(allow vold metadata_file (file (create read write open getattr setattr append unlink rename ioctl lock map)))
(allow lpm gpu_device (chr_file (read write open getattr ioctl map)))
(allow lpm sysfs (file (read write open getattr)))
(allow lpm proc_bus_input (file (read open getattr)))
CIL
