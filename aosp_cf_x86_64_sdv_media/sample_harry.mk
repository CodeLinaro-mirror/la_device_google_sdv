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

# Main makefile to include in a system with Display Safety with HAR.
# This packages the HAR reference implementation (Harry) and configures it.

# Enable APEX updates for this product.
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# Add product specific sepolicies
PRODUCT_PRIVATE_SEPOLICY_DIRS += \
    device/google/sdv/sdv_media_base/har_sample/sepolicy/product

BOARD_VENDOR_SEPOLICY_DIRS += \
    device/google/sdv/sdv_media_base/har_sample/sepolicy/vendor

# Allow HAR SDV Service Bundles to use sockets.
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    device/google/sdv/sdv_media_base/har/sepolicy/system_ext/public

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    device/google/sdv/sdv_media_base/har/sepolicy/system_ext/private

# Property set by harry once the GRPC server is running.
# This is used as a property trigger to start other services.
PRODUCT_PRODUCT_PROPERTIES += \
    harplatform.grpc.started=false \
    persist.harplatform.safetymonitor="127.0.0.1"

# Enable auto-launch of Harry by default on boot.
PRODUCT_SYSTEM_PROPERTIES += ro.boot.sdv.har.start_harry=true
# Enable auto-launch of someip stack and broker by default on boot.
PRODUCT_SYSTEM_PROPERTIES += ro.boot.sdv.someip.enable=true

SOONG_CONFIG_NAMESPACES += HARRY_PREBUILT
SOONG_CONFIG_HARRY_PREBUILT += USE_PREBUILT_HARRY_APP

# Set this to true to use the prebuilt harry app.
USE_PREBUILT_HARRY_APP ?= false
SOONG_CONFIG_HARRY_PREBUILT_USE_PREBUILT_HARRY_APP := ${USE_PREBUILT_HARRY_APP}

# Add Harry APEX bundle with all required packages.
PRODUCT_PACKAGES += \
    com.google.sdv.display_safety.har \
    init.display_safety.har.rc

ifeq ($(HARRY_CONFIG_FILES_LIST),)
HARRY_CONFIG_FILES_LIST ?= \
    data/assets/sdv/config/harry-camera-config-android.json \
    data/assets/sdv/config/harry-audio-device-config.json \
    data/assets/sdv/config/harry-chimes-config.json

ifeq ($(USE_PREBUILT_HARRY_APP), true)
    HARRY_CONFIG_FILES_LIST += data/assets/sdv/config/cluster_display_prebuilt/harry-config.json
else
    HARRY_CONFIG_FILES_LIST += data/assets/sdv/config/cluster_display/harry-config.json
    HARRY_CONFIG_FILES_LIST += data/assets/sdv/config/cluster_display/safety-config.json
endif
endif

$(call soong_config_set_string_list, HARRY, HARRY_CONFIG_FILES, ${HARRY_CONFIG_FILES_LIST})

# Add SDV Services
PRODUCT_PACKAGES += \
    com.google.sdv.display_safety.services_bundle.apex \
    com.google.displaysafety.audio.service

# Add tools/utils
PRODUCT_PACKAGES += \
    harry_rpc_client \
    libharry_demo_publisher_service_bundle

# Copy the main init rc.
PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_media_base/init.sdv_har.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/hw/init.sdv_har.rc

# Add common packages included in both APEX and standalone modes.
PRODUCT_PACKAGES += \
    null_platform_test

# Backup camera dependencies.
PRODUCT_PACKAGES += \
    v4l2-ctl \
    ffmpeg

# Additional utility for Audio Mixer Control.
PRODUCT_PACKAGES += \
   tinymix2
