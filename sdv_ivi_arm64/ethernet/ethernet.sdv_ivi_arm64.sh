#!/system/bin/sh
# Copyright (C) 2026 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Fail on errors
set -e

# The IP 192.168.98.118 is used by Wifi (VirtWifi on eth0 renamed to wlan0).
# SDV uses eth1 in the arm64 config.

# Default host environment expects IP of 192.68.98.3, so default to it.
VMID="$(getprop ro.boot.virt.address 3)"
FIRST_IP="$(getprop ro.boot.virt.static_ip1 "192.168.98.$VMID")"
DEFAULT_GW_IP="$(getprop ro.boot.virt.static_gateway_ip "192.168.98.1")"

# Only one process of `ip` is spawned which executes all the commands
# `route add 224.0.0.0/4 dev eth1` is to enable multicast on eth1 interface (required for SOMEIP SD)
echo "link set eth1 up
addr add '$FIRST_IP/24' dev eth1
route add 224.0.0.0/4 dev eth1" | ip -b -

# Started failing on IVI arm64 recently, does not seem to be mandatory.
echo "skipping on IVI arm64: ip r add default via '$DEFAULT_GW_IP'"

log -t boot-timing -p i "sdv-ethernet-setup has started successfully"
