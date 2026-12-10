include $(TOPDIR)/rules.mk

PKG_NAME:=llvm-project
PKG_VERSION:=23.1.6
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).src.tar.xz
PKG_SOURCE_URL:=https://github.com/llvm/llvm-project/releases/download/llvmorg-$(PKG_VERSION)
PKG_HASH:=d3b86ab29cfb4445a6652e5c2642ccc75e04e38084dde3701d323320f35a31da
PKG_CPE_ID:=cpe:/a:llvm:llvm

LLVM_MAJOR_VERSION:=$(firstword $(subst ., ,$(PKG_VERSION)))

SPIRV_LLVM_TRANSLATOR_VERSION:=23.1.3
SPIRV_LLVM_TRANSLATOR_FILE:=SPIRV-LLVM-Translator-$(SPIRV_LLVM_TRANSLATOR_VERSION).tar.gz
SPIRV_LLVM_TRANSLATOR_URL:=https://codeload.github.com/KhronosGroup/SPIRV-LLVM-Translator/tar.gz/v$(SPIRV_LLVM_TRANSLATOR_VERSION)?
SPIRV_LLVM_TRANSLATOR_HASH:=9ed57de3f31c575c836bef8f05ce5dfa98a8d80e64d948a02aac83c2e124f842

PKG_MAINTAINER:=OpenWrt Developers
PKG_LICENSE:=Apache-2.0 WITH LLVM-exception
PKG_LICENSE_FILES:=LICENSE.TXT

PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION).src

CMAKE_SOURCE_SUBDIR:=llvm
CMAKE_BINARY_SUBDIR:=openwrt-native-build

PKG_CONFIG_DEPENDS:= \
	CONFIG_LLVM_TARGET_X86 CONFIG_LLVM_TARGET_BPF \
	CONFIG_LLVM_TARGET_AMDGPU CONFIG_LLVM_TARGET_NVPTX \
	CONFIG_LLVM_ENABLE_LLD CONFIG_LLVM_ENABLE_SPIRV_TRANSLATOR \
	CONFIG_LLVM_LINK_DYLIB CONFIG_LLVM_ENABLE_RTTI \
	CONFIG_LLVM_ENABLE_ZLIB CONFIG_LLVM_ENABLE_ZSTD CONFIG_LLVM_ENABLE_LIBXML2 \
	CONFIG_LLVM_ENABLE_ASSERTIONS CONFIG_LLVM_PARALLEL_LINK_JOBS

NATIVE_DEV_DEPENDS:= \
	LLVM_ENABLE_SPIRV_TRANSLATOR:spirv-headers LLVM_ENABLE_SPIRV_TRANSLATOR:spirv-tools-dev \
	LLVM_ENABLE_ZLIB:zlib-dev LLVM_ENABLE_ZSTD:libzstd-dev LLVM_ENABLE_LIBXML2:libxml2-dev
NATIVE_TOOL_DEPENDS:=cmake ninja pkgconf python3
# LLVM uses a Ninja link pool for memory-intensive links.
PKG_BUILD_FLAGS:=no-lto

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/cmake.mk

define Download/spirv-llvm-translator
  FILE:=$(SPIRV_LLVM_TRANSLATOR_FILE)
  URL:=$(SPIRV_LLVM_TRANSLATOR_URL)
  HASH:=$(SPIRV_LLVM_TRANSLATOR_HASH)
endef

LLVM_TARGETS:= \
	$(if $(CONFIG_LLVM_TARGET_X86),X86) \
	$(if $(CONFIG_LLVM_TARGET_BPF),BPF) \
	$(if $(CONFIG_LLVM_TARGET_AMDGPU),AMDGPU) \
	$(if $(CONFIG_LLVM_TARGET_NVPTX),NVPTX)
LLVM_SYSTEM_LIBS:=+LLVM_ENABLE_ZLIB:zlib +LLVM_ENABLE_ZSTD:libzstd +LLVM_ENABLE_LIBXML2:libxml2
# Keep both build modes resolvable in the same package metadata.
LLVM_LINK_DEPS:=+LLVM_LINK_DYLIB:libllvm $(LLVM_SYSTEM_LIBS)

