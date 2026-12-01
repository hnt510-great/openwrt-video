#
# Copyright (C) 2026 OpenWrt
# Author: Mirko Vogt <mirko-openwrt@nanl.de>
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

# some parts of the journey documented here:
# https://bugreports.qt.io/browse/QTBUG-136244
# https://bugreports.qt.io/browse/QTBUG-136582
# https://bugreports.qt.io/browse/QTBUG-136446

include $(TOPDIR)/rules.mk

PKG_NAME:=qt6base
PKG_RELEASE:=2
PKG_HASH:=46de0710b594945a5d446ae44354daa386141c6903c53781b2ca547bc62f8f8f

PKG_MAINTAINER:=Mirko Vogt <mirko-openwrt@nanl.de>
PKG_LICENSE:=LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
# Qt's own licenses, followed by those of the bundled third-party code
# compiled into the target packages with the options below
PKG_LICENSE_FILES:= \
  LICENSES/LicenseRef-Qt-Commercial.txt \
  LICENSES/LGPL-3.0-only.txt \
  LICENSES/GPL-2.0-only.txt \
  LICENSES/GPL-3.0-only.txt \
  LICENSES/Apache-2.0.txt \
  LICENSES/BSD-2-Clause.txt \
  LICENSES/BSD-3-Clause.txt \
  LICENSES/BSD-4-Clause.txt \
  LICENSES/CC0-1.0.txt \
  LICENSES/FTL.txt \
  LICENSES/HPND.txt \
  LICENSES/Imlib2.txt \
  LICENSES/LicenseRef-ICC-License.txt \
  LICENSES/LicenseRef-SHA1-Public-Domain.txt \
  LICENSES/Linux-syscall-note.txt \
  LICENSES/MIT.txt \
  LICENSES/MPL-2.0.txt \
  LICENSES/Unicode-3.0.txt \
  LICENSES/X11.txt

QT_MODULE:=qtbase

include ../common.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk
include ../cmake.mk

PKG_CONFIG_DEPENDS:= \
  CONFIG_BUILD_qt6base-core_ICU \
  CONFIG_BUILD_qt6base-core_INOTIFY \
  CONFIG_BUILD_qt6base_SQL \
  CONFIG_BUILD_qt6base-gui_DRM \
  CONFIG_BUILD_qt6base-gui_OPENGL_NONE \
  CONFIG_BUILD_qt6base-gui_OPENGL_OPENGLES2 \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_XCB \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_EGLFS \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_LINUXFB \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_VNC \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_OFFSCREEN \
  CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_MINIMAL \
  CONFIG_BUILD_qt6base-gui_UDEV \
  CONFIG_BUILD_qt6base-network_SSL \
  CONFIG_PACKAGE_qt6base-gui \
  CONFIG_PACKAGE_qt6base-widgets \
  CONFIG_PACKAGE_qt6base-dbus \
  CONFIG_PACKAGE_qt6base-printsupport \
  CONFIG_PACKAGE_qt6base-plugin-platforms-xcb \
  CONFIG_PACKAGE_qt6waylandclient \
  CONFIG_PACKAGE_qt6base-plugin-platforms-linuxfb \
  CONFIG_PACKAGE_qt6base-plugin-platforms-vnc \
  CONFIG_PACKAGE_qt6base-plugin-imageformats-gif

HOST_BUILD_DEPENDS:=pcre2/host libdouble-conversion/host wayland/host glib2/host
# Forced features fail configure if their library is not staged:
# FEATURE_libudev is forced on whenever UDEV is enabled, FEATURE_kms whenever
# DRM is enabled. Neither is guaranteed through the DEPENDS of the selected
# subpackages.
PKG_BUILD_DEPENDS:=qt6base/host wayland/host BUILD_qt6base-gui_UDEV&&PACKAGE_libudev-systemd:systemd BUILD_qt6base-gui_UDEV&&PACKAGE_libudev-zero:libudev-zero BUILD_qt6base-gui_DRM:libdrm \
	BUILD_qt6base-gui_OPENGL_OPENGLES2:mesa \
	PACKAGE_qt6base-plugin-platforms-xcb:fontconfig \
	PACKAGE_qt6base-plugin-platforms-xcb:harfbuzz \
	PACKAGE_qt6base-plugin-platforms-xcb:libX11 \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-util \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-image \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-keysyms \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-render-util \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-wm \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-cursor \
	PACKAGE_qt6base-plugin-platforms-xcb:libxkbcommon \
	PACKAGE_qt6waylandclient:wayland \
	PACKAGE_qt6waylandclient:wayland-protocols \
	PACKAGE_qt6waylandclient:libxkbcommon

# KMS-based EGLFS integrations require both OpenGL ES and DRM
QT6BASE_EGLFS_KMS:=$(and $(CONFIG_BUILD_qt6base-gui_OPENGL_OPENGLES2),$(CONFIG_BUILD_qt6base-gui_DRM))

# The xcb platform plugin is the desktop entry point used by KF6 applications.
# It requires fontconfig/harfbuzz for text and the xcb-util libraries Qt's
# plugin links against.
QT6BASE_XCB:=$(CONFIG_PACKAGE_qt6base-plugin-platforms-xcb)
QT6BASE_XKBCOMMON:=$(or $(QT6BASE_XCB),$(CONFIG_PACKAGE_qt6waylandclient))

QT6BASE_QPA_DEFAULT_PLATFORM:=$(strip \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_XCB),xcb) \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_EGLFS),eglfs) \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_LINUXFB),linuxfb) \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_VNC),vnc) \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_OFFSCREEN),offscreen) \
  $(if $(CONFIG_BUILD_qt6base-gui_QPA_DEFAULT_MINIMAL),minimal))

define Package/qt6base/Default
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  TITLE:=Qt6base
  DEPENDS:=
  URL:=https://www.qt.io
endef

define Package/qt6base-concurrent
  $(call Package/qt6base/Default)
  TITLE+=concurrent
  DEPENDS+=+qt6base-core
endef

