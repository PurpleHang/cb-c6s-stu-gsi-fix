#!/system/bin/sh
# This script runs in late_start service mode after boot.
# It uses resetprop to override the desired properties.

resetprop persist.sys.qcom-brightness 1023
resetprop persist.bluetooth.a2dp_offload.disabled true
