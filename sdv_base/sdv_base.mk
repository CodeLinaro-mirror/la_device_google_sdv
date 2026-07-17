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
#
# sdv_base defines all the SDV Core elements. It's intended to be included
# by OEM targets that needs to use the SDV communication stack.

# SDV-devices release configuration maps
include device/google/sdv/sdv_base/sdv_release_config.mk

include device/google/sdv/sdv_base/sdv_packages_base_services.mk

include device/google/sdv/sdv_base/vvmtruststore/vvmtruststore.mk

include device/google/sdv/sdv_base/init_open_dice/init_open_dice.mk

PRODUCT_PACKAGES += sdv_product_compatibility_matrix.xml

PRODUCT_COPY_FILES += \
  device/google/sdv/sdv_base/init_authz_property.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init_authz_property.rc
