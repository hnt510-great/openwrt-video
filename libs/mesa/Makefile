include $(TOPDIR)/rules.mk

PKG_NAME:=mesa
PKG_VERSION:=26.3.1
PKG_RELEASE:=1

PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_SOURCE_URL:=https://archive.mesa3d.org/
PKG_HASH:=4e4e438eac7b840a9383988cbb7c08dad8041da544b9319fc26d319fa7348961

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=BSD-3-Clause

PKG_INSTALL:=1

VENUS_PROTOCOL_VERSION:=1.1.3
VENUS_PROTOCOL_SOURCE:=venus-protocol-v$(VENUS_PROTOCOL_VERSION).tar.bz2

NATIVE_DEV_DEPENDS:=zlib-dev libzstd-dev libexpat-dev libdrm-dev libsensors-dev \
	libwayland-dev wayland-protocols-dev libva-dev vulkan-headers \
	libdisplay-info-dev systemd-dev elfutils-dev
NATIVE_TOOL_DEPENDS:=wayland-scanner glslang python3-mako python3-yaml python3-packaging

MESA_LLVM_DEV:=MESA_USE_LLVM:llvm-dev MESA_USE_LLVM:spirv-headers MESA_USE_LLVM:spirv-tools-dev
MESA_LLVM_TOOLS:=MESA_USE_LLVM:clang MESA_USE_LLVM:spirv-tools
NATIVE_DEV_DEPENDS/intel:=$(MESA_LLVM_DEV)
NATIVE_DEV_DEPENDS/amd:=$(MESA_LLVM_DEV)
NATIVE_DEV_DEPENDS/panfrost:=$(MESA_LLVM_DEV)
NATIVE_DEV_DEPENDS/llvmpipe:=$(MESA_LLVM_DEV)
NATIVE_DEV_DEPENDS/vulkan:=MESA_VULKAN_LLVM:llvm-dev MESA_VULKAN_LLVM:spirv-headers MESA_VULKAN_LLVM:spirv-tools-dev
NATIVE_DEV_DEPENDS/virtualization:=$(MESA_LLVM_DEV) libglvnd-dev xorgproto libX11-dev libXext-dev \
	libXfixes-dev libXrandr-dev libXxf86vm-dev libxcb-dev libxcb-keysyms-dev libxshmfence-dev
NATIVE_DEV_DEPENDS/broadcom:=libarchive-dev
NATIVE_TOOL_DEPENDS/intel:=$(MESA_LLVM_TOOLS)
NATIVE_TOOL_DEPENDS/panfrost:=$(MESA_LLVM_TOOLS)
NATIVE_TOOL_DEPENDS/virtualization:=$(MESA_LLVM_TOOLS)
NATIVE_TOOL_DEPENDS/vulkan:=MESA_VULKAN_CLC:clang MESA_VULKAN_CLC:spirv-tools
NATIVE_TOOL_DEPENDS/etnaviv:=python3-pycparser
NATIVE_TOOL_DEPENDS/teflon-etnaviv:=python3-pycparser

PKG_CONFIG_DEPENDS:= \
	CONFIG_MESA_USE_LLVM CONFIG_MESA_TARGET_LLVM CONFIG_MESA_SHARED_LLVM \
	CONFIG_MESA_VIRT_LLVMPIPE CONFIG_MESA_VIRT_AMD CONFIG_MESA_INTEL_RT \
	CONFIG_MESA_GALLIUM_VA CONFIG_MESA_VULKAN_LLVM CONFIG_MESA_VULKAN_CLC \
	CONFIG_BUILD_PATENTED \
	CONFIG_PACKAGE_libmesa-amd \
	CONFIG_PACKAGE_libmesa-intel \
	CONFIG_PACKAGE_libmesa-virtualization \
	CONFIG_PACKAGE_libmesa-tegra \
	CONFIG_PACKAGE_libmesa-etnaviv \
	CONFIG_PACKAGE_libmesa-broadcom \
	CONFIG_PACKAGE_libmesa-nouveau \
	CONFIG_PACKAGE_libmesa-lima \
	CONFIG_PACKAGE_libmesa-panfrost \
	CONFIG_PACKAGE_libmesa-virgl \
	CONFIG_PACKAGE_libmesa-zink \
	CONFIG_PACKAGE_libmesa-softpipe \
	CONFIG_PACKAGE_libmesa-llvmpipe \
	CONFIG_PACKAGE_libvulkan-broadcom \
	CONFIG_PACKAGE_libvulkan-imagination \
	CONFIG_PACKAGE_libvulkan-intel \
	CONFIG_PACKAGE_libvulkan-intel-hasvk \
	CONFIG_PACKAGE_libvulkan-lvp \
	CONFIG_PACKAGE_libvulkan-nouveau \
	CONFIG_PACKAGE_libvulkan-panfrost \
	CONFIG_PACKAGE_libvulkan-radeon \
	CONFIG_PACKAGE_libvulkan-virtio \
	CONFIG_PACKAGE_libteflon-rocket \
	CONFIG_PACKAGE_libteflon-etnaviv

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Download/venus-protocol
  FILE:=$(VENUS_PROTOCOL_SOURCE)
  URL:=https://gitlab.freedesktop.org/virgl/venus-protocol/-/archive/v$(VENUS_PROTOCOL_VERSION)/
  HASH:=b042228bb24d86d1319e9c0976cd56e33ca0e779dfff073c737938dd67c6a79f
