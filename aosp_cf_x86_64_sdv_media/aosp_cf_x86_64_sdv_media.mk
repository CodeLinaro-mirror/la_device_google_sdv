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
# The 'Media' device/product/model, AKA "Rapid Boot VM"/RBVM, is an SDV variant
# with audio/video support.
#
# aosp_cf_x86_64_sdv_media is a sample lunch target that implements the SDV Media
# functionality. It includes all the Google-provided samples.
#
# aosp_cf_x86_64_sdv_media is not meant to be extended by OEM targets. Use sdv_media_base
# instead.

PRODUCT_NAME := aosp_cf_x86_64_sdv_media
PRODUCT_DEVICE := aosp_cf_x86_64_sdv_media

$(call inherit-product, device/google/sdv/sdv_media_base/sdv_media_base.mk)
$(call inherit-product, device/google/sdv/aosp_cf_x86_64_sdv_core/aosp_cf_x86_64_sdv_core.mk)
$(call inherit-product, device/google/sdv/aosp_cf_x86_64_sdv_media/sample_harry.mk)

$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance1.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance3.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance1_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance2_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance3_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2_2disp.json)
TARGET_BOARD_INFO_FILE ?= device/google/sdv/aosp_cf_x86_64_sdv_media/android-info.txt

# Include the Cuttlefish guest configuration in the build artifacts
PRODUCT_ADDITIONAL_UPDATE_PACKAGE_FILES += device/google/sdv/aosp_cf_x86_64_sdv_media/cuttlefish-guest-config.txtpb

include device/google/sdv/sdv_base/sdv_samples_base_services.mk
include device/google/sdv/sdv_core_base/sdv_samples_all.mk
include device/google/sdv/sdv_media_base/sdv_samples_media.mk

PRODUCT_COPY_FILES += \
    device/google/sdv/aosp_cf_x86_64_sdv_media/init.aosp_cf_x86_64_sdv_media.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/hw/init.aosp_cf_x86_64_sdv_media.rc \

# Cuttlefish v4l2 camera support
PRODUCT_PACKAGES += cuttlefish_v4l2_streamer
PRODUCT_PACKAGES += sdv_draw_camera_rust

# Set config for Display Safety Audio vendor service
$(call soong_config_set, HAR_AUDIO, AUDIO_CONFIG_FILE, src/cuttlefish-audio-device-config.json)

PRODUCT_PACKAGES += har_audio_config
