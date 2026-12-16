#
# Copyright (C) 2026 OpenWrt
# Author: Mirko Vogt <mirko-openwrt@nanl.de>
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=qt6translations
PKG_RELEASE:=1
PKG_HASH:=5d537a0b849df9a0586fb20435ce232bc3e21e95025134f6ea8f5cc19622158a

PKG_MAINTAINER:=Mirko Vogt <mirko-openwrt@nanl.de>
PKG_LICENSE:=LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
# the tarball only ships these two of the license texts
PKG_LICENSE_FILES:= \
  LICENSES/LicenseRef-Qt-Commercial.txt \
  LICENSES/GPL-3.0-only.txt

NATIVE_TOOL_DEPENDS:=python3 qt6tools-dev

QT_MODULE:=qttranslations

include ../common.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include ../cmake.mk

CMAKE_OPTIONS += -DQT_GENERATE_SBOM=OFF

define Package/qt6translations
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  TITLE:=Qt6Translations
  URL:=https://www.qt.io
endef

define Package/qt6translations/install
	$(call Build/Install/Translations,$(1),*)
endef

$(eval $(call BuildPackage,qt6translations))