endef

ifneq ($(filter virtualization,$(BUILD_VARIANT))$(CONFIG_PACKAGE_libvulkan-virtio),)
  $(eval $(call Download,venus-protocol))
endif

define Build/Prepare
	$(call Build/Prepare/Default)
	$(if $(filter virtio,$(MESA_VULKAN_DRIVERS)), \
		$(INSTALL_DIR) "$(PKG_BUILD_DIR)/subprojects/venus-protocol-$(VENUS_PROTOCOL_VERSION)"; \
		tar --strip-components=1 -xf "$(DL_DIR)/$(VENUS_PROTOCOL_SOURCE)" \
			-C "$(PKG_BUILD_DIR)/subprojects/venus-protocol-$(VENUS_PROTOCOL_VERSION)")
endef

define Package/mesa/Default
  SECTION:=libs
  CATEGORY:=Libraries
  SUBMENU:=Video
  DEPENDS:=@TARGET_x86_64 $(ATOMIC64_DEPENDS)
  TITLE:=Mesa3D
  URL:=https://www.mesa3d.org
endef

define Package/mesa3d
$(call Package/mesa/Default)
  HIDDEN:=1
endef

define Package/mesa3d/config
config HAVE_MESA
	bool
	default y

config MESA_USE_LLVM
	bool "Use LLVM for Mesa drivers"
	depends on x86_64 && LLVM_ENABLE_RTTI
	default y
	help
	  Enable LLVM-dependent Gallium and Vulkan driver variants.

config MESA_TARGET_LLVM
	bool
	depends on MESA_USE_LLVM
	default y if PACKAGE_libmesa-intel || PACKAGE_libmesa-virtualization || PACKAGE_libmesa-llvmpipe || PACKAGE_libvulkan-lvp
	default y if PACKAGE_libmesa-amd || MESA_VULKAN_LLVM

config MESA_VULKAN_CLC
	bool
	default y if PACKAGE_libvulkan-intel || PACKAGE_libvulkan-intel-hasvk || PACKAGE_libvulkan-panfrost

config MESA_VULKAN_LLVM
	bool
	default y if MESA_VULKAN_CLC || PACKAGE_libvulkan-radeon

config MESA_SHARED_LLVM
	bool "Link Mesa against shared LLVM"
	depends on MESA_USE_LLVM && LLVM_LINK_DYLIB
	default y

config MESA_VIRT_LLVMPIPE
	bool "LLVMpipe and Lavapipe in the Intel/VirtIO Mesa package"
	depends on PACKAGE_libmesa-virtualization && LLVM_TARGET_X86
	default y

config MESA_VIRT_AMD
	bool "RadeonSI and RADV in the Intel/VirtIO Mesa package"
	depends on PACKAGE_libmesa-virtualization && LLVM_TARGET_AMDGPU
	default n

config MESA_INTEL_RT
	bool "Intel Vulkan ray tracing"
	depends on TARGET_x86_64 && MESA_USE_LLVM && LLVM_ENABLE_SPIRV_TRANSLATOR
	default y

config MESA_GALLIUM_VA
	bool "Gallium VA-API drivers"
	depends on PACKAGE_libmesa-virtualization || PACKAGE_libmesa-amd || PACKAGE_libmesa-nouveau || PACKAGE_libmesa-virgl
	default n
endef

LIBMESA_PROVIDERS:=

define Package/libmesa/Default
$(call Package/mesa/Default)
  DEPENDS+=+libstdcpp +zlib +libdrm +libsensors +libwayland +libzstd +libexpat +libudev +libelf \
           +wayland-protocols
  PROVIDES:=libmesa
  CONFLICTS:=$(LIBMESA_PROVIDERS)
  LIBMESA_PROVIDERS+=$(1)
  TITLE+= OpenGL and friends
endef

define Package/libmesa-amd
$(call Package/libmesa/Default,$(1))
  TITLE+= (AMD)
  DEPENDS+=+accel-support +libdrm-amdgpu +libdrm-radeon +libelf \
	   @MESA_USE_LLVM @LLVM_TARGET_AMDGPU +MESA_SHARED_LLVM:libllvm
  VARIANT:=amd
endef

define Package/libmesa-amd/description
A collection of drivers for AMD Radeon dedicated GPUs.

