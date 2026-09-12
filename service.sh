#!/system/bin/sh
#
# CB-C6s-STU GSI Fix - Late-Start Service Script
#
# Re-applies the GSI compatibility properties with resetprop after boot:
# unlocks the full Qualcomm brightness range and disables Bluetooth A2DP
# offload. Runs in Magisk late_start service mode.
#
# Authors:
# Dr. TeaBread <teabread233@126.com> @LinearTeam
#
# Copyright (C) 2026 Evarentha
# SPDX-License-Identifier: MIT
#

resetprop persist.sys.qcom-brightness 1023
resetprop persist.bluetooth.a2dp_offload.disabled true
