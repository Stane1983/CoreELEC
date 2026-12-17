# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2026-present Team CoreELEC (https://coreelec.org)

PKG_NAME="s9012p-aml"
PKG_VERSION="2aa67337d351288253ec88ca65df37db9747599e"
PKG_SHA256=""
PKG_ARCH="aarch64"
PKG_LICENSE="GPL"
PKG_SITE="https://github.com/Stane1983/s9012p-aml"
PKG_URL="https://github.com/Stane1983/s9012p-aml/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain linux"
PKG_NEED_UNPACK="${LINUX_DEPENDS}"
PKG_LONGDESC="SmartChip SCI S9083/S9012P SDIO WiFi driver"
PKG_IS_KERNEL_PKG="yes"
PKG_TOOLCHAIN="manual"

make_target() {
  kernel_make -C $(kernel_path) M=${PKG_BUILD}/trunk_driver modules
}

makeinstall_target() {
  mkdir -p ${INSTALL}/$(get_full_module_dir)/${PKG_NAME}
  cp ${PKG_BUILD}/trunk_driver/s9083s.ko ${INSTALL}/$(get_full_module_dir)/${PKG_NAME}

  mkdir -p ${INSTALL}/$(get_full_firmware_dir)/smartchip
  cp ${PKG_BUILD}/trunk_driver/fw/ram-fw-908x-old-r1549.bin ${INSTALL}/$(get_full_firmware_dir)/smartchip
  cp ${PKG_BUILD}/trunk_driver/wifi.cfg ${INSTALL}/$(get_full_firmware_dir)/smartchip
}
