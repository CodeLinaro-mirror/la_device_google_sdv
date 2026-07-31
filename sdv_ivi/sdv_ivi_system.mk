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

# Software-Defined Vehicle (SDV) is a headless vehicle Android OS.
# The 'IVI' variant defines the head unit Android OS + SDV components.
#
# sdv_ivi_system.mk defines the SDV IVI elements for the system partition.
# This separation is important for the inclusion in upstream targets that
# enforce GSI Artifact Path Requirements (`require-artifacts-in-path`).

PRODUCT_SYSTEM_PROPERTIES += \
    ro.sdv.profile=ivi

PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_ivi/sdv.agents.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/sdv.agents.rc \
    device/google/sdv/sdv_base/init_authz_property.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init_authz_property.rc

include device/google/sdv/sdv_base/vvmtruststore/vvmtruststore.mk
include device/google/sdv/sdv_base/init_open_dice/init_open_dice.mk

# Install VINTF fragment for IPrivilegedGatewayNetworking
# Otherwise you get such a failure:
# """
# servicemanager: Caller(pid=695,uid=1000,sid=u:r:sdv_ivi_rt_default:s0)
#   Could not find google.sdv.privileged.gatewaynetworking.IPrivilegedGatewayNetworking/default
#   in the VINTF manifest. No alternative instances declared in VINTF.
# """
#
# Ideally it would be put into a vintf_fragment_modules field of the sdv_ivi_rt_service
# rust_binary Soong target. But that doesn't work:
#
# """
# error: vendor/google/sdv/sdv_comms_for_ivi/apex/Android.bp:26:1:
# module "com.android.sdv.comms" variant
# "android_common_cov_com.android.sdv.comms": VINTF fragment
# (etc/vintf/google.sdv.privileged.gatewaynetworking.xml) is not supported in
# updatable APEX.
# """
PRODUCT_PACKAGES += \
    google.sdv.privileged.gatewaynetworking.xml

PRODUCT_PACKAGES += \
    rpcagent \
    sdv_sd_agent_ivi \
    dt_agent_ivi \
    sdv_empty_vsidl_provider_agent_for_ivi \
    sdv_ivi_rt.identity_verifier \
    sdv_ivi_rt.privileged_gateway_networking

PRODUCT_PACKAGES += \
    libsdv_authz_policy \
    libsdv_comms_ctx_impl \
    libsdv_comms_dt \
    libsdv_comms_id \
    libsdv_comms_sd \
    libsdv_dt_core \
    libsdv_status

# Perfetto packages for tracing
PRODUCT_PACKAGES_DEBUG += \
    perfetto \
    traced \
    traced_probes \
    traced_relay

PRODUCT_HOST_PACKAGES += \
    sdv-avb-lock \
    sdv-cf \
    sdv-provision-dev-mesh \
    vsidl_rc_generator \
    vsidlc \
    vvmconfig_generator