AMD R300

The R300 driver supports AMD's Radeon R300 GPU series.

AMD R600

The R600 driver supports AMD's Radeon HD 2000 GPU series. It's
officially supported by AMD.

AMD RadeonSI

The RadeonSI OpenGL driver supports AMD's Southern Island GPUs and
later. It's officially supported by AMD.
endef

define Package/libmesa-intel
$(call Package/libmesa/Default,$(1))
  DEPENDS+=+accel-support +libdrm-intel @MESA_USE_LLVM @LLVM_TARGET_X86 @LLVM_ENABLE_SPIRV_TRANSLATOR +MESA_SHARED_LLVM:libllvm
  TITLE+= (Intel)
  VARIANT:=intel
endef

define Package/libmesa-virtualization
$(call Package/libmesa/Default,$(1))
  TITLE+= (Intel, VirtIO and software rendering)
  DEPENDS+=+accel-support +libdisplay-info +libdrm-intel +libexpat +libglvnd +libudev \
	+libX11 +libXext +libXfixes +libXrandr +libXxf86vm +libxcb +libxcb-keysyms +libxshmfence \
	@MESA_USE_LLVM @LLVM_TARGET_X86 @LLVM_ENABLE_SPIRV_TRANSLATOR @LIBGLVND_GLX \
	+MESA_SHARED_LLVM:libllvm +MESA_VIRT_AMD:libdrm-amdgpu +MESA_VIRT_AMD:libdrm-radeon
  VARIANT:=virtualization
endef

define Package/libmesa-virtualization/description
  A single Mesa provider with Intel iris/crocus/i915, VirtIO virgl and
  software softpipe drivers, plus Intel and VirtIO Vulkan ICDs. Shared
  EGL, GBM, Gallium and Vulkan libraries are installed once, so all
  render paths remain available in the same image.
endef

define Package/libmesa-intel/description
A collection of drivers for GPUs embedded in Intel's CPUs.

Intel Iris

The Iris driver supports Intel's Gen 8 hardware and later. It's
officially supported by Intel and is their next-generation Linux OpenGL
driver.

Intel Crocus

The Crocus driver supports Intel's Gen 7 hardware and earlier. It's
based on Iris and the former i965 driver, but is not officially
supported or endorsed by Intel.

Intel i915

The i915 driver supports older Intel i915 and i945 chipsets.
endef

define Package/libmesa-tegra
$(call Package/libmesa/Default,$(1))
  DEPENDS+=+accel-support +libdrm-tegra @(aarch64||arm)
  TITLE+= (NVIDIA Tegra)
  VARIANT:=tegra
endef

define Package/libmesa-tegra/description
The Nouveau driver built for GPUs embedded in the Tegra SoC family. It's
a reverse-engineered, community-developed driver, and is not endorsed by
NVIDIA.
endef

define Package/libmesa-etnaviv
$(call Package/libmesa/Default,$(1))
  DEPENDS+=+accel-support +libdrm-etnaviv @(aarch64||arm||mips||mips64||mipsel||mips64el||riscv64)
  TITLE+= (Vivante)
  VARIANT:=etnaviv
endef

define Package/libmesa-etnaviv/description
The Etnaviv driver supports the Vivante GCxxx series of embedded GPUs.
It's a reverse-engineered, community-developed driver, and is not
endorsed by Vivante.
endef

define Package/libmesa-nouveau
$(call Package/libmesa/Default,$(1))
  DEPENDS+=+accel-support +libdrm-nouveau
  TITLE+= (NVIDIA)
  VARIANT:=nouveau
endef

define Package/libmesa-nouveau/description
The Nouveau drivers supports a large set of NVIDIA chips, ranging from
NV04 found in the Riva TNT card to NVF0 found in the GeForce GTX 780.
It's a reverse-engineered, community-developed driver, and is not
endorsed by NVIDIA.
endef

define Package/libmesa-broadcom
$(call Package/libmesa/Default,$(1))
  TITLE+= (Broadcom)
  VARIANT:=broadcom
  DEPENDS+=+accel-support +libarchive @(aarch64||arm) @HAS_FPU
endef

define Package/libmesa-broadcom/description
Mesa’s VC4 graphics driver supports multiple implementations of
Broadcom's VideoCore IV GPU. It is notably used in the Raspberry Pi 0
through Raspberry Pi 3 hardware.
Along with GLES 2.0, the Mesa driver also exposes OpenGL 2.1, which is
mostly correct but with a few caveats.

Mesa’s V3D graphics driver stack includes a conformant GLES3.1 driver
called V3D, notably used on the Raspberry Pi 4 and Raspberry Pi 5.

This package contains both, VC4 and V3D drivers and covers all
RaspberryPi boards.
endef

