#
# Copyright (C) 2022-2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Enable project quotas and casefolding for emulated storage without sdcardfs
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# A/B
AB_OTA_UPDATER := true
TARGET_ENFORCE_AB_OTA_PARTITION_LIST := true

# Enable virtual A/B OTA with vendor_boot ramdisk
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)

AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    product \
    system \
    system_ext \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_vendor=true \
    POSTINSTALL_PATH_vendor=bin/checkpoint_gc \
    FILESYSTEM_TYPE_vendor=ext4 \
    POSTINSTALL_OPTIONAL_vendor=true

PRODUCT_PACKAGES += \
    checkpoint_gc \
    otapreopt_script

# Update engine
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

# Recovery shared libraries
TARGET_RECOVERY_DEVICE_MODULES += \
    libion \
    libdmabufheap \
    libxml2

# fastbootd
PRODUCT_PACKAGES += \
    fastbootd

# Recovery USB VID/PID (Motorola)
PRODUCT_VENDOR_PROPERTIES += \
    ro.recovery.usb.vid=22b8 \
    ro.recovery.usb.adb.pid=2E81 \
    ro.recovery.usb.fastboot.pid=2E80

# Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Shipping API levels
PRODUCT_SHIPPING_API_LEVEL := 33
BOARD_SHIPPING_API_LEVEL := 30

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# First-stage ramdisk fstab for normal OS boot from vendor_boot
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom

# Touch firmware in vendor_ramdisk and recovery root for kernel 6.1 loading
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/vendor/firmware/ILITEK_FW:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/lib/firmware/ILITEK_FW \
    $(LOCAL_PATH)/recovery/root/vendor/firmware/chipone_firmware.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/lib/firmware/chipone_firmware.bin \
    $(LOCAL_PATH)/recovery/root/vendor/firmware/ILITEK_FW:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/ILITEK_FW \
    $(LOCAL_PATH)/recovery/root/vendor/firmware/chipone_firmware.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/chipone_firmware.bin

# Recovery-only kernel modules (QSEECom for FBE decryption, LDO vibrator for haptics)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/recovery_modules/qseecom_dlkm.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/qseecom_dlkm.ko \
    $(LOCAL_PATH)/prebuilt/recovery_modules/leds-qpnp-vibrator-ldo.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/leds-qpnp-vibrator-ldo.ko
