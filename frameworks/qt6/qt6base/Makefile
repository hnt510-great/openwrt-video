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
PKG_RELEASE:=1
PKG_HASH:=cd837bb9fd631e20439a04eaa0c2f252f19ad92fdf5adf10229d0fbc2fab2d53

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
  CONFIG_PACKAGE_qt6base-plugin-platforms-eglfs \
  CONFIG_PACKAGE_qt6waylandclient \
  CONFIG_PACKAGE_qt6base-plugin-platforms-linuxfb \
  CONFIG_PACKAGE_qt6base-plugin-platforms-vnc \
  CONFIG_PACKAGE_qt6base-plugin-imageformats-gif

NATIVE_DEV_DEPENDS:=zlib-dev libzstd-dev liburing-dev glib2-dev libpcre2-dev \
	libdouble-conversion-dev libfreetype-dev libpng-dev libjpeg-turbo-dev \
	BUILD_qt6base-core_ICU:icu-dev BUILD_qt6base-network_SSL:libopenssl-dev \
	PACKAGE_qt6base-dbus:dbus-dev BUILD_qt6base-gui_UDEV:systemd-dev \
	BUILD_qt6base-gui_DRM:libdrm-dev BUILD_qt6base-gui_OPENGL_OPENGLES2:libglvnd-dev \
	BUILD_qt6base-gui_OPENGL_OPENGLES2:libmesa-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:fontconfig-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:harfbuzz-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libX11-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-util-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-image-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-keysyms-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-render-util-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-wm-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxcb-cursor-dev \
	PACKAGE_qt6base-plugin-platforms-xcb:libxkbcommon-dev \
	PACKAGE_qt6waylandclient:libxkbcommon-dev \
	PACKAGE_qt6waylandclient:libwayland-dev PACKAGE_qt6waylandclient:wayland-protocols-dev
NATIVE_TOOL_DEPENDS:=PACKAGE_qt6waylandclient:wayland-scanner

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
  DEPENDS+=+zlib +libzstd +liburing +glib2 +libstdcpp $(ATOMIC64_DEPENDS) +libpcre2-16 +libdouble-conversion \
	+BUILD_qt6base-core_ICU:icu +BUILD_qt6base-network_SSL:libopenssl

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
	+libwayland-dev +wayland-scanner +wayland-protocols
endef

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
	+qt6base-plugin-platforms-xcb +native-libs-dev +gcc +cmake +qt6base-concurrent +qt6base-test \
	+libxkbcommon-dev +libX11-dev +libxcb-image-dev +libxcb-render-util-dev \
	+libxcb-keysyms-dev +libxcb-wm-dev +libxcb-cursor-dev \
	+BUILD_qt6base_SQL:qt6base-sql \
	+BUILD_qt6base_SQL:qt6base-plugin-sqldrivers-sqlite \
	+BUILD_qt6base-gui_OPENGL_OPENGLES2:libglvnd-dev \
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
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/. $(1)/usr/lib/qt6/metatypes/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6*.so $(1)/usr/lib/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6*.prl $(1)/usr/lib/
	for tool in moc uic rcc syncqt tracepointgen tracegen cmake_automoc_parser \
		qlalr qvkgen; do \
		[ ! -f $(PKG_INSTALL_DIR)/usr/lib/qt6/libexec/$$$$tool ] || \
			$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/lib/qt6/libexec/$$$$tool \
				$(1)/usr/lib/qt6/libexec/; \
	done
	# Qt6CoreTools imports the deployment tools and test runners for every
	# enabled platform, including those used only by cross builds.
	cd $(PKG_INSTALL_DIR)/usr/bin/qt6 && \
	for tool in qmake qtpaths qdbuscpp2xml qdbusxml2cpp *deployqt *testrunner; do \
		[ ! -f "$$$$tool" ] || $(INSTALL_BIN) "$$$$tool" $(1)/usr/bin/qt6/ || exit 1; \
	done
	$(LN) qmake $(1)/usr/bin/qt6/qmake6
	$(LN) qtpaths $(1)/usr/bin/qt6/qtpaths6
	$(INSTALL_BIN) ./files/qt-cmake $(1)/usr/bin/qt-cmake
	$(LN) qt6/qmake $(1)/usr/bin/qmake6
	$(LN) qt6/qmake $(1)/usr/bin/qmake
	$(LN) qt6/qtpaths $(1)/usr/bin/qtpaths6
	for tool in moc uic rcc; do $(LN) ../lib/qt6/libexec/$$$$tool $(1)/usr/bin/$$$$tool; done
	# Plugin CMake targets describe every plugin built for the target. The
	# runtime packages install only a subset, so keep their CMake packages out
	# of the on-device tree; Qt loads plugins by path at runtime.
	rm -rf $(1)/usr/lib/cmake/Qt6*/Qt6Q*Plugin*
	rm -f $(1)/usr/lib/cmake/Qt6Gui/Qt6GuiPlugins.cmake
	# Wayland client development files are owned by qt6waylandclient-dev.
	rm -rf $(1)/usr/include/qt6/QtWayland* \
		$(1)/usr/include/qt6/QtWlShellIntegration \
		$(1)/usr/lib/cmake/Qt6Wayland* \
		$(1)/usr/lib/cmake/Qt6WlShellIntegrationPrivate \
		$(1)/usr/lib/pkgconfig/Qt6Wayland*.pc \
		$(1)/usr/lib/qt6/metatypes/qt6wayland* \
		$(1)/usr/lib/qt6/metatypes/qt6wlshellintegration* \
		$(1)/usr/lib/libQt6Wayland*.so $(1)/usr/lib/libQt6Wl*.so \
		$(1)/usr/lib/libQt6Wayland*.prl $(1)/usr/lib/libQt6Wl*.prl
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
	$(if $(CONFIG_PACKAGE_qt6base-plugin-platforms-eglfs),, \
		$(RM) $(foreach lib,EglFSDeviceIntegration EglFsKmsGbmSupport EglFsKmsSupport, \
			$(1)/usr/lib/libQt6$(lib).so $(1)/usr/lib/libQt6$(lib).prl) \
			$(1)/usr/lib/qt6/mkspecs/modules/qt_lib_eglfs*_private.pri \
			$(1)/usr/lib/qt6/metatypes/qt6eglfs*_metatypes.json)
	$(SED) 's|^set(QT_SOURCE_TREE "/work/src"|set(QT_SOURCE_TREE "/usr/src/qt6base-$(PKG_VERSION)"|' \
		$(1)/usr/lib/cmake/Qt6BuildInternals/QtBuildInternalsExtra.cmake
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
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wayland*.prl $(1)/usr/lib/
	[ ! -e $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so ] 2>/dev/null || \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/libQt6Wl*.so $(1)/usr/lib/
	[ ! -d $(PKG_INSTALL_DIR)/usr/include/qt6/QtWlShellIntegration ] || \
		$(CP) $(PKG_INSTALL_DIR)/usr/include/qt6/QtWlShellIntegration $(1)/usr/include/qt6/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6Wayland* $(1)/usr/lib/cmake/
	[ ! -d $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6WlShellIntegrationPrivate ] || \
		$(CP) $(PKG_INSTALL_DIR)/usr/lib/cmake/Qt6WlShellIntegrationPrivate $(1)/usr/lib/cmake/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/Qt6Wayland*.pc $(1)/usr/lib/pkgconfig/
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/qt6/metatypes/qt6wayland* $(1)/usr/lib/qt6/metatypes/
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/lib/qt6/libexec/qtwaylandscanner \
		$(1)/usr/lib/qt6/libexec/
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