define Package/libmesa-lima
$(call Package/libmesa/Default,$(1))
  TITLE+= (ARM Mali Utgard)
  VARIANT:=lima
  DEPENDS+=+accel-support @(aarch64||arm)
endef

define Package/libmesa-lima/description
Lima is an open source graphics driver which supports Mali Utgard
(Mali-4xx) embedded GPUs from ARM. It's a reverse-engineered,
community-developed driver, and is not endorsed by ARM. Lima was
upstreamed in Mesa 19.1 and Linux kernel 5.2.

Product         Architecture    Status
Mali-400        Utgard          Supported
Mali-450        Utgard          Supported
Mali-470        Utgard          Unsupported

Newer Mali chips based on the Midgard/Bifrost architectures (Mali T or G
series) are handled by the Panfrost driver, not Lima.
endef

define Package/libmesa-panfrost
$(call Package/libmesa/Default,$(1))
  TITLE+= (ARM Mali Midgard and later)
  VARIANT:=panfrost
  DEPENDS+=+accel-support @(aarch64||arm) @MESA_USE_LLVM
endef

define Package/libmesa-panfrost/description
The Panfrost driver stack includes an OpenGL ES implementation for Arm
Mali GPUs based on the Midgard, Bifrost and Valhall microarchitectures.
It is conformant on Mali-G52, Mali-G57 and Mali-G610, but non-conformant
on other GPUs. The following hardware is currently supported:

Models                          Architecture    OpenGL ES       OpenGL
T600, T620, T720                Midgard (v4)    2.0             2.1
T760, T820, T830 T860, T880     Midgard (v5)    3.1             3.1
G72                             Bifrost (v6)    3.1             3.1
G31, G51, G52, G76              Bifrost (v7)    3.1             3.1
G57                             Valhall (v9)    3.1             3.1
G310, G610                      Valhall (v10)   3.1             3.1

Other Midgard and Bifrost chips (e.g. G71) are not yet supported.
endef

define Package/libmesa-virgl
$(call Package/libmesa/Default,$(1))
  TITLE+= (VirtIO GL)
  VARIANT:=virgl
  DEPENDS+=+accel-support
endef

define Package/libmesa-virgl/description
VirGL is a virtual 3D GPU for use inside QEMU virtual machines, that
allows the guest operating system to use the capabilities of the host
GPU to accelerate 3D rendering. The plan is to have a guest GPU that is
fully independent of the host GPU.
endef

define Package/libmesa-zink
$(call Package/libmesa/Default,$(1))
  TITLE+= (Zink GL via Vulkan)
  VARIANT:=vulkan
  DEPENDS+=+accel-support +vulkan-loader
endef

define Package/libmesa-zink/description
The Zink driver is a Gallium driver that emits Vulkan API calls instead
of targeting a specific GPU architecture. This can be used to get full
desktop OpenGL support on devices that only support Vulkan.
endef

define Package/libmesa-softpipe
$(call Package/libmesa/Default,$(1))
  TITLE+= (Softpipe)
  VARIANT:=softpipe
  DEFAULT_VARIANT:=1
endef

define Package/libmesa-softpipe/description
The Softpipe driver is a reference software rasterizer; it's slow but
accurate. It's mostly useful for testing, and on systems that lack
support for LLVM.
endef

define Package/libmesa-llvmpipe
$(call Package/libmesa/Default,$(1))
  TITLE+= (LLVMpipe)
  DEPENDS+=@MESA_USE_LLVM @LLVM_TARGET_X86 +MESA_SHARED_LLVM:libllvm
  VARIANT:=llvmpipe
endef

define Package/libmesa-llvmpipe/description
The Gallium LLVMpipe driver is a software rasterizer that uses LLVM to
do runtime code generation. Shaders, point/line/triangle rasterization
and vertex processing are implemented with LLVM IR which is translated
to native CPU machine code. Also, the driver is multithreaded to take
advantage of multiple CPU cores (up to 32 at this time). It's the
fastest software rasterizer for Mesa.
endef

define Package/libvulkan-broadcom
$(call Package/mesa/Default)
  DEPENDS+=+accel-support +libdisplay-info +libdrm +libexpat +libstdcpp +libudev +libwayland +libzstd +zlib \
	   @(arm||aarch64) @HAS_FPU
  TITLE+= Broadcom Vulkan driver
  VARIANT:=vulkan
endef

define Package/libvulkan-broadcom/description
V3DV Vulkan graphics driver, notably used on the Raspberry Pi 4 and
Raspberry Pi 5.
endef

define Package/libvulkan-imagination
$(call Package/mesa/Default)
  DEPENDS+=+accel-support +libatomic +libdisplay-info +libdrm +libexpat +libstdcpp +libudev +libwayland +libzstd \
	   +zlib @(aarch64||arm||mips||mips64||mipsel||mips64el||riscv64)
  TITLE+= Imagination PowerVR driver (EXPERIMENTAL)
  VARIANT:=vulkan
