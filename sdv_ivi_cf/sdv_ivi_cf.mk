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
# The sdv_ivi variant is the head unit Android OS + SDV components
#
# sdv_ivi_cf is not meant to be extended by OEM targets. Use sdv_ivi
# instead.

# Don't use device/google/cuttlefish/shared/auto/auto_ethernet
ENABLE_AUTO_ETHERNET := false
# Define the Soong module with VM level permissions
# This module has to be an APEX with id "com.oem.sdv.authz"
SDV_VM_LEVEL_PERMISSIONS_MODULE := com.oem.sdv.authz.allow_all.ivi
ENABLE_SDV_INTEGRATION := true

# Include Display Safety packages and configs. ds_common.mk must be included before aosp_cf.mk
# since both makefiles are adding display_settings.xml using PRODUCT_COPY_FILES +=
# and the first addition will take precedence and be packaged into the build
$(call inherit-product, packages/services/display_safety/service/ivi/ds_common.mk)
$(call inherit-product, device/google/cuttlefish/vsoc_x86_64_only/auto/aosp_cf.mk)

$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance1.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance3.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance1_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance3_2disp.json)

PRODUCT_NAME := sdv_ivi_cf
PRODUCT_DEVICE := sdv_ivi_cf

# TODO: b/510265107 - check if SDV-IVI samples and config on /system can be moved to /product.
# Disable artifact path enforcement, because there are SDV-IVI samples and config on /system that
# is not upstreamed.
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := false

LOCAL_VHAL_PRODUCT_PACKAGE := android.hardware.automotive.vehicle@V1-sdv-emulator-service

TARGET_FS_CONFIG_GEN += device/google/sdv/sdv_ivi_cf/config.fs

# Define the Soong module with VM level permissions
# This module has to be an APEX with id "com.oem.sdv.authz"
SDV_VM_LEVEL_PERMISSIONS_MODULE := com.oem.sdv.authz.allow_all.ivi

include device/google/sdv/sdv_base/sdv_comms_ffi_stubs.mk
include device/google/sdv/sdv_base/sdv_sample_ethernet_setup.mk
include device/google/sdv/sdv_ivi/sdv_ivi_telemetry.mk
include device/google/sdv/sdv_ivi/sdv_samples_ivi_services.mk
include device/google/sdv/sdv_ivi/sdv_samples_ivi_telemetry.mk
include device/google/sdv/vvmtruststore_preprovisioned/vvmtruststore_preprovisioned.mk
# WARNING: Never use init_open_dice_from_file in production environments.
#          It is used here to be able to test with Cuttlefish on x86.
include device/google/sdv/sdv_base/init_open_dice/init_open_dice_from_file.mk

include device/google/sdv/sdv_ivi/sepolicy/samples/device_sepolicy.mk

# Preprovisioned vvmtruststore content for /etc.
# Used in test environments where properly mounting a vvmtruststore partition is
# not supported.
# Note that such a scheme makes no sense and must not exist production targets.
PRODUCT_PACKAGES += \
    vvmtruststore_instance1_etc_uds_certs \
    vvmtruststore_instance1_etc_uds_pubs \
    vvmtruststore_instance2_etc_uds_certs \
    vvmtruststore_instance2_etc_uds_pubs \
    vvmtruststore_instance3_etc_uds_certs \
    vvmtruststore_instance3_etc_uds_pubs

PRODUCT_COPY_FILES += device/google/sdv/sdv_ivi/sdv.init.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/sdv.init.rc
# include ethernet.rc in init.rc file to start on boot for ivi
PRODUCT_COPY_FILES += device/google/sdv/sdv_ivi_cf/ethernet/ethernet.sdv_ivi_cf.sh:$(TARGET_COPY_OUT_PRODUCT)/bin/ethernet/ethernet.sdv_ivi_cf.sh
PRODUCT_COPY_FILES += device/google/sdv/sdv_ivi_cf/ethernet/ethernet.sdv_ivi_cf.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/ethernet.sdv_ivi_cf.rc
# vvmtruststore mounting logic
PRODUCT_PACKAGES += vvmtruststore.rc

# The Rust implementation of the non-secure, pure software KeyMint vendor HAL extended with test
# functionalities for SDV. Among others, the KeyMint HAL provides the
# android.hardware.security.keymint.IRemotelyProvisionedComponent Binder AIDL service required by
# Service Discovery, and other interfaces for encryption key management which are used by the
# Keystore system service.
# This KeyMint implementation of the HAL is only intended to allow testing and policy compliance.
# A real implementation **must implement the TA in a secure environment**, as per CDD 9.11 [C-1-1]:
# "MUST back up the keystore implementation with an isolated execution environment."
PRODUCT_PACKAGES += com.android.sdv.hardware.keymint.rust_nonsecure

# Contains all the FQINs that sample OEM native services on the vendor partition can register.
# Using the PRODUCT_COPY_FILES build variable instead of a Soong module to allow different (OEM)
# targets to define different /vendor/etc/sdv_native_services_names files.
PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_ivi_cf/sdv_vendor_native_services_names:$(TARGET_COPY_OUT_VENDOR)/etc/sdv_native_services_names \
    device/google/sdv/sdv_ivi_cf/sdv_product_native_services_names:$(TARGET_COPY_OUT_PRODUCT)/etc/sdv_native_services_names

PRODUCT_PACKAGES += \
    sdv_mw_native_rs_producer_ivi_permissions \
    sdv_mw_native_rs_consumer_ivi_permissions \
    sdv_mw_native_rs_producer \
    sdv_mw_native_rs_consumer

ENABLE_CLUSTER_OS_DOUBLE := true
