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

# The linker config should not be included in upstream IVI because the stubs using it
# will fail treble compliance on /vendor partition. This makefile is included directly
# in specific SDV-IVI lunch targets to allow development of services until a long term
# treble compliant solution is implemented.

# Add Comms Stack stub libraries so that they can be loaded dynamically.
PRODUCT_PACKAGES += \
    libsdv_comms_ctx_ffi \
    libsdv_comms_dt_ffi \
    libsdv_comms_id_ffi \
    libsdv_comms_sd_ffi

# Declare Comms Stack as stub libraries so that they can be loaded dynamically.
PRODUCT_EXTRA_STUB_LIBRARIES += \
    libsdv_comms_ctx_ffi \
    libsdv_comms_dt_ffi \
    libsdv_comms_id_ffi \
    libsdv_comms_sd_ffi

# Add linker config so that binaries in the /product partition can load Comms Stack libs.
PRODUCT_PRODUCT_LINKER_CONFIG_FRAGMENTS += device/google/sdv/sdv_base/linker.config.json

# Add linker config so that binaries in the /vendor partition can load Comms Stack libs.
PRODUCT_VENDOR_LINKER_CONFIG_FRAGMENTS += device/google/sdv/sdv_base/linker.config.json
