include $(TOPDIR)/rules.mk

PKG_NAME:=vulkan-tools
PKG_VERSION:=1.4.363.0
PKG_RELEASE:=1

PKG_SOURCE:=Vulkan-Tools-vulkan-sdk-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/KhronosGroup/Vulkan-Tools/tar.gz/vulkan-sdk-$(PKG_VERSION)?
PKG_HASH:=6cbeb83294434e636a0c78760f1a6dfe3e50c1bab0cffa154603ce73e70508f1

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=Apache-2.0
PKG_LICENSE_FILES:=LICENSE.txt

PKG_BUILD_DIR:=$(BUILD_DIR)/Vulkan-Tools-vulkan-sdk-$(PKG_VERSION)

CMAKE_BINARY_SUBDIR:=build
CMAKE_INSTALL:=1

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

NATIVE_DEV_DEPENDS:=vulkan-headers vulkan-loader-dev VULKAN_LOADER_WAYLAND:libwayland-dev VULKAN_LOADER_X11:libX11-dev \
	VULKAN_LOADER_X11:libXrandr-dev VULKAN_LOADER_XCB:libxcb-dev \
	PACKAGE_vkcube:wayland-protocols-dev
NATIVE_TOOL_DEPENDS:=VULKAN_LOADER_WAYLAND:wayland-scanner
PKG_CONFIG_DEPENDS+=CONFIG_VULKAN_LOADER_WAYLAND CONFIG_VULKAN_LOADER_X11 CONFIG_VULKAN_LOADER_XCB CONFIG_PACKAGE_vkcube

CMAKE_OPTIONS += \
	-DBUILD_VULKANINFO=ON \
	-DBUILD_CUBE=$(if $(CONFIG_PACKAGE_vkcube),ON,OFF) \
	-DBUILD_ICD=OFF \
	-DBUILD_TESTS=OFF \
	-DBUILD_WSI_XCB_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_XCB),ON,OFF) \
	-DBUILD_WSI_XLIB_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_X11),ON,OFF) \
	-DBUILD_WSI_WAYLAND_SUPPORT=$(if $(CONFIG_VULKAN_LOADER_WAYLAND),ON,OFF) \
	-DBUILD_WSI_DIRECTFB_SUPPORT=OFF

define Package/vulkaninfo
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Video
  TITLE:=vulkaninfo
  URL:=https://github.com/KhronosGroup/Vulkan-Tools
  DEPENDS:=+libstdcpp +vulkan-loader +VULKAN_LOADER_WAYLAND:libwayland +VULKAN_LOADER_X11:libX11 +VULKAN_LOADER_XCB:libxcb
endef

define Package/vulkaninfo/description
The Khronos official Vulkan utilities package. Provides vulkaninfo,
a tool for querying Vulkan installations: enumerated GPUs, supported
extensions, format properties, surface capabilities, etc.
endef

define Package/vulkaninfo/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/vulkaninfo $(1)/usr/bin
endef

$(eval $(call BuildPackage,vulkaninfo))

define Package/vkcube
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=Video
  TITLE:=Vulkan WSI demo
  DEPENDS:=+libstdcpp +vulkan-loader +VULKAN_LOADER_WAYLAND:libwayland +VULKAN_LOADER_X11:libX11 +VULKAN_LOADER_XCB:libxcb
endef

define Package/vkcube/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/vkcube $(1)/usr/bin/
endef

$(eval $(call BuildPackage,vkcube))
