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

# All the packages from system/software_defined_vehicle/ required to be installed into the target
# or made available to the host are placed here.

ifeq ($(SDV_SOMEIP_BROKER_CONFIG),)
  $(error $$SDV_SOMEIP_BROKER_CONFIG not set)
endif

ifeq ($(SDV_SOMEIP_AGENT_MODULES),)
  $(warning $$SDV_SOMEIP_AGENT_MODULES is not set, so no SomeIP Agent will be installed. \
    For a properly working system, make sure that an implementation will be installed!)
endif

SDV_CORE_SERVICES_PACKAGES += \
    libsdv_lifecycle_client_rust \
    libsdv_lifecycle_client_cpp \
    libsdv_config_provider \
    orch_config.textproto \
    sdv_lifecycle_agent \
    sdv_orchestration_agent \
    sdv_service_bundles_registry_agent \
    lifecycle_service_bundle_runner \
    sdv_someip_broker_agent_comms \
    sdv_update_manager_agent \
    sdv_health_monitor \
    $(SDV_SOMEIP_AGENT_MODULES) \
    $(SDV_SOMEIP_BROKER_CONFIG) \
    com.android.sdv.health \
    com.android.sdv.orchestrator \
    com.android.sdv.update_manager \
    com.android.sdv.vsidl_provider \
    com.android.sdv.dt \
    sdv_vsidl_provider_agent \
    sdv_spiffe_id_resolver_core

# The Communication Stack Agents
SDV_CORE_SERVICES_PACKAGES += \
    dt_agent \
    sdv_dt_agent_permissions_textproto \
    sdv_sd_agent

# The testing utilities.
SDV_CORE_SERVICES_PACKAGES += \
    sdv_noop_wm

ifeq ($(SDV_VM_LEVEL_PERMISSIONS_MODULE),)
  $(error $$SDV_VM_LEVEL_PERMISSIONS_MODULE is not set, so no VM level permissions will be installed. \
    For a properly working Authz permissions, make sure that an implementation will be installed!)
endif

SDV_CORE_SERVICES_PACKAGES += \
    $(SDV_VM_LEVEL_PERMISSIONS_MODULE)

SDV_CORE_SERVICES_HOST_PACKAGES += \
    someip_translation_generator

PRODUCT_PACKAGES += $(SDV_CORE_SERVICES_PACKAGES)

PRODUCT_HOST_PACKAGES += $(SDV_CORE_SERVICES_HOST_PACKAGES)

$(call soong_config_set, sdv_config, SDV_CORE_SERVICES_PACKAGES, $(SDV_CORE_SERVICES_PACKAGES))
$(call soong_config_set, sdv_config, SDV_CORE_SERVICES_HOST_PACKAGES, $(SDV_CORE_SERVICES_HOST_PACKAGES))
