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
# The 'Media' device/product/model, is an SDV variant with audio/video support.

PRODUCT_NAME := aosp_cf_arm64_sdv_media
PRODUCT_DEVICE := aosp_cf_arm64_sdv_media

$(call inherit-product, device/google/sdv/sdv_media_base/sdv_media_base.mk)
$(call inherit-product, device/google/sdv/aosp_cf_arm64_sdv_core/aosp_cf_arm64_sdv_core.mk)

# Set config for launching HAR on cluster display
HARRY_CONFIG_FILES_LIST := \
        data/assets/sdv/config/harry-camera-config-android.json \
        data/assets/sdv/config/harry-audio-device-config.json \
        data/assets/sdv/config/harry-chimes-config.json \
        data/assets/sdv/config/cluster_display_arm64/harry-config.json \
        data/assets/sdv/config/cluster_display/safety-config.json

$(call inherit-product, device/google/sdv/aosp_cf_x86_64_sdv_media/sample_harry.mk)

# Set config for Display Safety Audio vendor service
$(call soong_config_set, HAR_AUDIO, AUDIO_CONFIG_FILE, src/hardware-audio-device-config.json)

PRODUCT_PACKAGES += \
    har_audio_config

$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance1.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance3.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance1_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance2_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance3_2disp.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_ivi_instance2_2disp.json)

TARGET_BOARD_INFO_FILE ?= device/google/sdv/aosp_cf_arm64_sdv_media/android-info.txt

include device/google/sdv/sdv_media_base/sdv_samples_media.mk

# For some automotive hypervisors targets, the path of this init file is configured
# in boot command line in VM configs.
PRODUCT_COPY_FILES += \
    device/google/sdv/aosp_cf_arm64_sdv_media/init.aosp_cf_arm64_sdv_media.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/hw/init.sdv_media.rc \

# Add v4l2-ctl to examine v4l2 devices.
PRODUCT_PACKAGES += v4l2_ctl
