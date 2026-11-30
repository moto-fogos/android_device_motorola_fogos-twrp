# TWRP Device Tree for Motorola G34 5G (fogos) — Boot Header v4 (`vendor_boot`)

This tree targets **Boot Header v4** (`vendor_boot.img`) with **Kernel 6.1** (`Motorola-Sedona61`) and builds against [`TWRP-Test/platform_manifest_twrp_aosp`](https://github.com/TWRP-Test/platform_manifest_twrp_aosp) (`twrp-16.0`).

## Setup repo tool
Setup repo tool from here: https://source.android.com/setup/develop#installing-repo

## Compile

Sync TWRP manifest (`twrp-16.0`):

```bash
repo init --depth=1 -u https://github.com/TWRP-Test/platform_manifest_twrp_aosp.git -b twrp-16.0
```

Clone or add this device tree to `device/motorola/fogos`, then sync the sources:

```bash
repo sync -j$(nproc --all)
```

To build `vendor_boot.img`:

```bash
export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
lunch twrp_fogos-bp2a-eng
mka vendorbootimage
```

## Flashing

Because this tree embeds both the `first_stage_ramdisk` (`fstab.qcom` + kernel 6.1 modules + DTB) and the `recovery` ramdisk in `vendor_boot.img` (header v4), you can flash it directly to `vendor_boot` on Motorola-Sedona61 (Kernel 6.1) builds:

```bash
fastboot flash vendor_boot out/target/product/fogos/vendor_boot.img
fastboot reboot recovery
```

## Notes
- **Boot Control HAL:** Defaults to AOSP AIDL `android.hardware.boot-service.default_recovery` for standalone builds. If you also include `Motorola-Sedona61/android_hardware_qcom_bootctrl` in your manifest, you can switch to `android.hardware.boot-service.qti.recovery` in `device.mk` for QTI GPT attribute slot switching.
- **Prebuilt Kernel Modules & DTB:** Sourced from `Motorola-Sedona61/android_device_motorola_fogos-kernel` (`lineage-24.0` / `6.1`).

## Credits
Base tree made by Venkat3620 (`moto-corfur/twrp_device_motorola_corfur`)
Fixes and development by lazycodebuilder & Motorola-Sedona61
