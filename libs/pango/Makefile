include $(TOPDIR)/rules.mk

PKG_NAME:=pango
PKG_VERSION:=1.58.2
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/$(PKG_NAME)/$(basename $(PKG_VERSION))
PKG_HASH:=342385b6ca3b7c73455d7c80a13b7dbe4489e00bc3bd4c5bd6ed4dce421e374a

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=LGPL-2.0-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:pango

PKG_INSTALL:=1

PKG_FORTIFY_SOURCE:=0

NATIVE_DEV_DEPENDS:=glib2-dev fribidi-dev harfbuzz-dev libcairo-dev libfreetype-dev fontconfig-dev libexpat-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libpango
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  TITLE:=libpango
  URL:=https://www.pango.org/
  DEPENDS:=+glib2-gir +glib2 +fribidi +harfbuzz +libcairo
endef

MESON_ARGS += \
	-Dgtk_doc=false \
	-Dsysprof=disabled

define package/libpango/decription
endef

include $(INCLUDE_DIR)/gobject-introspection.mk
MESON_ARGS += -Dintrospection=enabled

define Package/libpango-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libpango
  DEPENDS:=+libpango +glib2-dev +harfbuzz-dev +fribidi-dev +libcairo-dev +libfreetype-dev +fontconfig-dev
endef

define Package/libpango-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,pango-1.0) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libpango*.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/share/gir-1.0
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/gir-1.0/*.gir $(1)/usr/share/gir-1.0/
endef

define Package/libpango/install
	$(INSTALL_DIR) $(1)/usr/lib/girepository-1.0
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/girepository-1.0/*.typelib $(1)/usr/lib/girepository-1.0/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libpango))
$(eval $(call BuildPackage,libpango-dev))
