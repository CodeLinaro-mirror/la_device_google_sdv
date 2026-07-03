<!--
  Copyright (C) 2026 The Android Open Source Project

  Licensed under the Apache License, Version 2.0 (the "License");
  you may not use this file except in compliance with the License.
  You may obtain a copy of the License at

      http://www.apache.org/licenses/LICENSE-2.0

  Unless required by applicable law or agreed to in writing, software
  distributed under the License is distributed on an "AS IS" BASIS,
  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
  See the License for the specific language governing permissions and
  limitations under the License.
-->

Files for pre-provisioned vvmtruststore images of the SDV VM instances of the
SDV dev mesh defined in [vvmconfig.example]. Meant for development and testing
purposes.

Directory structure:

*   VM instance name
    *   `vvmtruststore`

### Updating

Following are instructions on how to update the pre-provisioned vvmtruststore
images.

#### Perform the factory provisioning flow

See the [sdv_provisioning_tool documentation].

Copy the output of the `sdv_provisioning_tool` to `vvmfactorytrust-vm_certs` for
easy reference. Note that it will be the same for all VM instances.

#### Copy the provisioned uds_pubs files

Execute from this directory:

```bash
rm -f instance1/vvmtruststore/uds_pubs
adb -s 127.0.0.1:6520 pull /vvmtruststore/uds_pubs instance1/vvmtruststore/uds_pubs

rm -f instance2/vvmtruststore/uds_pubs
adb -s 127.0.0.1:6521 pull /vvmtruststore/uds_pubs instance2/vvmtruststore/uds_pubs

rm -f instance3/vvmtruststore/uds_pubs
adb -s 127.0.0.1:6522 pull /vvmtruststore/uds_pubs instance3/vvmtruststore/uds_pubs
```

#### Regenerate the uds_certs files

As the UDS public keys have likely changed, the UDS Certificates for them have to be
regenerated.

```bash
m test_uds_certs_generator

atest -s 127.0.0.1:6520 sdv_core_platform_integration_keymint_test
adb -s 127.0.0.1:6520 pull /data/local/tmp/keymint_uds_pub.pem
test_uds_certs_generator --ca-private-key-list-pem-files \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-hexes 279bf45f435dc4a141b9f186711ef9adeb6d109e378faa592806b37783e80576 \
  --ca-private-key-list-pem-files-for-uds-pubs \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-pub-pem-files keymint_uds_pub.pem \
  --output-uds-certs-file \
  $ANDROID_BUILD_TOP/device/google/sdv/vvmtruststore_preprovisioned/instance1/vvmtruststore/uds_certs
rm keymint_uds_pub.pem

atest -s 127.0.0.1:6521 sdv_core_platform_integration_keymint_test
adb -s 127.0.0.1:6521 pull /data/local/tmp/keymint_uds_pub.pem
test_uds_certs_generator --ca-private-key-list-pem-files \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-hexes bf9e52aba848de15ee39d55ce21039d108cbf2eb7c601c5a29370c9dc5fddba0 \
  --ca-private-key-list-pem-files-for-uds-pubs \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-pub-pem-files keymint_uds_pub.pem \
  --output-uds-certs-file \
  $ANDROID_BUILD_TOP/device/google/sdv/vvmtruststore_preprovisioned/instance2/vvmtruststore/uds_certs
rm keymint_uds_pub.pem


atest -s 127.0.0.1:6522 sdv_core_platform_integration_keymint_test
adb -s 127.0.0.1:6522 pull /data/local/tmp/keymint_uds_pub.pem
test_uds_certs_generator --ca-private-key-list-pem-files \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-hexes 03e27c0cdbee875ce9c2bd6c5ef401b1f674013a6f67d01b9ad34977853f565f \
  --ca-private-key-list-pem-files-for-uds-pubs \
  $ANDROID_BUILD_TOP/system/software_defined_vehicle/tools/test_uds_certs_generator/test/test_uds_ca_private_keys.pem \
  --uds-pub-pem-files keymint_uds_pub.pem \
  --output-uds-certs-file \
  $ANDROID_BUILD_TOP/device/google/sdv/vvmtruststore_preprovisioned/instance3/vvmtruststore/uds_certs
rm keymint_uds_pub.pem
```

