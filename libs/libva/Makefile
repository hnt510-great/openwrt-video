include $(TOPDIR)/rules.mk

PKG_NAME:=libva
PKG_VERSION:=2.24.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/intel/$(PKG_NAME)/tar.gz/$(PKG_VERSION)?
PKG_HASH:=0b4a3649ee8d683b9cce2ef094df4fb039d276c0cef7e49337c43d3b297b9f42

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

NATIVE_DEV_DEPENDS:=libdrm-dev LIBVA_WAYLAND:libwayland-dev LIBVA_X11:libX11-dev \
	LIBVA_X11:libXext-dev LIBVA_X11:libXfixes-dev LIBVA_X11:libxcb-dev LIBVA_GLX:libglvnd-dev
NATIVE_TOOL_DEPENDS:=LIBVA_WAYLAND:wayland-scanner
PKG_CONFIG_DEPENDS+=CONFIG_LIBVA_DRM CONFIG_LIBVA_WAYLAND CONFIG_LIBVA_X11 CONFIG_LIBVA_GLX

define Package/libva
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  TITLE:=Video Acceleration API
  URL:=https://intel.github.io/libva/
  DEPENDS:=+libdrm +LIBVA_WAYLAND:libwayland +LIBVA_X11:libX11 \
	+LIBVA_X11:libXext +LIBVA_X11:libXfixes +LIBVA_X11:libxcb +LIBVA_GLX:libglvnd
endef

define Package/libva/config
config LIBVA_DRM
	bool "VA-API DRM display"
	depends on PACKAGE_libva
	default y

config LIBVA_WAYLAND
	bool "VA-API Wayland display"
	depends on PACKAGE_libva
	default y

config LIBVA_X11
	bool "VA-API X11 display"
	depends on PACKAGE_libva
	default n

config LIBVA_GLX
	bool "VA-API GLX interop"
	depends on LIBVA_X11
	default n
endef

define Package/libva/description
Libva is an implementation for VA-API (Video Acceleration API)

VA-API is an open-source library and API specification, which provides access
to graphics hardware acceleration capabilities for video processing.
It consists of a main library and driver-specific acceleration backends for
each supported hardware vendor.
endef

MESON_ARGS += \
	-Ddisable_drm=$(if $(CONFIG_LIBVA_DRM),false,true) \
	-Dwith_x11=$(if $(CONFIG_LIBVA_X11),yes,no) \
	-Dwith_glx=$(if $(CONFIG_LIBVA_GLX),yes,no) \
	-Dwith_wayland=$(if $(CONFIG_LIBVA_WAYLAND),yes,no) \
	-Dwith_win32=no \
	-Dwith_legacy= \
	-Denable_docs=false

define Package/libva/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libva*.so.* $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libva))

define Package/libva-dev
  $(call Package/libva)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+libva +libdrm-dev +LIBVA_WAYLAND:libwayland-dev +LIBVA_X11:libX11-dev +LIBVA_GLX:libglvnd-dev
endef

define Package/libva-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include/va $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libva*.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libva*.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libva-dev))