endef

define Package/libvulkan-imagination/description
PowerVR is a Vulkan driver for Imagination Technologies PowerVR GPUs,
starting with those based on the Rogue architecture.

The driver is not yet fully conformant so it requires exporting
PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=1 to the environment before running
any Vulkan content.

The following hardware is currently in active development:

Product         Series          B.V.N.C         Vulkan  Conformant
GX6250          Series 6XT      4.40.2.51       1.0     No
AXE-1-16M       A-Series        33.15.11.3      1.0     No
BXS-4-64        B-Series        36.53.104.796   1.0     No
endef

define Package/libvulkan-intel
$(call Package/mesa/Default)
  DEPENDS+=+accel-support +libdisplay-info +libdrm-intel +libexpat +libstdcpp +libudev +libwayland +libzstd +zlib \
	   @(i386||i686||x86_64) @MESA_USE_LLVM @!PACKAGE_libmesa-virtualization @LLVM_ENABLE_SPIRV_TRANSLATOR
  TITLE+= Intel Gen9+ Vulkan driver
  VARIANT:=vulkan
endef

define Package/libvulkan-intel/description
Intel ANV for Skylake "Gen9" and newer graphics. It's officially
supported by Intel and is their official Vulkan driver for Linux.
endef

define Package/libvulkan-intel-hasvk
$(call Package/mesa/Default)
  DEPENDS+=+accel-support +libdisplay-info +libdrm-intel +libexpat +libstdcpp +libudev +libwayland +libzstd +zlib \
	   @(i386||i686||x86_64) @MESA_USE_LLVM @!PACKAGE_libmesa-virtualization @LLVM_ENABLE_SPIRV_TRANSLATOR
  TITLE+= Intel Gen7/Gen8 Vulkan driver
  VARIANT:=vulkan
endef

define Package/libvulkan-intel-hasvk/description
The ANV vulkan driver supports Intel's Gen 7/8 hardware. It's officially
supported by Intel and is their official Vulkan driver for Linux.
endef

define Package/libvulkan-lvp
$(call Package/mesa/Default)
  DEPENDS+=+libatomic +libdisplay-info +libdrm +libstdcpp +libudev +libwayland +libzstd +zlib @MESA_USE_LLVM @LLVM_TARGET_X86 @!MESA_VIRT_LLVMPIPE +MESA_SHARED_LLVM:libllvm
  TITLE+= LLVM JIT CPU rendering Vulkan driver
  VARIANT:=llvmpipe
endef

define Package/libvulkan-lvp/description
The Vulkan LLVMpipe driver is a software rasterizer that uses LLVM to do
runtime code generation.
endef

define Package/libvulkan-nouveau
$(call Package/mesa/Default)
  TITLE+= nouveau Vulkan driver for nVidia GPUs
  DEPENDS+=+accel-support @MESA_USE_LLVM @BROKEN
  VARIANT:=vulkan
# NVK requires the native Rust tools and a verified offline Meson crate bundle.
endef

define Package/libvulkan-nouveau/description
NVK is a Vulkan driver for NVIDIA GPUs.

NVK currently supports Turing (RTX 20XX and GTX 16XX) and later GPUs.
Eventually, we plan to support as far back as Kepler (GeForce 600 and
700 series) GPUs but anything pre-Turing is currently disabled by
default.
endef

define Package/libvulkan-panfrost
$(call Package/mesa/Default)
  DEPENDS+=+accel-support +libdisplay-info +libdrm +libexpat +libstdcpp +libudev +libwayland +libzstd +zlib \
	   @(arm||aarch64) @MESA_USE_LLVM
  TITLE+= ARM Mali Midgard/Bifrost/Valhall Vulkan driver
  VARIANT:=vulkan
endef

define Package/libvulkan-panfrost/description
The PanVk driver is an Open Source Vulkan driver for ARM Mali Midgard
and Bifrost GPUs.
endef

define Package/libvulkan-radeon
$(call Package/mesa/Default) @!MESA_VIRT_AMD @LLVM_TARGET_AMDGPU +MESA_SHARED_LLVM:libllvm
  TITLE+= AMD Radeon Vulkan driver
  DEPENDS+=+accel-support +libdisplay-info +libdrm-amdgpu +libelf +libexpat +libstdcpp +libudev +libwayland \
	   +libzstd +zlib @MESA_USE_LLVM @!MESA_VIRT_AMD @LLVM_TARGET_AMDGPU +MESA_SHARED_LLVM:libllvm
  VARIANT:=vulkan
endef

define Package/libvulkan-radeon/description
RADV is a Vulkan driver for AMD GCN/RDNA GPUs.
endef

