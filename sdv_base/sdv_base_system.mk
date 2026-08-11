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

# sdv_base_system.mk defines the base SDV elements installed on the system partition.
# This separation ensures strict partition boundary enforcement for GSI compliance.

# SDV base packages required to be installed into the target are placed here.
# These include any SDV components that are required for an Android based target
# (including SDV Core) to work with other SDV targets (eg: as VMs in a multi-VM
# environment). Currently this comprises of the SDV specific connectivity
# components (vsock, ipv4, etc.). SDV Comms stack components (SDV Service
# Discovery, Data Tunnel, etc., with the exception of agents, which are included
# starting from sdv_core_base).

# TODO: b/415334868 - Investigate/prune the list SDV_BASE_SERVICES_PACKAGES.
# It is possible that some of these items might not be actually needed in IVI
SDV_BASE_SERVICES_PACKAGES += \
    init_open_dice \
    check_sdv_dice_chain \
    vvmtruststore.rc \
    rpcagent \
    libsdv_authz_policy \
    libsdv_comms_ctx_impl \
    libsdv_comms_dt \
    libsdv_comms_id \
    libsdv_comms_sd \
    libsdv_dt_core \
    libsdv_status

# Command line tools to help with development and manual testing.
SDV_BASE_SERVICES_HOST_PACKAGES += \
    sdv-cf \
    sdv-avb-lock \
    sdv-provision-dev-mesh \
    vsidl_rc_generator \
    vsidlc \
    vvmconfig_generator \

PRODUCT_PACKAGES += $(SDV_BASE_SERVICES_PACKAGES)

PRODUCT_HOST_PACKAGES += $(SDV_BASE_SERVICES_HOST_PACKAGES)

include device/google/sdv/sdv_base/vvmtruststore/vvmtruststore.mk

PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_base/init_authz_property.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init_authz_property.rc
