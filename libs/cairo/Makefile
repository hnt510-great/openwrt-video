include $(TOPDIR)/rules.mk

PKG_NAME:=cairo
PKG_VERSION:=1.18.4
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://cairo.freedesktop.org/releases/
PKG_HASH:=445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=LGPL-2.1-or-later MPL-1.1
PKG_LICENSE_FILES:=COPYING COPYING-LGPL-2.1 COPYING-MPL-1.1

NATIVE_DEV_DEPENDS:=libpng-dev libfreetype-dev fontconfig-dev libmesa-dev pixman-dev glib2-dev libjpeg-turbo-dev zlib-dev liblzo-dev libX11-dev libXext-dev libXrender-dev libxcb-dev

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/libcairo
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  TITLE:=cairo
  URL:=https://cairo.freedesktop.org/
  DEPENDS:=+libpng +libfreetype +fontconfig +libmesa +pixman +glib2 +libjpeg +zlib +liblzo +libX11 +libXext +libXrender +libxcb
endef

define Package/libcairo/description
  Cairo is a 2D graphics library with support for multiple output devices.
endef

MESON_ARGS += \
	-Ddwrite=disabled \
	-Dfontconfig=enabled \
	-Dfreetype=enabled \
	-Dpng=enabled \
	-Dxcb=enabled \
	-Dxlib=enabled \
	-Dxlib-xcb=disabled \
	-Dzlib=enabled

define Package/libcairo-dev
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE:=Development files for libcairo
  DEPENDS:=+libcairo +libpng-dev +libfreetype-dev +fontconfig-dev +pixman-dev +zlib-dev \
	+libX11-dev +libXext-dev +libXrender-dev +libxcb-dev
endef

define Package/libcairo-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/include/,cairo) $(1)/usr/include/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,libcairo*.so) $(1)/usr/lib/
	$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/
endef

define Package/libcairo/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/lib/cairo
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cairo/*.so $(1)/usr/lib/cairo
endef

$(eval $(call BuildPackage,libcairo))
$(eval $(call BuildPackage,libcairo-dev))
