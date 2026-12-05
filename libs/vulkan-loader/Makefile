include $(TOPDIR)/rules.mk

PKG_NAME:=vulkan-loader
PKG_VERSION:=1.4.363.0
PKG_RELEASE:=1

PKG_SOURCE:=Vulkan-Loader-vulkan-sdk-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/KhronosGroup/Vulkan-Loader/tar.gz/vulkan-sdk-$(PKG_VERSION)?
PKG_HASH:=941eff558fc74f248745fb7df367640cf89a8457f216dae498a74ae14b6ba6f7

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE.txt

PKG_BUILD_DIR:=$(BUILD_DIR)/Vulkan-Loader-vulkan-sdk-$(PKG_VERSION)

CMAKE_BINARY_SUBDIR:=build
CMAKE_INSTALL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

NATIVE_DEV_DEPENDS:=vulkan-headers VULKAN_LOADER_WAYLAND:libwayland-dev VULKAN_LOADER_X11:libX11-dev \
	VULKAN_LOADER_X11:libXrandr-dev VULKAN_LOADER_XCB:libxcb-dev
PKG_CONFIG_DEPENDS+=CONFIG_VULKAN_LOADER_WAYLAND CONFIG_VULKAN_LOADER_X11 CONFIG_VULKAN_LOADER_XCB

CMAKE_OPTIONS += \
	-DBUILD_WSI_XCB_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_XCB),ON,OFF) \
	-DBUILD_WSI_XLIB_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_X11),ON,OFF) \
	-DBUILD_WSI_WAYLAND_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_WAYLAND),ON,OFF) \
	-DBUILD_WSI_DIRECTFB_SUPPORT=OFF

define Package/vulkan-loader
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  TITLE:=Vulkan Loader
  URL:=https://github.com/KhronosGroup/Vulkan-Loader
endef

define Package/vulkan-loader/config
config VULKAN_LOADER_WAYLAND
	bool "Vulkan Wayland WSI"
	depends on PACKAGE_vulkan-loader
	default y

config VULKAN_LOADER_X11
	bool "Vulkan Xlib WSI"
	depends on PACKAGE_vulkan-loader
	default y

config VULKAN_LOADER_XCB
	bool "Vulkan XCB WSI"
	depends on PACKAGE_vulkan-loader
	default y
endef

define Package/vulkan-loader/description
This project provides the Khronos official Vulkan Loader.
endef

define Package/vulkan-loader/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan.so.* $(1)/usr/lib
endef

$(eval $(call BuildPackage,vulkan-loader))

define Package/vulkan-loader-dev
  $(call Package/vulkan-loader)
  TITLE+= development files
  ABI_VERSION:=
  DEPENDS:=+vulkan-loader +vulkan-headers
endef

define Package/vulkan-loader-dev/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/{cmake,pkgconfig} $(1)/usr/lib/
endef

$(eval $(call BuildPackage,vulkan-loader-dev))