CMAKE_OPTIONS += \
	-DBUILD_SHARED_LIBS=OFF \
	-DLLVM_TARGETS_TO_BUILD="$(subst $(space),;,$(strip $(LLVM_TARGETS)))" \
	-DLLVM_TARGET_ARCH=X86 \
	-DLLVM_DEFAULT_TARGET_TRIPLE=x86_64-openwrt-linux-gnu \
	-DLLVM_HOST_TRIPLE=x86_64-openwrt-linux-gnu \
	-DDEFAULT_SYSROOT="" \
	-DLLVM_ENABLE_PROJECTS="clang$(if $(CONFIG_LLVM_ENABLE_LLD),;lld)" \
	-DLLVM_INCLUDE_BENCHMARKS=OFF \
	-DLLVM_INCLUDE_DOCS=OFF \
	-DLLVM_INCLUDE_EXAMPLES=OFF \
	-DLLVM_INCLUDE_TESTS=OFF \
	-DCLANG_INCLUDE_TESTS=OFF \
	-DLLD_INCLUDE_TESTS=OFF \
	-DLLVM_ENABLE_BINDINGS=OFF \
	-DLLVM_ENABLE_LIBEDIT=OFF \
	-DLLVM_ENABLE_LIBPFM=OFF \
	-DLLVM_ENABLE_CURL=OFF \
	-DLLVM_ENABLE_HTTPLIB=OFF \
	-DLLVM_ENABLE_TERMINFO=OFF \
	-DLLVM_ENABLE_Z3_SOLVER=OFF \
	-DLLVM_BUILD_TOOLS=ON \
	-DLLVM_INSTALL_UTILS=OFF \
	-DLLVM_CONFIG_INSTALL_TREE_ONLY=ON \
	-DLLVM_PARALLEL_LINK_JOBS=$(or $(CONFIG_LLVM_PARALLEL_LINK_JOBS),2) \
	$(call cmake_bool,CONFIG_LLVM_LINK_DYLIB,LLVM_BUILD_LLVM_DYLIB LLVM_LINK_LLVM_DYLIB CLANG_LINK_CLANG_DYLIB) \
	$(call cmake_bool,CONFIG_LLVM_ENABLE_RTTI,LLVM_ENABLE_RTTI) \
	$(call cmake_bool,CONFIG_LLVM_ENABLE_ASSERTIONS,LLVM_ENABLE_ASSERTIONS) \
	-DLLVM_ENABLE_ZLIB=$(if $(CONFIG_LLVM_ENABLE_ZLIB),FORCE_ON,OFF) \
	-DLLVM_ENABLE_ZSTD=$(if $(CONFIG_LLVM_ENABLE_ZSTD),FORCE_ON,OFF) \
	-DLLVM_ENABLE_LIBXML2=$(if $(CONFIG_LLVM_ENABLE_LIBXML2),FORCE_ON,OFF) \
	$(if $(CONFIG_LLVM_ENABLE_SPIRV_TRANSLATOR), \
		-DLLVM_EXTERNAL_SPIRV_HEADERS_SOURCE_DIR=/usr \
		-DLLVM_SPIRV_INCLUDE_TESTS=OFF \
		-DLLVM_TOOL_SPIRV_LLVM_TRANSLATOR_$(SPIRV_LLVM_TRANSLATOR_VERSION)_BUILD=ON, \
		-DLLVM_TOOL_SPIRV_LLVM_TRANSLATOR_$(SPIRV_LLVM_TRANSLATOR_VERSION)_BUILD=OFF)

define Build/Patch
	$(STAGING_DIR_HOST)/bin/libdeflate-gzip -dc $(DL_DIR)/$(SPIRV_LLVM_TRANSLATOR_FILE) | \
		$(TAR) -C $(PKG_BUILD_DIR)/llvm/projects $(TAR_OPTIONS)
	$(call Build/Patch/Default)
endef

define Package/llvm-library
  SECTION:=libs
  CATEGORY:=Libraries
  URL:=https://llvm.org/
  DEPENDS:=+libstdcpp
endef

define Package/llvm-program
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=LLVM
  URL:=https://llvm.org/
endef

define Package/libllvm
  $(call Package/llvm-library)
  TITLE:=LLVM shared library
  DEPENDS+=@LLVM_LINK_DYLIB $(LLVM_SYSTEM_LIBS)
endef

define Package/libclang
  $(call Package/llvm-library)
  TITLE:=Clang C API library
  DEPENDS+=$(LLVM_LINK_DEPS)
endef

define Package/libclang-cpp
  $(call Package/llvm-library)
  TITLE:=Clang C++ shared library
  DEPENDS+=$(LLVM_LINK_DEPS)
endef

define Package/liblto
  $(call Package/llvm-library)
  TITLE:=LLVM Link Time Optimization library
  DEPENDS+=$(LLVM_LINK_DEPS)
endef

define Package/libremarks
  $(call Package/llvm-library)
  TITLE:=LLVM optimization remarks library
  DEPENDS+=$(LLVM_LINK_DEPS)
endef

define Package/libllvmspirv
  $(call Package/llvm-library)
  TITLE:=LLVM/SPIR-V translation library
  DEPENDS+=@LLVM_ENABLE_SPIRV_TRANSLATOR $(LLVM_LINK_DEPS)
endef