define Package/libvulkan-virtio
$(call Package/mesa/Default) @!PACKAGE_libmesa-virtualization
  TITLE+= virtio-gpu Vulkan driver (venus)
  DEPENDS+=+accel-support +libdisplay-info +libdrm +libstdcpp +libudev +libwayland +libzstd +zlib @!PACKAGE_libmesa-virtualization
  VARIANT:=vulkan
endef

define Package/libvulkan-virtio/description
Venus is a Vulkan driver for virtio-gpu, used inside virtual machines
to forward Vulkan API calls to a Vulkan-capable GPU on the host via
the virtio-gpu transport.
endef

define Package/libteflon-rocket
$(call Package/mesa/Default)
  TITLE+= TFLite delegate for Rockchip RKNPU (rocket)
  DEPENDS+=+libdrm +libexpat @aarch64
  VARIANT:=teflon-rocket
  CONFLICTS:=libteflon-etnaviv
endef

define Package/libteflon-rocket/description
Mesa's "teflon" TensorFlow Lite delegate, built with the Rockchip
RKNPU (rocket) backend. Provides hardware-accelerated TFLite
inference on Rockchip RK3566 / RK3568 / RK3588(s) NPUs.
endef

define Package/libteflon-etnaviv
$(call Package/mesa/Default)
  TITLE+= TFLite delegate for VeriSilicon NPU (etnaviv)
  DEPENDS+=+libdrm-etnaviv +libexpat +libzstd +zlib @aarch64
  VARIANT:=teflon-etnaviv
endef

define Package/libteflon-etnaviv/description
Mesa's "teflon" TensorFlow Lite delegate, built with the etnaviv
backend for VeriSilicon VIP9000-class NPUs (e.g. NXP i.MX 8M Plus,
i.MX 95).
endef

MESA_VULKAN_DRIVERS/vulkan = \
	$(if $(CONFIG_PACKAGE_libvulkan-broadcom),broadcom) \
	$(if $(CONFIG_PACKAGE_libvulkan-imagination),imagination) \
	$(if $(CONFIG_PACKAGE_libvulkan-intel),intel) \
	$(if $(CONFIG_PACKAGE_libvulkan-intel-hasvk),intel_hasvk) \
	$(if $(CONFIG_PACKAGE_libvulkan-nouveau),nouveau) \
	$(if $(CONFIG_PACKAGE_libvulkan-panfrost),panfrost) \
	$(if $(CONFIG_PACKAGE_libvulkan-radeon),amd) \
	$(if $(CONFIG_PACKAGE_libvulkan-virtio),virtio)
MESA_VULKAN_DRIVERS/virtualization = intel intel_hasvk virtio \
	$(if $(CONFIG_MESA_VIRT_LLVMPIPE),swrast) $(if $(CONFIG_MESA_VIRT_AMD),amd)
MESA_VULKAN_DRIVERS/llvmpipe = $(if $(CONFIG_PACKAGE_libvulkan-lvp),swrast)
MESA_VULKAN_DRIVERS = $(strip $(MESA_VULKAN_DRIVERS/$(BUILD_VARIANT)))

MESA_GALLIUM_DRIVERS/amd:=r300 r600 radeonsi
MESA_GALLIUM_DRIVERS/intel:=crocus i915 iris
MESA_GALLIUM_DRIVERS/virtualization = crocus i915 iris virgl softpipe \
	$(if $(CONFIG_MESA_VIRT_LLVMPIPE),llvmpipe) $(if $(CONFIG_MESA_VIRT_AMD),radeonsi)
MESA_GALLIUM_DRIVERS/tegra:=tegra nouveau
MESA_GALLIUM_DRIVERS/etnaviv:=etnaviv
MESA_GALLIUM_DRIVERS/broadcom:=vc4 v3d
MESA_GALLIUM_DRIVERS/nouveau:=nouveau
MESA_GALLIUM_DRIVERS/lima:=lima
MESA_GALLIUM_DRIVERS/panfrost:=panfrost
MESA_GALLIUM_DRIVERS/virgl:=virgl
MESA_GALLIUM_DRIVERS/llvmpipe:=llvmpipe
MESA_GALLIUM_DRIVERS/softpipe:=softpipe
MESA_GALLIUM_DRIVERS/teflon-rocket:=rocket
MESA_GALLIUM_DRIVERS/teflon-etnaviv:=etnaviv
MESA_GALLIUM_DRIVERS/vulkan:=zink
MESA_GALLIUM_DRIVERS = $(strip $(MESA_GALLIUM_DRIVERS/$(BUILD_VARIANT)))

MESA_DESKTOP = $(filter virtualization,$(BUILD_VARIANT))
MESA_LLVM = $(if $(CONFIG_MESA_USE_LLVM),$(filter amd intel virtualization llvmpipe panfrost,$(BUILD_VARIANT))$(if $(filter vulkan,$(BUILD_VARIANT)),$(CONFIG_MESA_VULKAN_LLVM)))
MESA_CLC = $(filter intel virtualization panfrost,$(BUILD_VARIANT))$(if $(filter vulkan,$(BUILD_VARIANT)),$(CONFIG_MESA_VULKAN_CLC))
MESA_VA = $(and $(CONFIG_MESA_GALLIUM_VA),$(filter amd nouveau virgl virtualization,$(BUILD_VARIANT)))