define Package/qt6base-core
  $(call Package/qt6base/Default)
  TITLE+=core
  DEPENDS+=+zlib +libzstd +liburing +glib2 +libstdcpp $(ATOMIC64_DEPENDS) +libpcre2-16 +libdouble-conversion +BUILD_qt6base-core_ICU:icu

endef

define Package/qt6base-core/config
        source "$(SOURCE)/Config_qt6base-core.in"
endef

define Package/qt6base-gui
  $(call Package/qt6base/Default)
  TITLE+=gui
  DEPENDS+=+qt6base-core +libpng +libfreetype \
	$(if $(CONFIG_PACKAGE_qt6base-plugin-platforms-xcb),+fontconfig +harfbuzz +qt6base-dbus) \
	$(if $(QT6BASE_XKBCOMMON),+libxkbcommon) \
	$(if $(CONFIG_PACKAGE_qt6waylandclient),+libwayland) \
	+BUILD_qt6base-gui_OPENGL_OPENGLES2:libmesa

endef

define Package/qt6base-gui/config
        source "$(SOURCE)/Config_qt6base-gui.in"
endef

define Package/qt6base-network
  $(call Package/qt6base/Default)
  TITLE+=network
  DEPENDS+=+qt6base-core +BUILD_qt6base-network_SSL:libopenssl
endef

define Package/qt6base-network/config
        source "$(SOURCE)/Config_qt6base-network.in"
endef

define Package/qt6base-test
  $(call Package/qt6base/Default)
  TITLE+=test
  DEPENDS+=+qt6base-core
endef

define Package/qt6base-widgets
  $(call Package/qt6base/Default)
  TITLE+=widgets
  DEPENDS+=+qt6base-gui
endef

define Package/qt6base-dbus
  $(call Package/qt6base/Default)
  TITLE+=dbus
  DEPENDS+=+qt6base-core +libdbus
endef

define Package/qt6base-printsupport
  $(call Package/qt6base/Default)
  TITLE+=printsupport
  DEPENDS+=+qt6base-core +qt6base-gui +qt6base-widgets
endef

define Package/qt6base-openglwidgets
  $(call Package/qt6base/Default)
  TITLE+=opengl widgets
  DEPENDS+=+qt6base-opengl +qt6base-widgets @BUILD_qt6base-gui_OPENGL_OPENGLES2
endef

define Package/qt6base-xml
  $(call Package/qt6base/Default)
  TITLE+=xml
  DEPENDS+=+qt6base-core
endef

define Package/qt6base-opengl
  $(call Package/qt6base/Default)
  TITLE+=opengl
  DEPENDS+=+qt6base-gui +libmesa @BUILD_qt6base-gui_OPENGL_OPENGLES2
endef

define Package/qt6base-sql
  $(call Package/qt6base/Default)
  TITLE+=sql
  DEPENDS+=+qt6base-core @BUILD_qt6base_SQL
endef

define Package/qt6base-plugin-sqldrivers-sqlite
  $(call Package/qt6base/Default)
  TITLE+=SQLite SQL driver
  DEPENDS+=+qt6base-sql @BUILD_qt6base_SQL
endef

#### plugins

####### input methods

