include $(TOPDIR)/rules.mk

PKG_NAME:=libdisplay-info
PKG_VERSION:=0.4.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://gitlab.freedesktop.org/emersion/libdisplay-info/-/archive/$(PKG_VERSION)
PKG_HASH:=787b58aec473830b0030251ba2b880560b4b3853dc5d6961a6e9701abae29b55

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

NATIVE_DEV_DEPENDS:=hwdata-dev

define Package/libdisplay-info
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  TITLE:=EDID and DisplayID library
  DEPENDS:=+edid-decode
  URL:=https://gitlab.freedesktop.org/emersion/libdisplay-info
endef

define Package/libdisplay-info/description
  EDID and DisplayID library for use with compositors.
endef

define Package/libdisplay-info/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so.* $(1)/usr/lib
endef

$(eval $(call BuildPackage,libdisplay-info))

define Package/libdisplay-info-dev
  $(call Package/libdisplay-info)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+libdisplay-info
endef

define Package/libdisplay-info-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/libdisplay-info $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libdisplay-info.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libdisplay-info.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libdisplay-info-dev))
