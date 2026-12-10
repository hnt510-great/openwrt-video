#
# Copyright (C) 2026 OpenWrt
# Author: Mirko Vogt <mirko-openwrt@nanl.de>
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/cmake.mk

# Build-time generators load Qt libraries from the same CMake build tree.
CMAKE_OPTIONS += -DCMAKE_SKIP_RPATH=OFF -DCMAKE_BUILD_RPATH_USE_ORIGIN=ON \
	-DCMAKE_SKIP_INSTALL_RPATH=ON
