include $(TOPDIR)/rules.mk

PKG_NAME:=spirv-tools
PKG_VERSION:=1.4.363.0
PKG_RELEASE:=1

PKG_SOURCE:=SPIRV-Tools-vulkan-sdk-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/KhronosGroup/SPIRV-Tools/tar.gz/vulkan-sdk-$(PKG_VERSION)?
PKG_HASH:=e6c83a215538fbfd265ccf398d3877985055df1273dbed73912bd05307664688

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DIR:=$(BUILD_DIR)/SPIRV-Tools-vulkan-sdk-$(PKG_VERSION)

NATIVE_DEV_DEPENDS:=spirv-headers
NATIVE_TOOL_DEPENDS:=cmake ninja python3

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=OFF \
	-DSPIRV-Headers_SOURCE_DIR=/usr \
	-DSPIRV_SKIP_TESTS=ON \
	-DSPIRV_WERROR=OFF

define Package/libspirv-tools
  SECTION:=libs
  CATEGORY:=Libraries
  TITLE:=SPIR-V shared library
  DEPENDS:=+libstdcpp
endef

define Package/spirv-tools
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=SPIR-V assembler, validator and tools
  DEPENDS:=+libstdcpp
endef

define Package/spirv-tools-dev
  SECTION:=devel
  CATEGORY:=Development
  TITLE:=SPIR-V Tools development files
  DEPENDS:=+libspirv-tools +spirv-tools +spirv-headers
endef

define Package/libspirv-tools/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libSPIRV-Tools-shared.so* $(1)/usr/lib/
endef

define Package/spirv-tools/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/spirv-* $(1)/usr/bin/
endef

define Package/spirv-tools-dev/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/include $(1)/usr/
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/lib/,cmake pkgconfig libSPIRV-Tools*.a) $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libspirv-tools))
$(eval $(call BuildPackage,spirv-tools))
$(eval $(call BuildPackage,spirv-tools-dev))
