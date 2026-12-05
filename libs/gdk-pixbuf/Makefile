include $(TOPDIR)/rules.mk

PKG_NAME:=gdk-pixbuf
PKG_VERSION:=2.44.8
PKG_RELEASE:=2

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=@GNOME/$(PKG_NAME)/$(basename $(PKG_VERSION))
PKG_HASH:=919f529512961a12e81cd4b4b466a48c3933469e7f9a310c6513cd4fb252ba3c

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=LGPL-2.1-or-later
PKG_LICENSE_FILES:=COPYING
PKG_CPE_ID:=cpe:/a:gnome:gdk-pixbuf


NATIVE_DEV_DEPENDS:=glib2-dev giflib-dev libpng-dev libtiff-dev libjpeg-turbo-dev
NATIVE_TOOL_DEPENDS:=shared-mime-info

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

MESON_ARGS += \
	-Ddocumentation=false \
	-Dglycin=disabled \
	-Dinstalled_tests=false \
	-Dman=false \
	-Dtests=false

define Package/libgdk-pixbuf
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  DEPENDS:=+glib2-gir +giflib +libpng +libtiff +libjpeg +shared-mime-info
  TITLE:=GdkPixbuf: Image loading library
  URL:=http://www.gtk.org/
endef

define Package/libgdk-pixbuf/description
  GdkPixbuf is a library that loads image data in various formats and stores it as linear buffers in memory.
endef

include $(INCLUDE_DIR)/gobject-introspection.mk
MESON_ARGS += -Dintrospection=enabled

define Package/libgdk-pixbuf-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libgdk-pixbuf
  DEPENDS:=+libgdk-pixbuf +glib2-dev +libpng-dev +libjpeg-turbo-dev +libtiff-dev
endef

define Package/libgdk-pixbuf-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,gdk-pixbuf-2.0) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libgdk_pixbuf*.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/
	$(INSTALL_DIR) $(1)/usr/share/gir-1.0
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/share/gir-1.0/*.gir $(1)/usr/share/gir-1.0/
endef

define Package/libgdk-pixbuf/install
	$(INSTALL_DIR) $(1)/usr/lib/girepository-1.0
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/girepository-1.0/*.typelib $(1)/usr/lib/girepository-1.0/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib/

	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/
endef

$(eval $(call BuildPackage,libgdk-pixbuf))
$(eval $(call BuildPackage,libgdk-pixbuf-dev))