MESON_ARGS += \
	-Dplatforms=$(if $(MESA_DESKTOP),wayland$(comma)x11,wayland) \
	-Dglx=$(if $(MESA_DESKTOP),dri,disabled) \
	-Degl=enabled -Dgbm=enabled -Dgles1=enabled -Dgles2=enabled -Dopengl=true \
	-Dglvnd=$(if $(MESA_DESKTOP),enabled,disabled) \
	-Dgallium-drivers=$(subst $(space),$(comma),$(MESA_GALLIUM_DRIVERS)) \
	-Dvulkan-drivers=$(subst $(space),$(comma),$(MESA_VULKAN_DRIVERS)) \
	-Dllvm=$(if $(MESA_LLVM),enabled,disabled) \
	-Dshared-llvm=$(if $(and $(MESA_LLVM),$(CONFIG_MESA_SHARED_LLVM)),enabled,disabled) \
	-Ddraw-use-llvm=$(if $(MESA_LLVM),true,false) \
	-Dmesa-clc=$(if $(MESA_CLC),enabled,auto) \
	-Dprecomp-compiler=$(if $(MESA_CLC),enabled,auto) \
	-Dintel-rt=$(if $(and $(CONFIG_MESA_INTEL_RT),$(filter intel,$(MESA_VULKAN_DRIVERS))),enabled,disabled) \
	-Dgallium-va=$(if $(MESA_VA),enabled,disabled) \
	-Dvideo-codecs=$(if $(CONFIG_BUILD_PATENTED),all,all_free) \
	-Dteflon=$(if $(filter teflon-%,$(BUILD_VARIANT)),true,false) \
	-Dandroid-stub=false -Dlibunwind=disabled -Dvalgrind=disabled -Dtools= \
	-Dlegacy-wayland=bind-wayland-display

