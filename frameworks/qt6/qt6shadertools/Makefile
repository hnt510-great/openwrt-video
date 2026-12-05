#
# Copyright (C) 2026 OpenWrt
# Author: Mirko Vogt <mirko-openwrt@nanl.de>
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=qt6shadertools
PKG_RELEASE:=1
PKG_HASH:=d86079425ec71eecbb05f4d20623b0a403a7d21a5cfa7efb9734ea3d538d801b

PKG_MAINTAINER:=Mirko Vogt <mirko-openwrt@nanl.de>
PKG_LICENSE:=LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
# Qt's own licenses, followed by those of the bundled third-party code
# (glslang and SPIRV-Cross, linked statically into QtShaderTools)
PKG_LICENSE_FILES:= \
  LICENSES/LicenseRef-Qt-Commercial.txt \
  LICENSES/LGPL-3.0-only.txt \
  LICENSES/GPL-2.0-only.txt \
  LICENSES/GPL-3.0-only.txt \
  LICENSES/AML-glslang.txt \
  LICENSES/Apache-2.0.txt \
  LICENSES/BSD-3-Clause.txt \
  LICENSES/Bison-exception-2.2.txt \
  LICENSES/GPL-3.0-or-later.txt \
  LICENSES/LicenseRef-MIT-Khronos-old.txt \
  LICENSES/MIT.txt

NATIVE_DEV_DEPENDS:=qt6base-dev libxkbcommon-dev

QT_MODULE:=qtshadertools

include ../common.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include ../cmake.mk

define Package/qt6shadertools
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  TITLE:=Qt6ShaderTools
  DEPENDS:=+qt6base-core +qt6base-gui +libstdcpp
  URL:=https://www.qt.io
endef

define Package/qt6shadertools/install
	$(call Build/Install/Libs,$(1),libQt6ShaderTools)
endef

$(eval $(call BuildPackage,qt6shadertools))

define Package/qt6shadertools-dev
  $(call Package/qt6shadertools)
  TITLE+= development files and qsb
  DEPENDS:=+qt6shadertools +qt6base-dev
endef

define Package/qt6shadertools-dev/install
	$(INSTALL_DIR) $(1)/usr/include/qt6 $(1)/usr/lib/cmake $(1)/usr/lib/pkgconfig \
		$(1)/usr/lib/qt6/metatypes $(1)/usr/bin/qt6
	$(CP) $(PKG_INSTALL_DIR)/usr/include/qt6/QtShaderTools $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6ShaderTools.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6ShaderTools* $(1)/usr/lib/cmake/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/Qt6ShaderTools.pc $(1)/usr/lib/pkgconfig/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/qt6shadertools* $(1)/usr/lib/qt6/metatypes/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/qt6/qsb $(1)/usr/bin/qt6/
endef

$(eval $(call BuildPackage,qt6shadertools-dev))
