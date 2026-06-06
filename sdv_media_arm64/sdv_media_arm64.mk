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

# DEPRECATED: sdv_media_arm64 is deprecated and will be removed soon.
# Please use aosp_cf_arm64_sdv_media instead.
$(warning `sdv_media_arm64` is now deprecated and will be removed soon. Please use `aosp_cf_arm64_sdv_media` instead.)
$(call inherit-product, device/google/sdv/aosp_cf_arm64_sdv_media/aosp_cf_arm64_sdv_media.mk)

PRODUCT_NAME := sdv_media_arm64