define Package/libmesa/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/share/drirc.d
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgbm.so.* $(1)/usr/lib/
	for lib in $(PKG_INSTALL_DIR)/usr/lib/lib*GL*.so.* $(PKG_INSTALL_DIR)/usr/lib/libglapi.so.* \
	           $(PKG_INSTALL_DIR)/usr/lib/libgallium*.so*; do \
		[ ! -e "$$$$lib" ] || $(CP) "$$$$lib" $(1)/usr/lib/ || exit 1; \
	done
	for dir in dri gbm; do \
		[ ! -d "$(PKG_INSTALL_DIR)/usr/lib/$$$$dir" ] || \
			$(CP) "$(PKG_INSTALL_DIR)/usr/lib/$$$$dir" $(1)/usr/lib/ || exit 1; \
	done
	$(CP) $(PKG_INSTALL_DIR)/usr/share/drirc.d/* $(1)/usr/share/drirc.d/
endef

define Package/libvulkan-radeon/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_radeon.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/radeon_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-broadcom/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_broadcom.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/broadcom_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-imagination/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_powervr_mesa.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/powervr_mesa_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-intel/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_intel.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/intel_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-intel-hasvk/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_intel_hasvk.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/intel_hasvk_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-lvp/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_lvp.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/lvp_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-nouveau/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_nouveau.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/nouveau_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-panfrost/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_panfrost.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/panfrost_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libvulkan-virtio/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_virtio.so $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/virtio_icd.*.json $(1)/usr/share/vulkan/icd.d
endef

define Package/libteflon/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libteflon.so $(1)/usr/lib
endef

Package/libteflon-rocket/install = $(Package/libteflon/install)
Package/libteflon-etnaviv/install = $(Package/libteflon/install)

define Package/libmesa-virtualization/install
	$(call Package/libmesa/install,$(1))
	$(INSTALL_DIR) $(1)/usr/share/glvnd/egl_vendor.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/glvnd/egl_vendor.d/*.json $(1)/usr/share/glvnd/egl_vendor.d/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libvulkan_*.so $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/share/vulkan/icd.d
	$(CP) $(PKG_INSTALL_DIR)/usr/share/vulkan/icd.d/*_icd.*.json $(1)/usr/share/vulkan/icd.d/
endef
Package/libmesa-intel/install = $(Package/libmesa/install)
Package/libmesa-amd/install = $(Package/libmesa/install)
Package/libmesa-tegra/install = $(Package/libmesa/install)
Package/libmesa-etnaviv/install = $(Package/libmesa/install)
Package/libmesa-broadcom/install = $(Package/libmesa/install)
Package/libmesa-lima/install = $(Package/libmesa/install)
Package/libmesa-panfrost/install = $(Package/libmesa/install)
Package/libmesa-nouveau/install = $(Package/libmesa/install)
Package/libmesa-virgl/install = $(Package/libmesa/install)
Package/libmesa-zink/install = $(Package/libmesa/install)
Package/libmesa-softpipe/install = $(Package/libmesa/install)
Package/libmesa-llvmpipe/install = $(Package/libmesa/install)

$(eval $(call BuildPackage,mesa3d))
$(eval $(call BuildPackage,libmesa-amd))
$(eval $(call BuildPackage,libmesa-intel))
$(eval $(call BuildPackage,libmesa-virtualization))
$(eval $(call BuildPackage,libmesa-tegra))
$(eval $(call BuildPackage,libmesa-etnaviv))
$(eval $(call BuildPackage,libmesa-broadcom))
$(eval $(call BuildPackage,libmesa-nouveau))
$(eval $(call BuildPackage,libmesa-lima))
$(eval $(call BuildPackage,libmesa-panfrost))
$(eval $(call BuildPackage,libmesa-virgl))
$(eval $(call BuildPackage,libmesa-zink))
$(eval $(call BuildPackage,libmesa-llvmpipe))
$(eval $(call BuildPackage,libmesa-softpipe))
$(eval $(call BuildPackage,libvulkan-broadcom))
$(eval $(call BuildPackage,libvulkan-imagination))
$(eval $(call BuildPackage,libvulkan-intel))
$(eval $(call BuildPackage,libvulkan-intel-hasvk))
$(eval $(call BuildPackage,libvulkan-lvp))
$(eval $(call BuildPackage,libvulkan-nouveau))
$(eval $(call BuildPackage,libvulkan-panfrost))
$(eval $(call BuildPackage,libvulkan-radeon))
$(eval $(call BuildPackage,libvulkan-virtio))
$(eval $(call BuildPackage,libteflon-rocket))
$(eval $(call BuildPackage,libteflon-etnaviv))

# Package metadata is scanned before Kconfig selects a runtime provider.
# Resolve the development APK's variant in the recipe build.
MESA_GL_PROVIDERS:=libmesa-amd:amd libmesa-intel:intel libmesa-virtualization:virtualization \
	libmesa-tegra:tegra libmesa-etnaviv:etnaviv libmesa-nouveau:nouveau \
	libmesa-broadcom:broadcom libmesa-lima:lima libmesa-panfrost:panfrost \
	libmesa-virgl:virgl libmesa-zink:vulkan libmesa-softpipe:softpipe \
	libmesa-llvmpipe:llvmpipe
mesa_provider_name = $(word 1,$(subst :, ,$(1)))
MESA_DEV_PROVIDER = $(firstword $(foreach state,y m,$(foreach p,$(MESA_GL_PROVIDERS),\
	$(if $(filter $(state),$(CONFIG_PACKAGE_$(call mesa_provider_name,$(p)))),$(p)))))
MESA_DEV_RUNTIME = $(or $(call mesa_provider_name,$(MESA_DEV_PROVIDER)),libmesa-softpipe)
MESA_DEV_VARIANT = $(or $(word 2,$(subst :, ,$(MESA_DEV_PROVIDER))),softpipe)
MESA_DEV_RUNTIME_DEPENDS = +$(MESA_DEV_RUNTIME) $(if $(filter virtualization,$(MESA_DEV_VARIANT)),+libglvnd-dev)

define Package/libmesa-dev
  $(call Package/mesa/Default)
  TITLE+= development files
  DEPENDS+=+libdrm-dev +libwayland-dev +libexpat-dev +zlib-dev +libzstd-dev \
	$(if $(DUMP),+libmesa +PACKAGE_libmesa-virtualization:libglvnd-dev,$(MESA_DEV_RUNTIME_DEPENDS))
  VARIANT:=$(if $(DUMP),,$(MESA_DEV_VARIANT))
endef

define Package/libmesa-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/include/gbm*.h $(1)/usr/include/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libgbm.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/{gbm,dri}.pc $(1)/usr/lib/pkgconfig/
	if [ "$(BUILD_VARIANT)" != virtualization ]; then \
		$(CP) $(PKG_INSTALL_DIR)/usr/include/{GL,EGL,GLES,GLES2,GLES3,KHR} $(1)/usr/include/ && \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib*GL*.so $(1)/usr/lib/ && \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig/ ; \
	else \
		$(INSTALL_DIR) $(1)/usr/include/{EGL,GL/internal} && \
		$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/EGL/{eglext_angle,eglmesaext}.h $(1)/usr/include/EGL/ && \
		$(INSTALL_DATA) $(PKG_INSTALL_DIR)/usr/include/GL/internal/dri_interface.h $(1)/usr/include/GL/internal/ ; \
	fi
endef

$(eval $(call BuildPackage,libmesa-dev))