#### Update the Soong modules

Edit the `Android.bp`, if needed.

#### Update sdv-cf script

Update the vvmfactorytrust (`FACTORY_TRUST` shell variable) that is passed to cvd when the
`--preprovisioned` option in [sdv-cf.sh] is present.

#### Update cvd configuration files

Update the following files with the new `androidboot.sdv.vvmfactorytrust` value taken from
`vvmfactorytrust-vm_certs`:

  * `device/google/sdv/aosp_cf_x86_64_sdv_core/config/config_sdv_dev_mesh_instance1.json`
  * `device/google/sdv/aosp_cf_x86_64_sdv_core/config/config_sdv_dev_mesh_instance2.json`
  * `device/google/sdv/aosp_cf_x86_64_sdv_core/config/config_sdv_dev_mesh_instance3.json`

#### Build and test the new pre-provisioned vvmtruststore images

1. Rebuild everything.

```bash
m
m sdv-cf
```

2. Recreate the VMs using `sdv-cf`.

```bash
cvs reset -y
sdv-cf create --instance_name=instance1
sdv-cf create --instance_name=instance2
sdv-cf create --instance_name=instance3
```

3. Check that they all successfully connected to each other.

```bash
adb -s 127.0.0.1:6520 shell sdv_provisioning_tool --verbose mesh-complete
adb -s 127.0.0.1:6521 shell sdv_provisioning_tool --verbose mesh-complete
adb -s 127.0.0.1:6522 shell sdv_provisioning_tool --verbose mesh-complete
```
All three commands should print "Mesh is complete"

4. Verify the vvmfactory trust is correct, so that the uds_pubs file is considered trusted.

```bash
adb -s 127.0.0.1:6520 logcat | grep "Loaded UdsPubs with 6 trusted keys"
adb -s 127.0.0.1:6521 logcat | grep "Loaded UdsPubs with 6 trusted keys"
adb -s 127.0.0.1:6522 logcat | grep "Loaded UdsPubs with 6 trusted keys"
```

All three commands should show a matching logcat entry.

5. Recreate the VMs using `cvd create`.

```bash
cvs reset -y
cvd --instance_name=instance1 create --display0=width=1920,height=720 --gpu_mode=guest_swiftshader --config=sdv_core_instance1
cvd --instance_name=instance2 create --display0=width=1920,height=720 --gpu_mode=guest_swiftshader --config=sdv_core_instance2
cvd --instance_name=instance3 create --display0=width=1920,height=720 --gpu_mode=guest_swiftshader --config=sdv_core_instance3
```

Repeat steps 3 and 4.

6. Check that authentication with the new UDS certificates (uds_certs) works

For that we need to make the uds_pubs untrusted, which makes valid UDS certificates a
requirement. To make uds_pubs untrusted, we pass an empty or incorrect vvmfactorytrust.

```bash
cvs reset -y
sdv-cf create --instance_name=instance1 --factory_trust=00
sdv-cf create --instance_name=instance2 --factory_trust=00
sdv-cf create --instance_name=instance3 --factory_trust=00
```

Verify that the uds_pubs files are untrusted.

```bash
adb -s 127.0.0.1:6520 logcat | grep "Loaded UdsPubs with 6 untrusted keys"
adb -s 127.0.0.1:6521 logcat | grep "Loaded UdsPubs with 6 untrusted keys"
adb -s 127.0.0.1:6522 logcat | grep "Loaded UdsPubs with 6 untrusted keys"
```

Verify that they still were able to connect to each other (thanks to the uds_certs).
For that, repeat step 3.

7. Look for mentions of the outdated vvmfactorytrust in google3 and update them.

[vvmconfig.example]: /system/software_defined_vehicle/samples/vvmconfig_generator/README.md
[sdv_provisioning_tool documentation]: /system/software_defined_vehicle/tools/sdv_provisioning_tool/README.md
[sdv-cf.sh]: /system/software_defined_vehicle/platform/tools/sdv-cf/sdv-cf.sh