define Package/qt6base-plugin-inputcontexts-ibus
  $(call Package/qt6base/Default)
  TITLE+=IBus input context (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +qt6base-dbus
endef

####### generic / input

define Package/qt6base-plugin-input-evdevkeyboard
  $(call Package/qt6base/Default)
  TITLE+=evdev keyboard (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +BUILD_qt6base-gui_UDEV:libudev
endef

define Package/qt6base-plugin-input-evdevmouse
  $(call Package/qt6base/Default)
  TITLE+=evdev mouse (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +BUILD_qt6base-gui_UDEV:libudev
endef

define Package/qt6base-plugin-input-evdevtablet
  $(call Package/qt6base/Default)
  TITLE+=evdev tablet (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +BUILD_qt6base-gui_UDEV:libudev
endef

define Package/qt6base-plugin-input-evdevtouch
  $(call Package/qt6base/Default)
  TITLE+=evdev touch (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +BUILD_qt6base-gui_UDEV:libudev
endef

####### imageformats

define Package/qt6base-plugin-imageformats-gif
  $(call Package/qt6base/Default)
  TITLE+=imageformat gif (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui
endef

define Package/qt6base-plugin-imageformats-jpeg
  $(call Package/qt6base/Default)
  TITLE+=imageformat jpeg (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +libjpeg
endef

####### platforms

define Package/qt6base-plugin-platforms-minimal
  $(call Package/qt6base/Default)
  TITLE+=platform minimal (plugin)
  DEPENDS+=+qt6base-gui
endef

define Package/qt6base-plugin-platforms-offscreen
  $(call Package/qt6base/Default)
  TITLE+=platform offscreen (plugin)
  DEPENDS+=+qt6base-gui
endef

define Package/qt6base-plugin-platforms-xcb
  $(call Package/qt6base/Default)
  TITLE+=platform xcb (plugin)
  DEPENDS+=+qt6base-gui +fontconfig +harfbuzz +libX11 +libxcb +libxcb-util \
	+libxcb-image +libxcb-keysyms +libxcb-render-util +libxcb-wm \
	+libxcb-cursor +libxkbcommon +libxkbcommon-x11
endef

define Package/qt6base-plugin-platforms-linuxfb
  $(call Package/qt6base/Default)
  TITLE+=platform linuxfb (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +BUILD_qt6base-gui_UDEV:libudev +BUILD_qt6base-gui_DRM:libdrm
endef

define Package/qt6base-plugin-platforms-vnc
  $(call Package/qt6base/Default)
  TITLE+=platform vnc (plugin)
  DEPENDS+=+qt6base-core +qt6base-gui +qt6base-network +libfreetype +BUILD_qt6base-gui_UDEV:libudev
endef

define Package/qt6base-plugin-platforms-eglfs
  $(call Package/qt6base/Default)
  TITLE+=platform eglfs (plugin)
  DEPENDS+=+qt6base-gui +qt6base-opengl +BUILD_qt6base-gui_UDEV:libudev +BUILD_qt6base-gui_DRM:libdrm
endef

define Package/qt6waylandclient
  $(call Package/qt6base/Default)
  TITLE:=Qt6 Wayland client platform plugins
  DEPENDS:=@TARGET_x86_64 @USE_GLIBC +qt6base-gui +libwayland \
	+BUILD_qt6base-gui_OPENGL_OPENGLES2:qt6base-opengl \
	+libxkbcommon +libstdcpp
endef

define Package/qt6waylandclient-dev
  $(call Package/qt6base/Default)
  TITLE:=Qt6 Wayland client development files
  DEPENDS:=@TARGET_x86_64 @USE_GLIBC +qt6base-dev +qt6waylandclient \
	+wayland-scanner +wayland-protocols
endef

define Build/Prepare
	$(call Build/Prepare/Default)
	# qt6base takes custom mkspecs only from its source dir, see:
	# https://bugreports.qt.io/browse/QTBUG-136244
	# Installed from there, linux-openwrt-g++ ends up in the target staging dir.
	$(CP) \
	  ./files/mkspecs/* \
	  $(PKG_BUILD_DIR)/mkspecs/
endef

define Host/Prepare
	$(call Host/Prepare/Default)
	# Installed from the source dir, linux-openwrt-host-g++ ends up in the host
	# staging dir for host qmake builds, see ../qmake.mk
	$(CP) \
	  ./files/mkspecs/* \
	  $(HOST_BUILD_DIR)/mkspecs/
endef

# mkspecs are not actually used/read when compiling via cmake,
# but at least the respective mkspec-dir still needs to be present.
# ../cmake.mk sets linux-openwrt-g++ as mkspec, which eventually
# needs to be present in the *target*-staging-dir for other modules
# to find and include it.
# qt6base itself, though, expects all custom mkspecs to be present in
# its own source dir.
CMAKE_OPTIONS += \
	-DINSTALL_PREFIX=$(QT_INSTALL_PREFIX) \
	-DINSTALL_ARCHDATADIR=$(QT_INSTALL_ARCHDATA) \
	-DINSTALL_BINDIR=$(QT_INSTALL_BINS) \
	-DINSTALL_DATADIR=$(QT_INSTALL_DATA) \
	-DINSTALL_DOCDIR=$(QT_INSTALL_DOCS) \
	-DINSTALL_EXAMPLESDIR=$(QT_INSTALL_EXAMPLES) \
	-DINSTALL_INCLUDEDIR=$(QT_INSTALL_HEADERS) \
	-DINSTALL_LIBDIR=$(QT_INSTALL_LIBS) \
	-DINSTALL_LIBEXECDIR=$(QT_INSTALL_LIBEXECS) \
	-DINSTALL_PLUGINSDIR=$(QT_INSTALL_PLUGINS) \
	-DINSTALL_QMLDIR=$(QT_INSTALL_QML) \
	-DINSTALL_SYSCONFDIR=$(QT_INSTALL_SYSCONF) \
	-DINSTALL_TESTSDIR=$(QT_INSTALL_TESTS) \
	-DINSTALL_TRANSLATIONSDIR=$(QT_INSTALL_TRANSLATIONS) \
	-DINSTALL_MKSPECSDIR=$(QT_INSTALL_MKSPECS) \
	-DBUILD_WITH_PCH=OFF \
	-DQT_USE_CCACHE=OFF \
	-DQT_USE_VCPKG=OFF \
	-DQT_BUILD_EXAMPLES=FALSE \
	-DQT_BUILD_TESTS=FALSE \
	-DFEATURE_optimize_size=ON \
	-DFEATURE_reduce_exports=OFF \
	-DFEATURE_reduce_relocations=OFF \
	-DFEATURE_relocatable=OFF \
	-DFEATURE_rpath=OFF \
	-DQT_GENERATE_SBOM=OFF \
	-DFEATURE_intelcet=OFF \
	-DFEATURE_stack_protector=OFF \
	-DFEATURE_stack_clash_protection=OFF \
	-DFEATURE_glibc_fortify_source=OFF \
	-DFEATURE_libstdcpp_assertions=OFF \
	-DFEATURE_valgrind=OFF \
	-DINPUT_linker=bfd \
	-DFEATURE_pkg_config=ON \
	-DFEATURE_gui=$(if $(CONFIG_PACKAGE_qt6base-gui),ON,OFF) \
	-DFEATURE_widgets=$(if $(CONFIG_PACKAGE_qt6base-widgets),ON,OFF) \
	-DFEATURE_printsupport=$(if $(CONFIG_PACKAGE_qt6base-printsupport),ON,OFF) \
	-DFEATURE_dbus=$(if $(CONFIG_PACKAGE_qt6base-dbus),ON,OFF) \
	-DINPUT_dbus=$(if $(CONFIG_PACKAGE_qt6base-dbus),runtime,no) \
	-DFEATURE_accessibility=ON \
	-DFEATURE_accessibility_atspi_bridge=OFF \
	-DINPUT_doubleconversion=system \
	-DFEATURE_glib=ON \
	-DFEATURE_inotify=$(if $(CONFIG_BUILD_qt6base-core_INOTIFY),ON,OFF) \
	-DFEATURE_icu=$(if $(CONFIG_BUILD_qt6base-core_ICU),ON,OFF) \
	-DINPUT_pcre=system \
	-DFEATURE_system_zlib=ON \
	-DFEATURE_zstd=ON \
	-DFEATURE_system_libb2=OFF \
	-DFEATURE_backtrace=OFF \
	-DFEATURE_journald=OFF \
	-DFEATURE_syslog=OFF \
	-DFEATURE_slog2=OFF \
	-DFEATURE_ssl=$(if $(CONFIG_BUILD_qt6base-network_SSL),ON,OFF) \
	-DINPUT_openssl=$(if $(CONFIG_BUILD_qt6base-network_SSL),linked,no) \
	-DFEATURE_sctp=OFF \
	-DFEATURE_libproxy=OFF \
	-DFEATURE_gssapi=OFF \
	-DFEATURE_libresolv=OFF \
	-DFEATURE_brotli=OFF \
	-DFEATURE_system_proxies=ON \
	-DFEATURE_cups=OFF \
	-DFEATURE_emojisegmenter=OFF \
	-DFEATURE_fontconfig=$(if $(QT6BASE_XCB),ON,OFF) \
	-DINPUT_freetype=system \
	-DFEATURE_harfbuzz=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_system_harfbuzz=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_system_textmarkdownreader=OFF \
	-DFEATURE_gtk3=OFF \
	-DINPUT_opengl=$(if $(CONFIG_BUILD_qt6base-gui_OPENGL_OPENGLES2),es2,no) \
	-DFEATURE_opengl_desktop=OFF \
	-DFEATURE_egl=$(if $(CONFIG_BUILD_qt6base-gui_OPENGL_OPENGLES2),ON,OFF) \
	-DFEATURE_vulkan=OFF \
	-DQT_QPA_PLATFORMS=$(QT6BASE_QPA_DEFAULT_PLATFORM) \
	-DQT_QPA_DEFAULT_PLATFORM=$(QT6BASE_QPA_DEFAULT_PLATFORM) \
	-DFEATURE_directfb=OFF \
	-DFEATURE_eglfs=$(if $(CONFIG_BUILD_qt6base-gui_OPENGL_OPENGLES2),ON,OFF) \
	-DFEATURE_eglfs_gbm=$(if $(QT6BASE_EGLFS_KMS),ON,OFF) \
	-DFEATURE_eglfs_egldevice=$(if $(QT6BASE_EGLFS_KMS),ON,OFF) \
	-DFEATURE_eglfs_vsp2=OFF \
	-DFEATURE_gbm=$(if $(QT6BASE_EGLFS_KMS),ON,OFF) \
	-DFEATURE_kms=$(if $(CONFIG_BUILD_qt6base-gui_DRM),ON,OFF) \
	-DFEATURE_drm_atomic=$(if $(CONFIG_BUILD_qt6base-gui_DRM),ON,OFF) \
	-DFEATURE_linuxfb=$(if $(CONFIG_PACKAGE_qt6base-plugin-platforms-linuxfb),ON,OFF) \
	-DFEATURE_vnc=$(if $(CONFIG_PACKAGE_qt6base-plugin-platforms-vnc),ON,OFF) \
	-DFEATURE_wayland=$(if $(CONFIG_PACKAGE_qt6waylandclient),ON,OFF) \
	-DFEATURE_wayland_client=$(if $(CONFIG_PACKAGE_qt6waylandclient),ON,OFF) \
	-DFEATURE_xcb=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_xkbcommon=$(if $(QT6BASE_XKBCOMMON),ON,OFF) \
	-DFEATURE_xkbcommon_x11=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_xlib=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_xcb_xlib=$(if $(QT6BASE_XCB),ON,OFF) \
	-DFEATURE_libudev=$(if $(CONFIG_BUILD_qt6base-gui_UDEV),ON,OFF) \
	-DFEATURE_evdev=ON \
	-DFEATURE_tuiotouch=OFF \
	-DFEATURE_libinput=OFF \
	-DFEATURE_mtdev=OFF \
	-DFEATURE_tslib=OFF \
	-DFEATURE_gif=$(if $(CONFIG_PACKAGE_qt6base-plugin-imageformats-gif),ON,OFF) \
	-DFEATURE_ico=ON \
	-DINPUT_libpng=system \
	-DINPUT_libjpeg=system \
	-DFEATURE_sql=$(if $(CONFIG_BUILD_qt6base_SQL),ON,OFF) \
	-DFEATURE_sqlmodel=$(if $(CONFIG_BUILD_qt6base_SQL),ON,OFF) \
	-DFEATURE_sql_sqlite=$(if $(CONFIG_BUILD_qt6base_SQL),ON,OFF)


# BUILD_SHARED_LIBS=ON (set in ../cmake.mk) is needed for the host build:
# qtdeclarative builds qmltime and qmlscene only with shared libraries, and its
# cross build requires host versions of all tools its target build defines.
# FEATURE_gui=ON for the host build is required, as qtshadertools builds
# nothing without Qt GUI, and its qsb tool is needed to build qtdeclarative
# for the target.
# The host build only provides what is needed to build Qt and Qt based
# software for the target: everything else is disabled, except evdev, which
# is needed for Qt::InputSupportPrivate used by tools like kmap2qmap.
#
# Files/dirs within most install paths are properly versioned and can be
# distinguished among versions (e.g. qt5 and qt6). Some are not, though, and
# are set to version specific paths explicitly.
CMAKE_HOST_OPTIONS += \
	-DINSTALL_PREFIX=$(QT_HOSTPKG_PREFIX) \
	-DINSTALL_ARCHDATADIR=$(QT_HOSTPKG_ARCHDATA) \
	-DINSTALL_BINDIR=$(QT_HOSTPKG_BINS) \
	-DINSTALL_DATADIR=$(QT_HOSTPKG_DATA) \
	-DINSTALL_DOCDIR=$(QT_HOSTPKG_DOCS) \
	-DINSTALL_EXAMPLESDIR=$(QT_HOSTPKG_EXAMPLES) \
	-DINSTALL_INCLUDEDIR=$(QT_HOSTPKG_HEADERS) \
	-DINSTALL_LIBDIR=$(QT_HOSTPKG_LIBS) \
	-DINSTALL_LIBEXECDIR=$(QT_HOSTPKG_LIBEXECS) \
	-DINSTALL_PLUGINSDIR=$(QT_HOSTPKG_PLUGINS) \
	-DINSTALL_QMLDIR=$(QT_HOSTPKG_QML) \
	-DINSTALL_SYSCONFDIR=$(QT_HOSTPKG_SYSCONF) \
	-DINSTALL_TESTSDIR=$(QT_HOSTPKG_TESTS) \
	-DINSTALL_TRANSLATIONSDIR=$(QT_HOSTPKG_TRANSLATIONS) \
	-DINSTALL_MKSPECSDIR=$(QT_HOSTPKG_MKSPECS) \
	-DBUILD_WITH_PCH=ON \
	-DQT_USE_CCACHE=OFF \
	-DQT_USE_VCPKG=OFF \
	-DQT_BUILD_EXAMPLES=FALSE \
	-DQT_BUILD_TESTS=FALSE \
	-DFEATURE_optimize_size=ON \
	-DFEATURE_reduce_exports=OFF \
	-DFEATURE_reduce_relocations=OFF \
	-DQT_GENERATE_SBOM=OFF \
	-DFEATURE_intelcet=OFF \
	-DFEATURE_stack_protector=OFF \
	-DFEATURE_stack_clash_protection=OFF \
	-DFEATURE_glibc_fortify_source=OFF \
	-DFEATURE_libstdcpp_assertions=OFF \
	-DFEATURE_valgrind=OFF \
	-DFEATURE_androiddeployqt=OFF \
	-DFEATURE_vkgen=OFF \
	-DINPUT_linker=bfd \
	-DFEATURE_pkg_config=ON \
	-DFEATURE_gui=ON \
	-DFEATURE_widgets=ON \
	-DFEATURE_printsupport=OFF \
	-DFEATURE_dbus=ON \
	-DINPUT_dbus=runtime \
	-DFEATURE_accessibility=OFF \
	-DFEATURE_accessibility_atspi_bridge=OFF \
	-DINPUT_doubleconversion=system \
	-DFEATURE_glib=ON \
	-DFEATURE_inotify=OFF \
	-DFEATURE_icu=OFF \
	-DINPUT_pcre=system \
	-DFEATURE_system_zlib=ON \
	-DFEATURE_zstd=ON \
	-DFEATURE_system_libb2=OFF \
	-DFEATURE_backtrace=OFF \
	-DFEATURE_journald=OFF \
	-DFEATURE_syslog=OFF \
	-DFEATURE_slog2=OFF \
	-DFEATURE_ssl=OFF \
	-DINPUT_openssl=no \
	-DFEATURE_sctp=OFF \
	-DFEATURE_libproxy=OFF \
	-DFEATURE_gssapi=OFF \
	-DFEATURE_libresolv=OFF \
	-DFEATURE_brotli=OFF \
	-DFEATURE_system_proxies=ON \
	-DFEATURE_cups=OFF \
	-DFEATURE_emojisegmenter=OFF \
	-DFEATURE_fontconfig=OFF \
	-DFEATURE_freetype=OFF \
	-DFEATURE_harfbuzz=OFF \
	-DFEATURE_system_harfbuzz=OFF \
	-DFEATURE_system_textmarkdownreader=OFF \
	-DFEATURE_gtk3=OFF \
	-DINPUT_opengl=no \
	-DFEATURE_opengl_desktop=OFF \
	-DFEATURE_egl=OFF \
	-DFEATURE_vulkan=OFF \
	-DFEATURE_directfb=OFF \
	-DFEATURE_eglfs=OFF \
	-DFEATURE_eglfs_vsp2=OFF \
	-DFEATURE_gbm=OFF \
	-DFEATURE_kms=OFF \
	-DFEATURE_drm_atomic=OFF \
	-DFEATURE_linuxfb=OFF \
	-DFEATURE_vnc=OFF \
	-DFEATURE_wayland=OFF \
	-DFEATURE_xcb=OFF \
	-DFEATURE_libudev=OFF \
	-DFEATURE_evdev=ON \
	-DFEATURE_tuiotouch=OFF \
	-DFEATURE_libinput=OFF \
	-DFEATURE_mtdev=OFF \
	-DFEATURE_tslib=OFF \
	-DFEATURE_xkbcommon=OFF \
	-DFEATURE_xkbcommon_x11=OFF \
	-DFEATURE_xlib=OFF \
	-DFEATURE_xcb_xlib=OFF \
	-DFEATURE_gif=OFF \
	-DFEATURE_ico=OFF \
	-DINPUT_libpng=no \
	-DINPUT_libjpeg=no \
	-DFEATURE_sql=OFF \
	-DFEATURE_sqlmodel=OFF

define Build/InstallDev
	$(call Build/InstallDev/Qt,$(1))

	# target specific host tool `qmake`
	$(INSTALL_DIR) \
	  $(1)/host/etc/qt6 \
	  $(1)/host/$(subst $(QT_HOST_PREFIX),,$(QT_HOST_BINS)) \
	  $(1)/host/$(subst $(QT_HOST_PREFIX),,$(QT_HOST_LIBS)) \
	  $(1)/host/$(subst $(QT_HOST_PREFIX),,$(QT_HOST_LIBEXECS)) \
	  $(1)/host/$(subst $(QT_HOST_PREFIX),,$(QT_HOST_DATA)) \

	# while there were 2 qmakes in qt5, one for the host, one for the target,
	# it's the same binary but with different configs for qt6.
	# the config is generated at build time and contains relative paths to its own location
	# which assumptions are poor and don't allow for moving around.
	# so we generate the qmake6 wrapper for the target and modify the config ourselves.
	# (Sub)paths are computed based on Prefix and HostPrefix and derived from config/cmake
	# INSTALL_*DIR-args.
	# HostData is where qmake reads the mkspecs, qconfig.pri and the module
	# .pri files from. For target builds it has to be the target's ArchData,
	# otherwise qmake uses the configuration and modules of the host build.
	# HostSpec makes host parts (host_build) of target builds use OpenWrt's
	# host compiler and flags.
	sed \
	  -e 's#\(^Prefix=\).*#\1$(STAGING_DIR)/$(QT_INSTALL_PREFIX)#' \
	  -e 's#\(^HostPrefix=\).*#\1$(QT_HOST_PREFIX)#' \
	  -e 's#\(^HostBinaries=\).*#\1$(subst $(QT_HOST_PREFIX)/,,$(QT_HOST_BINS))#' \
	  -e 's#\(^HostLibraries=\).*#\1$(subst $(QT_HOST_PREFIX)/,,$(QT_HOST_LIBS))#' \
	  -e 's#\(^HostLibraryExecutables=\).*#\1$(subst $(QT_HOST_PREFIX)/,,$(QT_HOST_LIBEXECS))#' \
	  -e 's#\(^HostData=\).*#\1$(STAGING_DIR)$(QT_INSTALL_ARCHDATA)#' \
	  -e 's#\(^HostSpec=\).*#\1linux-openwrt-host-g++#' \
	  $(PKG_INSTALL_DIR)/$(QT_INSTALL_BINS)/target_qt.conf \
	  > $(1)/host/etc/qt6/qmake-cross.conf

	printf '%s\n' \
	  '#!/bin/sh' \
	  'exec $(QT_HOSTPKG_BINS)/qmake6 -qtconf "$(STAGING_DIR)/host/etc/qt6/qmake-cross.conf" "$$$$@"' \
	  > $(1)/host/bin/qt6/qmake
	chmod +x $(1)/host/bin/qt6/qmake
endef

define Package/qt6base-concurrent/install
	$(call Build/Install/Libs,$(1),libQt6Concurrent)
endef

define Package/qt6base-core/install
	$(call Build/Install/Libs,$(1),libQt6Core)
endef

define Package/qt6base-gui/install
	$(call Build/Install/Libs,$(1),libQt6Gui)
	$(call Build/Install/Plugins,$(1),imageformats,libqico)
endef

define Package/qt6base-network/install
	$(call Build/Install/Libs,$(1),libQt6Network)
	$(if $(CONFIG_BUILD_qt6base-network_SSL),$(call Build/Install/Plugins,$(1),tls,*),)
endef

define Package/qt6base-test/install
	$(call Build/Install/Libs,$(1),libQt6Test)
endef

define Package/qt6base-widgets/install
	$(call Build/Install/Libs,$(1),libQt6Widgets)
endef

define Package/qt6base-dbus/install
	$(call Build/Install/Libs,$(1),libQt6DBus)
endef

define Package/qt6base-printsupport/install
	$(call Build/Install/Libs,$(1),libQt6PrintSupport)
endef

define Package/qt6base-openglwidgets/install
	$(call Build/Install/Libs,$(1),libQt6OpenGLWidgets)
endef

define Package/qt6base-xml/install
	$(call Build/Install/Libs,$(1),libQt6Xml)
endef

define Package/qt6base-opengl/install
	$(call Build/Install/Libs,$(1),libQt6OpenGL)
endef

define Package/qt6base-sql/install
	$(call Build/Install/Libs,$(1),libQt6Sql)
endef

define Package/qt6base-plugin-sqldrivers-sqlite/install
	$(call Build/Install/Plugins,$(1),sqldrivers,libqsqlite)
endef

define Package/qt6base-plugin-platforms-eglfs/install
	$(call Build/Install/Libs,$(1),libQt6EglFSDeviceIntegration)
	$(call Build/Install/Plugins,$(1),platforms,libqeglfs)
	$(if $(QT6BASE_EGLFS_KMS),$(call Build/Install/Libs,$(1),libQt6EglFsKmsSupport))
	$(if $(QT6BASE_EGLFS_KMS),$(call Build/Install/Libs,$(1),libQt6EglFsKmsGbmSupport))
	$(if $(QT6BASE_EGLFS_KMS),$(call Build/Install/Plugins,$(1),egldeviceintegrations,libqeglfs-kms-egldevice-integration))
	$(if $(QT6BASE_EGLFS_KMS),$(call Build/Install/Plugins,$(1),egldeviceintegrations,libqeglfs-kms-integration))
endef

define Package/qt6base-plugin-inputcontexts-ibus/install
	$(call Build/Install/Plugins,$(1),platforminputcontexts,libibusplatforminputcontextplugin)
endef

define Package/qt6base-plugin-input-evdevkeyboard/install
	$(call Build/Install/Plugins,$(1),generic,libqevdevkeyboardplugin)
endef

define Package/qt6base-plugin-input-evdevmouse/install
	$(call Build/Install/Plugins,$(1),generic,libqevdevmouseplugin)
endef

define Package/qt6base-plugin-input-evdevtablet/install
	$(call Build/Install/Plugins,$(1),generic,libqevdevtabletplugin)
endef

define Package/qt6base-plugin-input-evdevtouch/install
	$(call Build/Install/Plugins,$(1),generic,libqevdevtouchplugin)
endef

define Package/qt6base-plugin-imageformats-gif/install
	$(call Build/Install/Plugins,$(1),imageformats,libqgif)
endef

define Package/qt6base-plugin-imageformats-jpeg/install
	$(call Build/Install/Plugins,$(1),imageformats,libqjpeg)
endef

define Package/qt6base-plugin-platforms-minimal/install
	$(call Build/Install/Plugins,$(1),platforms,libqminimal)
endef

define Package/qt6base-plugin-platforms-linuxfb/install
	$(call Build/Install/Plugins,$(1),platforms,libqlinuxfb)
endef

define Package/qt6base-plugin-platforms-offscreen/install
	$(call Build/Install/Plugins,$(1),platforms,libqoffscreen)
endef

define Package/qt6base-plugin-platforms-xcb/install
	$(call Build/Install/Libs,$(1),libQt6XcbQpa)
	$(call Build/Install/Plugins,$(1),platforms,libqxcb)
endef

define Package/qt6base-plugin-platforms-vnc/install
	$(call Build/Install/Plugins,$(1),platforms,libqvnc)
endef


define Package/qt6base-dev
  $(call Package/qt6base/Default)
  SECTION:=devel
  CATEGORY:=Development
  SUBMENU:=Libraries
  TITLE+=development files
  DEPENDS:=+qt6base-core +qt6base-gui +qt6base-widgets +qt6base-network \
	+qt6base-dbus +qt6base-xml +qt6base-printsupport \
	+qt6base-plugin-platforms-xcb +native-libs-dev +gcc +cmake-bin \
	+BUILD_qt6base_SQL:qt6base-sql \
	+BUILD_qt6base_SQL:qt6base-plugin-sqldrivers-sqlite \
	+BUILD_qt6base-gui_OPENGL_OPENGLES2:qt6base-opengl \
	+BUILD_qt6base-gui_OPENGL_OPENGLES2:qt6base-openglwidgets
endef

define Package/qt6base-dev/install
	$(INSTALL_DIR) $(1)/usr/include/qt6 $(1)/usr/lib/cmake $(1)/usr/lib/pkgconfig \
		$(1)/usr/lib/qt6/mkspecs $(1)/usr/lib/qt6/libexec \
		$(1)/usr/lib/qt6/metatypes $(1)/usr/bin/qt6
	$(CP) $(PKG_INSTALL_DIR)/usr/include/qt6/. $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/. $(1)/usr/lib/cmake/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/Qt6*.pc $(1)/usr/lib/pkgconfig/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/mkspecs/. $(1)/usr/lib/qt6/mkspecs/
	$(INSTALL_DATA) ./files/mkspecs/linux-openwrt-g++/qmake.conf \
		$(1)/usr/lib/qt6/mkspecs/linux-openwrt-g++/qmake.conf
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/. $(1)/usr/lib/qt6/metatypes/
	$(CP) $(STAGING_DIR_HOSTPKG)/lib/qt6/mkspecs/linux-openwrt-host-g++ \
		$(1)/usr/lib/qt6/mkspecs/
	# On-device builds do not set OpenWrt's cross-build HOSTCC/HOSTCXX vars.
	$(SED) '/^QMAKE_CC[[:space:]]*=/a\isEmpty(QMAKE_CC): QMAKE_CC = gcc' \
		-e '/^QMAKE_CXX[[:space:]]*=/a\isEmpty(QMAKE_CXX): QMAKE_CXX = g++' \
		$(1)/usr/lib/qt6/mkspecs/linux-openwrt-host-g++/qmake.conf
	# Host-built command line tools run against the target Qt libraries.
	for tool in moc uic rcc syncqt tracepointgen tracegen cmake_automoc_parser \
		qlalr qvkgen; do \
		[ ! -f $(STAGING_DIR_HOSTPKG)/lib/qt6/libexec/$$$$tool ] || \
			$(INSTALL_BIN) $(STAGING_DIR_HOSTPKG)/lib/qt6/libexec/$$$$tool \
				$(1)/usr/lib/qt6/libexec/; \
	done
	for tool in qmake6 qtpaths6 qdbuscpp2xml qdbusxml2cpp wasmdeployqt; do \
		[ ! -f $(STAGING_DIR_HOSTPKG)/bin/qt6/$$$$tool ] || \
			$(INSTALL_BIN) $(STAGING_DIR_HOSTPKG)/bin/qt6/$$$$tool $(1)/usr/bin/qt6/; \
	done
	$(LN) qmake6 $(1)/usr/bin/qt6/qmake
	$(LN) qtpaths6 $(1)/usr/bin/qt6/qtpaths
	$(INSTALL_DATA) ./files/qt.conf $(1)/usr/bin/qt6/qt.conf
	$(INSTALL_BIN) ./files/qt-cmake $(1)/usr/bin/qt-cmake
	$(LN) qt6/qmake6 $(1)/usr/bin/qmake6
	$(LN) qt6/qmake6 $(1)/usr/bin/qmake
	$(LN) qt6/qtpaths6 $(1)/usr/bin/qtpaths6
	for tool in moc uic rcc; do $(LN) ../lib/qt6/libexec/$$$$tool $(1)/usr/bin/$$$$tool; done
	# Plugin CMake targets describe every plugin built for the target. The
	# runtime packages install only a subset, so keep their CMake packages out
	# of the on-device tree; Qt loads plugins by path at runtime.
	rm -rf $(1)/usr/lib/cmake/Qt6*/Qt6Q*Plugin*
	rm -f $(1)/usr/lib/cmake/Qt6Gui/Qt6GuiPlugins.cmake
	# The target CMake files embed the cross-build host prefix. On the device
	# the host tools live under the same /usr prefix.
	for m in Tools CoreTools GuiTools WidgetsTools DBusTools; do \
		[ ! -d $(STAGING_DIR_HOSTPKG)/lib/cmake/Qt6$$$$m ] || \
			$(CP) $(STAGING_DIR_HOSTPKG)/lib/cmake/Qt6$$$$m $(1)/usr/lib/cmake/; \
	done
	# Wayland client development files are owned by qt6waylandclient-dev.
	rm -rf $(1)/usr/include/qt6/QtWayland* \
		$(1)/usr/include/qt6/QtWlShellIntegration \
		$(1)/usr/lib/cmake/Qt6Wayland* \
		$(1)/usr/lib/cmake/Qt6WlShellIntegrationPrivate \
		$(1)/usr/lib/pkgconfig/Qt6Wayland*.pc \
		$(1)/usr/lib/qt6/metatypes/qt6wayland* \
		$(1)/usr/lib/qt6/metatypes/qt6wlshellintegration*
	# Static private support libraries and disabled EglFS integration libs
	# are not packaged on the target; drop their CMake configs so consumers
	# see no dangling targets.
	rm -rf $(1)/usr/lib/cmake/Qt6DeviceDiscoverySupportPrivate \
		$(1)/usr/lib/cmake/Qt6FbSupportPrivate \
		$(1)/usr/lib/cmake/Qt6InputSupportPrivate \
		$(1)/usr/lib/cmake/Qt6KmsSupportPrivate \
		$(if $(CONFIG_PACKAGE_qt6base-plugin-platforms-eglfs),, \
			$(1)/usr/lib/cmake/Qt6EglFSDeviceIntegrationPrivate \
			$(1)/usr/lib/cmake/Qt6EglFsKmsGbmSupportPrivate \
			$(1)/usr/lib/cmake/Qt6EglFsKmsSupportPrivate)
	find $(1)/usr/lib/cmake -type f -name '*.cmake' -exec \
		sed -i 's|$(STAGING_DIR_HOSTPKG)|/usr|g' {} +
	# OpenWrt links Qt shared libraries with -Wl,-Bsymbolic-functions even
	# when FEATURE_reduce_relocations=OFF. Require PIC for consumers built
	# via pkg-config or CMake so taking &Class::signal resolves through the
	# GOT rather than an executable PLT stub.
	$(SED) 's|^Cflags: |Cflags: -fPIC |' $(1)/usr/lib/pkgconfig/Qt6Platform.pc
	printf '\nif(TARGET Qt6::Core)\n    set_property(TARGET Qt6::Core APPEND PROPERTY INTERFACE_COMPILE_OPTIONS "$$$$<$$$$<COMPILE_LANGUAGE:C,CXX>:-fPIC>")\nendif()\n' \
		>> $(1)/usr/lib/cmake/Qt6Core/Qt6CoreConfigExtras.cmake
endef

define Package/qt6waylandclient/install
	$(INSTALL_DIR) $(1)/usr/lib $(1)/usr/lib/qt6/plugins/platforms
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wayland*.so.* $(1)/usr/lib/
	[ ! -e $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so.* ] 2>/dev/null || \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so.* $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/plugins/platforms/libqwayland*.so $(1)/usr/lib/qt6/plugins/platforms/
	for d in wayland-decoration-client wayland-graphics-integration-client \
		wayland-shell-integration; do \
		[ ! -d $(PKG_INSTALL_DIR)/usr/lib/qt6/plugins/$$$$d ] || \
			$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/plugins/$$$$d $(1)/usr/lib/qt6/plugins/; \
	done
endef

define Package/qt6waylandclient-dev/install
	$(INSTALL_DIR) $(1)/usr/include/qt6 $(1)/usr/lib $(1)/usr/lib/cmake \
		$(1)/usr/lib/pkgconfig $(1)/usr/lib/qt6/libexec \
		$(1)/usr/lib/qt6/metatypes
	$(CP) $(PKG_INSTALL_DIR)/usr/include/qt6/QtWayland* $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wayland*.so $(1)/usr/lib/
	[ ! -e $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so ] 2>/dev/null || \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so $(1)/usr/lib/
	[ ! -d $(PKG_INSTALL_DIR)/usr/include/qt6/QtWlShellIntegration ] || \
		$(CP) $(PKG_INSTALL_DIR)/usr/include/qt6/QtWlShellIntegration $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6Wayland* $(1)/usr/lib/cmake/
	[ ! -d $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6WlShellIntegrationPrivate ] || \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6WlShellIntegrationPrivate $(1)/usr/lib/cmake/
	[ ! -d $(STAGING_DIR_HOSTPKG)/lib/cmake/Qt6WaylandScannerTools ] || \
		$(CP) $(STAGING_DIR_HOSTPKG)/lib/cmake/Qt6WaylandScannerTools $(1)/usr/lib/cmake/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/Qt6Wayland*.pc $(1)/usr/lib/pkgconfig/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/qt6wayland* $(1)/usr/lib/qt6/metatypes/
	[ ! -x $(STAGING_DIR_HOSTPKG)/lib/qt6/libexec/qtwaylandscanner ] || \
		$(INSTALL_BIN) $(STAGING_DIR_HOSTPKG)/lib/qt6/libexec/qtwaylandscanner \
			$(1)/usr/lib/qt6/libexec/
	find $(1)/usr/lib/cmake -type f -name '*.cmake' -exec \
		sed -i 's|$(STAGING_DIR_HOSTPKG)|/usr|g' {} +
endef

# $(eval $(call BuildPackage,qt6base))
$(eval $(call BuildPackage,qt6base-concurrent))
$(eval $(call BuildPackage,qt6base-core))
$(eval $(call BuildPackage,qt6base-gui))
$(eval $(call BuildPackage,qt6base-opengl))
$(eval $(call BuildPackage,qt6base-sql))
$(eval $(call BuildPackage,qt6base-plugin-sqldrivers-sqlite))
$(eval $(call BuildPackage,qt6base-network))
$(eval $(call BuildPackage,qt6base-test))
$(eval $(call BuildPackage,qt6base-widgets))
$(eval $(call BuildPackage,qt6base-dbus))
$(eval $(call BuildPackage,qt6base-printsupport))
$(eval $(call BuildPackage,qt6base-openglwidgets))
$(eval $(call BuildPackage,qt6base-xml))
$(eval $(call BuildPackage,qt6base-dev))
$(eval $(call BuildPackage,qt6base-plugin-inputcontexts-ibus))
$(eval $(call BuildPackage,qt6base-plugin-input-evdevkeyboard))
$(eval $(call BuildPackage,qt6base-plugin-input-evdevmouse))
$(eval $(call BuildPackage,qt6base-plugin-input-evdevtablet))
$(eval $(call BuildPackage,qt6base-plugin-input-evdevtouch))
$(eval $(call BuildPackage,qt6base-plugin-imageformats-gif))
$(eval $(call BuildPackage,qt6base-plugin-imageformats-jpeg))
$(eval $(call BuildPackage,qt6base-plugin-platforms-minimal))
$(eval $(call BuildPackage,qt6base-plugin-platforms-linuxfb))
$(eval $(call BuildPackage,qt6base-plugin-platforms-offscreen))
$(eval $(call BuildPackage,qt6base-plugin-platforms-xcb))
$(eval $(call BuildPackage,qt6base-plugin-platforms-vnc))
$(eval $(call BuildPackage,qt6base-plugin-platforms-eglfs))
$(eval $(call BuildPackage,qt6waylandclient))
$(eval $(call BuildPackage,qt6waylandclient-dev))
$(eval $(call HostBuild))