define Package/llvm-tools
  $(call Package/llvm-program)
  TITLE:=LLVM command-line tools
  DEPENDS:=+libstdcpp +liblto $(LLVM_LINK_DEPS) +LLVM_ENABLE_SPIRV_TRANSLATOR:libllvmspirv
endef

define Package/clang
  $(call Package/llvm-program)
  TITLE:=Clang C and C++ compiler
  DEPENDS:=+gcc +binutils +libc-dev +libstdcpp $(LLVM_LINK_DEPS) +LLVM_LINK_DYLIB:libclang-cpp
endef

define Package/lld
  $(call Package/llvm-program)
  TITLE:=LLVM linker
  DEPENDS:=@LLVM_ENABLE_LLD +libstdcpp $(LLVM_LINK_DEPS)
endef

define Package/llvm-dev
  $(call Package/llvm-program)
  TITLE:=LLVM, Clang and LLD development files
  DEPENDS:=+clang +LLVM_ENABLE_LLD:lld +llvm-tools +libclang +libclang-cpp +liblto +libremarks \
	+LLVM_ENABLE_SPIRV_TRANSLATOR:libllvmspirv +LLVM_ENABLE_ZLIB:zlib-dev +LLVM_ENABLE_ZSTD:libzstd-dev +LLVM_ENABLE_LIBXML2:libxml2-dev
endef

define Package/llvm-toolchain
  $(call Package/llvm-program)
  TITLE:=Complete LLVM development toolchain
  DEPENDS:=+clang +LLVM_ENABLE_LLD:lld +llvm-tools +llvm-dev +libclang +liblto +libremarks \
	+LLVM_ENABLE_SPIRV_TRANSLATOR:libllvmspirv +spirv-tools +glslang
endef

define Package/llvm-toolchain/config
	source "$(SOURCE)/Config.in"
endef

define Package/llvm-toolchain/install
	true
endef

define InstallVersionedLibrary
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/$(2).so.* $(1)/usr/lib/
endef

define Package/libllvm/install
	$(call InstallVersionedLibrary,$(1),libLLVM)
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libLLVM-$(LLVM_MAJOR_VERSION).so $(1)/usr/lib/
endef

define Package/libclang/install
	$(call InstallVersionedLibrary,$(1),libclang)
endef

define Package/libclang-cpp/install
	$(call InstallVersionedLibrary,$(1),libclang-cpp)
endef

define Package/liblto/install
	$(call InstallVersionedLibrary,$(1),libLTO)
endef

define Package/libremarks/install
	$(call InstallVersionedLibrary,$(1),libRemarks)
endef

define Package/libllvmspirv/install
	$(call InstallVersionedLibrary,$(1),libLLVMSPIRVLib)
endef

# Keep the installed tools referenced by the LLVM and Clang CMake exports.
define Package/llvm-tools/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/llvm-* $(PKG_INSTALL_DIR)/usr/bin/clang-offload-packager $(1)/usr/bin/
	$(RM) $(addprefix $(1)/usr/bin/,llvm-config llvm-tblgen)
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,dsymutil llc lli llubi opt reduce-chunk-list sancov sanstats verify-uselistorder) $(1)/usr/bin/
endef

define Package/clang/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/clang* $(1)/usr/bin/
	$(RM) $(addprefix $(1)/usr/bin/,clang-tblgen clang-offload-packager)
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,diagtool offload-arch amdgpu-arch nvptx-arch) $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/clang $(1)/usr/lib/
endef

define Package/lld/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,lld ld.lld ld64.lld lld-link wasm-ld) $(1)/usr/bin/
endef

define Package/llvm-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/lib
	$(CP) $(addprefix $(PKG_INSTALL_DIR)/usr/bin/,llvm-config llvm-tblgen clang-tblgen) $(1)/usr/bin/
	$(CP) $(PKG_INSTALL_DIR)/usr/include $(1)/usr/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake $(PKG_INSTALL_DIR)/usr/lib/*.a $(PKG_INSTALL_DIR)/usr/lib/*.so $(1)/usr/lib/
	$(RM) $(1)/usr/lib/libLLVM-$(LLVM_MAJOR_VERSION).so
	$(if $(CONFIG_LLVM_ENABLE_SPIRV_TRANSLATOR),$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig $(1)/usr/lib/)
endef

$(eval $(call Download,spirv-llvm-translator))
$(eval $(call BuildPackage,libllvm))
$(eval $(call BuildPackage,libclang))
$(eval $(call BuildPackage,libclang-cpp))
$(eval $(call BuildPackage,liblto))
$(eval $(call BuildPackage,libremarks))
$(eval $(call BuildPackage,libllvmspirv))
$(eval $(call BuildPackage,llvm-tools))
$(eval $(call BuildPackage,clang))
$(eval $(call BuildPackage,lld))
$(eval $(call BuildPackage,llvm-dev))
$(eval $(call BuildPackage,llvm-toolchain))
