include $(TOPDIR)/rules.mk

PKG_NAME:=glslang
# 16.6.0 references the same commit as the Vulkan SDK 1.4.363.0 release tag
# (vulkan-sdk-1.4.363.0); use the semver tag here to keep package-manager
# version comparisons monotonic.
PKG_VERSION:=16.6.0
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/KhronosGroup/$(PKG_NAME)/tar.gz/$(PKG_VERSION)?
PKG_HASH:=9c09b901149c729df745057dafa815278aaa101b84d2b6e14f16a42de52f97f2

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=BSD-3-Clause BSD-2-Clause MIT Apache GPL-3.0-or-later
PKG_LICENSE_FILES:=LICENSE.txt

NATIVE_DEV_DEPENDS:=spirv-headers spirv-tools-dev
NATIVE_TOOL_DEPENDS:=cmake ninja python3
PKG_BUILD_FLAGS:=gc-sections no-lto

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=ON \
	-DENABLE_OPT=ON \
	-DALLOW_EXTERNAL_SPIRV_TOOLS=ON

define Package/glslang
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=GLSL/ESSL, HLSL and SPIR-V generator
  URL:=https://github.com/KhronosGroup/glslang
  DEPENDS:=+libstdcpp
endef

define Package/glslang-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=Glslang headers and CMake package
  DEPENDS:=+glslang +spirv-tools-dev
endef

define Package/glslang/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/glslang* $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib*.so.* $(1)/usr/lib/
endef

define Package/glslang-dev/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include $(1)/usr/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake $(PKG_INSTALL_DIR)/usr/lib/lib*.so $(1)/usr/lib/
endef

$(eval $(call BuildPackage,glslang))
$(eval $(call BuildPackage,glslang-dev))
