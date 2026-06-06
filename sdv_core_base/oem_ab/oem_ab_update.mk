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

# OemUpdater scripts used for initialization.
PRODUCT_COPY_FILES += \
    device/google/sdv/sdv_core_base/oem_ab/oem_partition.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/oem_partition.rc \
    device/google/sdv/sdv_core_base/oem_ab/recover_oem_partition.sh:$(TARGET_COPY_OUT_PRODUCT)/bin/recover_oem_partition.sh

# The oem_ab_update mechanism is owned by the OEM.
PRODUCT_PRIVATE_SEPOLICY_DIRS += device/google/sdv/sdv_core_base/oem_ab/sepolicy/oem_ab_update/private
