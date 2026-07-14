# Copyright (C) 2026 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

import json
import os
import unittest

class CvdConfigSdvMediaTest(unittest.TestCase):

  def setUp(self):
    self.configs = {}
    targets = [
        "cvd_config_sdv_media_instance1_gen",
        "cvd_config_sdv_media_instance2_gen",
        "cvd_config_sdv_media_instance3_gen",
        "cvd_config_sdv_media_instance1_2disp_gen",
        "cvd_config_sdv_media_instance2_2disp_gen",
        "cvd_config_sdv_media_instance3_2disp_gen",
    ]
    for target in targets:
      path = target
      if not os.path.exists(path):
        found = False
        for root, dirs, files in os.walk("."):
          if target in files:
            path = os.path.join(root, target)
            found = True
            break
        if not found:
          raise FileNotFoundError(f"Could not find generated config: {target}")

      with open(path, "r") as f:
        self.configs[target] = json.load(f)

  def test_valid_json(self):
    for name, config in self.configs.items():
      self.assertIsNotNone(config, f"{name} should be valid JSON")

  def test_common_keys(self):
    for name, config in self.configs.items():
      self.assertIn("gpu_mode", config)
      self.assertEqual(config["gpu_mode"], "gfxstream_guest_angle_host_swiftshader")
      self.assertIn("memory_mb", config)
      self.assertEqual(config["memory_mb"], 2048)

  def test_display_configs(self):
    # 1 display configs
    for name in [
        "cvd_config_sdv_media_instance1_gen",
        "cvd_config_sdv_media_instance2_gen",
        "cvd_config_sdv_media_instance3_gen",
    ]:
      config = self.configs[name]
      self.assertIn("display0", config)
      self.assertNotIn("display1", config)
      self.assertEqual(config["display0"], "width=1920,height=1080,dpi=140")

    # 2 display configs
    for name in [
        "cvd_config_sdv_media_instance1_2disp_gen",
        "cvd_config_sdv_media_instance2_2disp_gen",
        "cvd_config_sdv_media_instance3_2disp_gen",
    ]:
      config = self.configs[name]
      self.assertIn("display0", config)
      self.assertIn("display1", config)
      self.assertEqual(config["display0"], "width=1920,height=1080,dpi=140")
      self.assertEqual(config["display1"], "width=1920,height=720,dpi=160")

  def test_instance_keys(self):
    # Instance 1
    for suffix in ["", "_2disp"]:
      name = f"cvd_config_sdv_media_instance1{suffix}_gen"
      config = self.configs[name]
      self.assertIn("extra_bootconfig_args", config)
      self.assertIn("androidboot.sdv.instance_name=instance1", config["extra_bootconfig_args"])
      self.assertEqual(config["default_vvmtruststore_file_name"], "vvmtruststore_preprovisioned_1.img")

    # Instance 2
    for suffix in ["", "_2disp"]:
      name = f"cvd_config_sdv_media_instance2{suffix}_gen"
      config = self.configs[name]
      self.assertIn("extra_bootconfig_args", config)
      self.assertIn("androidboot.sdv.instance_name=instance2", config["extra_bootconfig_args"])
      self.assertEqual(config["default_vvmtruststore_file_name"], "vvmtruststore_preprovisioned_2.img")

    # Instance 3
    for suffix in ["", "_2disp"]:
      name = f"cvd_config_sdv_media_instance3{suffix}_gen"
      config = self.configs[name]
      self.assertIn("extra_bootconfig_args", config)
      self.assertIn("androidboot.sdv.instance_name=instance3", config["extra_bootconfig_args"])
      self.assertEqual(config["default_vvmtruststore_file_name"], "vvmtruststore_preprovisioned_3.img")

if __name__ == "__main__":
  unittest.main()
