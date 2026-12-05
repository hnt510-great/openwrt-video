#
# Copyright (C) 2026 OpenWrt
# Author: Mirko Vogt <mirko-openwrt@nanl.de>
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=qt6tools
PKG_RELEASE:=1
PKG_HASH:=524ca79ee653fa36d4644ce66a5c0825930ee2550ff1d0987e703a66fd6c61ec

PKG_MAINTAINER:=Mirko Vogt <mirko-openwrt@nanl.de>
# license of the tools built (Qt Linguist tools, kmap2qmap)
PKG_LICENSE:=LicenseRef-Qt-Commercial OR GPL-3.0-only WITH Qt-GPL-exception-1.0
PKG_LICENSE_FILES:= \
  LICENSES/LicenseRef-Qt-Commercial.txt \
  LICENSES/GPL-3.0-only.txt \
  LICENSES/Qt-GPL-exception-1.0.txt

NATIVE_DEV_DEPENDS:=qt6quick-dev

QT_MODULE:=qttools

include ../common.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/nls.mk
include ../cmake.mk

QT6TOOLS_OPTIONS:= \
	-DFEATURE_linguist=ON \
	-DFEATURE_assistant=OFF \
	-DFEATURE_clang=OFF \
	-DFEATURE_clang_rtti=OFF \
	-DFEATURE_clangcpp=OFF \
	-DFEATURE_qdoc=OFF \
	-DFEATURE_designer=OFF \
	-DFEATURE_distancefieldgenerator=OFF \
	-DFEATURE_pixeltool=OFF \
	-DFEATURE_qdbus=OFF \
	-DFEATURE_qev=OFF \
	-DFEATURE_qtattributionsscanner=OFF \
	-DFEATURE_qtdiag=OFF \
	-DFEATURE_qtplugininfo=OFF \
	-DCMAKE_DISABLE_FIND_PACKAGE_WrapLibClang=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6Xml=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6Quick=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6QuickWidgets=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6QmlLSPrivate=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6Sql=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6PrintSupport=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6OpenGL=ON \
	-DCMAKE_DISABLE_FIND_PACKAGE_Qt6OpenGLWidgets=ON

CMAKE_OPTIONS += \
	$(QT6TOOLS_OPTIONS) \
	-DFEATURE_kmap2qmap=OFF \
	-DCMAKE_REQUIRE_FIND_PACKAGE_Qt6Qml=ON

define Package/qt6tools
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  TITLE:=Qt6 Linguist tools
  URL:=https://www.qt.io
  DEPENDS:=+qt6base-core +qt6base-gui +qt6base-widgets +qt6quick-qml +libstdcpp
endef

define Package/qt6tools/install
	$(INSTALL_DIR) $(1)/usr/bin/qt6 $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6UiTools.so.* $(1)/usr/lib/
	for tool in lupdate lrelease lconvert; do \
		[ ! -x $(PKG_INSTALL_DIR)/usr/bin/qt6/$$$$tool ] || { \
			$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/qt6/$$$$tool \
				$(1)/usr/bin/qt6/; \
			$(LN) qt6/$$$$tool $(1)/usr/bin/$$$$tool; \
		}; \
	done
endef

define Package/qt6tools-dev
  $(call Package/qt6tools)
  TITLE+= development files
  DEPENDS:=+qt6tools +qt6quick-dev
endef

define Package/qt6tools-dev/install
	$(INSTALL_DIR) $(1)/usr/bin/qt6 $(1)/usr/include/qt6 $(1)/usr/lib/cmake \
		$(1)/usr/lib/pkgconfig $(1)/usr/lib/qt6/metatypes
	$(INSTALL_BIN) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/qt6/,lcheck lrelease-pro lupdate-pro ltext2id) $(1)/usr/bin/qt6/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/qt6/,QtUiPlugin QtUiTools) $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6UiTools.so $(1)/usr/lib/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/cmake/,Qt6Linguist Qt6LinguistTools Qt6UiPlugin Qt6UiTools*) $(1)/usr/lib/cmake/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/,Qt6Linguist.pc Qt6UiPlugin.pc Qt6UiTools.pc) $(1)/usr/lib/pkgconfig/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/qt6uitools_metatypes.json $(1)/usr/lib/qt6/metatypes/
endef

$(eval $(call BuildPackage,qt6tools))
$(eval $(call BuildPackage,qt6tools-dev))
