#
# Copyright 2014 The Android Open-Source Project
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
#
include device/rockchip/rk356x/BoardConfig.mk
BUILD_WITH_GO_OPT := false
BOARD_BUILD_GKI := false
PRODUCT_KERNEL_DTS := rk3568-alientek-mipi720x1280-hdmi rk3568-alientek-mipi800x1280-hdmi rk3568-alientek-mipi1080x1920-hdmi rk3568-alientek-hdmi
PRODUCT_UBOOT_CONFIG := alientek_rk3568_uboot_defconfig
BOARD_GSENSOR_MXC6655XA_SUPPORT := true
BOARD_CAMERA_SUPPORT_EXT := true
BOARD_HS_ETHERNET := true
BOARD_GYROSCOPE_SENSOR_SUPPORT := true
BOARD_PROXIMITY_SENSOR_SUPPORT := true
BOARD_LIGHT_SENSOR_SUPPORT := true
BOARD_HAVE_BLUETOOTH_RTK := true
BOARD_HAVE_BLUETOOTH_BCM :=
BOARD_HAVE_BLUETOOTH_AIC :=
BOARD_HAVE_BLUETOOTH_SEEKWAVE :=
BOARD_SELINUX_ENFORCING := false

#64-bit onlye
DEVICE_IS_64BIT_ONLY := false

PRODUCT_KERNEL_CONFIG += atk_dlrk3568.config
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
LOCAL_CHECK_ELF_FILES := false

BOARD_HAS_QUECTEL_MODEM := true
BOARD_QUECTEL_MODEM_SUPPORT_GPS := true
BOARD_VENDOR_STORAGE_SERVICE := true
