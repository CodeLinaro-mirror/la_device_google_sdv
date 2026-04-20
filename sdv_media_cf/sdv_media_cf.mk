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
# sdv_media_cf is a sample lunch target that implements the SDV Media
# functionality. It includes all the Google-provided samples.
#
# sdv_media_cf is not meant to be extended by OEM targets. Use sdv_media_base
# instead.

PRODUCT_NAME := sdv_media_cf
PRODUCT_DEVICE := sdv_media_cf

$(call inherit-product, device/google/sdv/sdv_media_base/sdv_media_base.mk)
$(call inherit-product, device/google/sdv/aosp_cf_x86_64_sdv_core/aosp_cf_x86_64_sdv_core.mk)

$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance1.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance2.json)
$(call soong_config_append,cvd,launch_configs,cvd_config_sdv_media_instance3.json)
TARGET_BOARD_INFO_FILE ?= device/google/sdv/sdv_media_cf/android-info.txt

include device/google/sdv/sdv_base/sdv_samples_base_services.mk
include device/google/sdv/sdv_core_base/sdv_samples_all.mk
include device/google/sdv/sdv_media_base/sdv_samples_media.mk

PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_media_cf/init.sdv_media_cf.rc:system/etc/init/hw/init.sdv_media_cf.rc \

# Cuttlefish v4l2 camera support
PRODUCT_PACKAGES += cuttlefish_v4l2_streamer
PRODUCT_PACKAGES += sdv_draw_camera_rust

# Cuttlefish loopback device based audio mixer
PRODUCT_PACKAGES += sdv_audio_mixer
