MAKEFILE_CONF      ?= Makefile.conf
-include $(MAKEFILE_CONF)

## CONFIGURATION SETTINGS
# user customizable stuf
# you may override this in Makefile.conf or the environment
BUILD              ?= release
# or: release, or: debug, or: extradebug, or: extradebug_quicker, or: profile, or: native
OS                 ?= $(shell uname)
# or: Linux, Win32, Darwin
LDFLAGS            ?=
CFLAGS             ?=
CXXFLAGS           ?=
CPPFLAGS           ?=
LIBS               ?=
RADIANT_ABOUTMSG   ?= Custom build

# warning: this directory may NOT contain any files other than the ones written by this Makefile!
# NEVER SET THIS TO A SYSTEM WIDE "bin" DIRECTORY!
INSTALLDIR         ?= install

CC                 ?= gcc
CXX                ?= g++
RANLIB             ?= ranlib
AR                 ?= ar
LDD                ?= ldd # nothing on Win32
OTOOL              ?= # only used on OS X
WINDRES            ?= windres # only used on Win32

PKGCONFIG          ?= pkg-config
PKG_CONFIG_PATH    ?=

SH                 ?= $(SHELL)
ECHO               ?= echo
ECHO_NOLF          ?= echo -n
CAT                ?= cat
MKDIR              ?= mkdir -p
CP                 ?= cp
CP_R               ?= $(CP) -r
LN                 ?= ln
LN_SNF             ?= $(LN) -snf
RM                 ?= rm
RM_R               ?= $(RM) -r
TEE_STDERR         ?= | tee /dev/stderr
TR                 ?= tr
FIND               ?= find
DIFF               ?= diff
SED                ?= sed
GIT                ?= git
SVN                ?= svn
WGET               ?= wget
MV                 ?= mv
UNZIPPER           ?= unzip

FD_TO_DEVNULL      ?= >/dev/null
STDOUT_TO_DEVNULL  ?= 1$(FD_TO_DEVNULL)
STDERR_TO_DEVNULL  ?= 2$(FD_TO_DEVNULL)
STDERR_TO_STDOUT   ?= 2>&1
TO_DEVNULL         ?= $(STDOUT_TO_DEVNULL) $(STDERR_TO_STDOUT)

CPPFLAGS_GLIB      ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) glib-2.0 --cflags $(STDERR_TO_DEVNULL))
LIBS_GLIB          ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) glib-2.0 --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_GLIB      := $(CPPFLAGS_GLIB)
LIBS_GLIB          := $(LIBS_GLIB)
CPPFLAGS_XML       ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) libxml-2.0 --cflags $(STDERR_TO_DEVNULL))
LIBS_XML           ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) libxml-2.0 --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_XML       := $(CPPFLAGS_XML)
LIBS_XML           := $(LIBS_XML)
CPPFLAGS_PNG       ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) libpng --cflags $(STDERR_TO_DEVNULL))
LIBS_PNG           ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) libpng --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_PNG       := $(CPPFLAGS_PNG)
LIBS_PNG           := $(LIBS_PNG)
CPPFLAGS_QTCORE    ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Core --cflags $(STDERR_TO_DEVNULL)) -DQT_NO_KEYWORDS
LIBS_QTCORE        ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Core --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_QTCORE    := $(CPPFLAGS_QTCORE)
LIBS_QTCORE        := $(LIBS_QTCORE)
CPPFLAGS_QTGUI     ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Gui --cflags $(STDERR_TO_DEVNULL)) -DQT_NO_KEYWORDS
LIBS_QTGUI         ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Gui --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_QTGUI     := $(CPPFLAGS_QTGUI)
LIBS_QTGUI         := $(LIBS_QTGUI)
CPPFLAGS_QTWIDGETS ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Widgets --cflags $(STDERR_TO_DEVNULL)) -DQT_NO_KEYWORDS
LIBS_QTWIDGETS     ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Widgets --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_QTWIDGETS := $(CPPFLAGS_QTWIDGETS)
LIBS_QTWIDGETS     := $(LIBS_QTWIDGETS)
CPPFLAGS_QTSVG     ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Svg --cflags $(STDERR_TO_DEVNULL)) -DQT_NO_KEYWORDS
LIBS_QTSVG         ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Svg --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_QTSVG     := $(CPPFLAGS_QTSVG)
LIBS_QTSVG         := $(LIBS_QTSVG)
CPPFLAGS_QTADS     ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) qt5advanceddocking --cflags $(STDERR_TO_DEVNULL)) -DQT_NO_KEYWORDS
LIBS_QTADS         ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) qt5advanceddocking --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
CPPFLAGS_QTADS     := $(CPPFLAGS_QTADS)
LIBS_QTADS         := $(LIBS_QTADS)
ASSIMP_INTERNAL    ?= no
CPPFLAGS_ASSIMP    ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) assimp --cflags $(STDERR_TO_DEVNULL))
LIBS_ASSIMP        ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) assimp --libs-only-L --libs-only-l $(STDERR_TO_DEVNULL))
ifneq ($(ASSIMP_INTERNAL),yes)
CPPFLAGS_ASSIMP    := $(CPPFLAGS_ASSIMP) -DASSIMP_INCLUDE\(x\)=\<x\>
LIBS_ASSIMP        := $(LIBS_ASSIMP)
else
CPPFLAGS_ASSIMP    := -Ilibs/assimp/include -DASSIMP_INCLUDE\(x\)=\#x
LIBS_ASSIMP        := -lassimp_ -L$(INSTALLDIR)
endif
CPPFLAGS_GL        ?=
LIBS_GL            ?= -lGL # -lopengl32 on Win32
CPPFLAGS_DL        ?=
LIBS_DL            ?= -ldl # nothing on Win32
CPPFLAGS_ZLIB      ?=
LIBS_ZLIB          ?= -lz
CPPFLAGS_JPEG      ?=
LIBS_JPEG          ?= -ljpeg
DEPEND_ON_MAKEFILE ?= yes
# DOWNLOAD_GAMEPACKS ?= no # Go away forever 
INSTALL_DLLS       ?= yes
INSTALL_DATA       ?= yes

# Support DEPENDENCIES_CHECK with DOWNLOAD_GAMEPACKS semantics
ifneq ($(DEPENDENCIES_CHECK),)
override DEPENDENCIES_CHECK := $(patsubst yes,quiet,$(patsubst no,off,$(DEPENDENCIES_CHECK)))
else
DEPENDENCIES_CHECK ?= quiet
# or: off, verbose
endif

# these are used on Win32 only
GTKDIR             ?= $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) $(PKGCONFIG) Qt5Widgets --variable=prefix $(STDERR_TO_DEVNULL))
WHICHDLL           ?= which
DLLINSTALL         ?= install-dlls.sh

# alias mingw32 OSes
ifeq ($(OS),MINGW32_NT-6.0)
	OS = Win32
endif
ifeq ($(OS),Windows_NT)
	OS = Win32
endif

CFLAGS_COMMON = -MMD -W -Wall -Wcast-align -Wcast-qual -Wno-unused-parameter -Wno-unused-function -fno-strict-aliasing
CPPFLAGS_COMMON =
LDFLAGS_COMMON =
LIBS_COMMON =
CXXFLAGS_COMMON = -std=c++20 -Wreorder -fno-exceptions -fno-rtti

ifeq ($(BUILD),debug)
ifeq ($(findstring -g,$(CFLAGS)),)
	CFLAGS_COMMON += -ggdb
	# only add -g if no -g flag is in $(CFLAGS)
endif
ifeq ($(findstring -O,$(CFLAGS)),)
	CFLAGS_COMMON += -Og
	# only add -O if no -O flag is in $(CFLAGS)
endif
	CPPFLAGS_COMMON +=
	LDFLAGS_COMMON +=
else

ifeq ($(BUILD),extradebug)
ifeq ($(findstring -g,$(CFLAGS)),)
	CFLAGS_COMMON += -ggdb3
	# only add -g3 if no -g flag is in $(CFLAGS)
endif
	CPPFLAGS_COMMON += -D_DEBUG
	LDFLAGS_COMMON +=
else

ifeq ($(BUILD),extradebug_quicker)
ifeq ($(findstring -g,$(CFLAGS)),)
	CFLAGS_COMMON += -ggdb3
	# only add -g3 if no -g flag is in $(CFLAGS)
endif
	CPPFLAGS_COMMON += -D_DEBUG -D_DEBUG_QUICKER
	LDFLAGS_COMMON +=
else

ifeq ($(BUILD),profile)
ifeq ($(findstring -g,$(CFLAGS)),)
	CFLAGS_COMMON += -g
	# only add -g if no -g flag is in $(CFLAGS)
endif
ifeq ($(findstring -O,$(CFLAGS)),)
	CFLAGS_COMMON += -O
	# only add -O if no -O flag is in $(CFLAGS)
endif
	CFLAGS_COMMON += -pg
	CPPFLAGS_COMMON +=
	LDFLAGS_COMMON += -pg
else

ifeq ($(BUILD),release)
ifeq ($(findstring -O,$(CFLAGS)),)
	CFLAGS_COMMON += -O3
	# only add -O3 if no -O flag is in $(CFLAGS)
endif
	CPPFLAGS_COMMON += -DNDEBUG
	LDFLAGS_COMMON += -s
else

ifeq ($(BUILD),native)
ifeq ($(findstring -O,$(CFLAGS)),)
	CFLAGS_COMMON += -O3
	# only add -O3 if no -O flag is in $(CFLAGS)
endif
	CFLAGS_COMMON += -march=native -mtune=native
	CPPFLAGS_COMMON += -DNDEBUG
	LDFLAGS_COMMON += -s
else

$(error Unsupported build type: $(BUILD))
endif
endif
endif
endif
endif
endif

INSTALLDIR_BASE := $(INSTALLDIR)

# where to litter all the obj files
OBJDIR := obj

MAKE_EXE_SYMLINK = false

ifeq ($(OS),Linux)
	CPPFLAGS_COMMON += -DPOSIX -DXWINDOWS
	CFLAGS_COMMON += -fPIC
	LDFLAGS_DLL = -fPIC -ldl
	LIBS_COMMON = -lpthread
	EXE ?= $(shell uname -m)
	MAKE_EXE_SYMLINK = true
	A = a
	DLL = so
	MWINDOWS =
else

ifeq ($(OS),Win32)
	CPPFLAGS_COMMON += -DWIN32 -D_WIN32 -D_inline=inline
	CFLAGS_COMMON += -mms-bitfields
	LDFLAGS_DLL = -Wl,--add-stdcall-alias
	LIBS_COMMON = -lws2_32 -luser32 -lgdi32 -lole32
	EXE ?= exe
	A = a
	DLL = dll
	MWINDOWS = -mwindows

	# workaround: we have no "ldd" for Win32, so...
	LDD =
	# workaround: OpenGL library for Win32 is called opengl32.dll
	LIBS_GL = -lopengl32
	# workaround: no -ldl on Win32
	LIBS_DL =
else

ifeq ($(OS),Darwin)
	CPPFLAGS_COMMON += -DPOSIX -DXWINDOWS
	CFLAGS_COMMON += -fPIC
	CXXFLAGS_COMMON += -fno-exceptions -fno-rtti
	MACLIBDIR ?= /opt/local/lib
	CPPFLAGS_COMMON += -I$(MACLIBDIR)/../include -I/usr/X11R6/include
	LDFLAGS_COMMON += -L$(MACLIBDIR) -L/usr/X11R6/lib
	LDFLAGS_DLL += -dynamiclib -ldl
	EXE ?= $(shell uname -m)
	MAKE_EXE_SYMLINK = true
	A = a
	DLL = dylib
	MWINDOWS =
	# workaround for weird prints
	ECHO_NOLF = /bin/echo -n

	# workaround: http://developer.apple.com/qa/qa2007/qa1567.html
	LIBS_GL += -lX11 -dylib_file /System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGL.dylib:/System/Library/Frameworks/OpenGL.framework/Versions/A/Libraries/libGL.dylib
	# workaround: we have no "ldd" for OS X, so...
	LDD =
	OTOOL = otool
else

$(error Unsupported build OS: $(OS))
endif
endif
endif

# MSYS2
UNAME_S := $(shell uname -s)
UNAME_O := $(shell uname -o)

ifneq "$(filter MINGW32_NT%,$(UNAME_S))" ""
	OS = Win32
	ifeq ($(UNAME_O),Msys)
		DLLINSTALL = install-dlls-msys2-mingw.sh
	endif
endif

ifneq "$(filter MINGW64_NT%,$(UNAME_S))" ""
	OS = Win32
	ifeq ($(UNAME_O),Msys)
		DLLINSTALL = install-dlls-msys2-mingw.sh
	endif
endif

# VERSION!
RADIANT_VERSION_NUMBER = 1.7.0
RADIANT_VERSION = $(RADIANT_VERSION_NUMBER)n
RADIANT_MAJOR_VERSION = 7
RADIANT_MINOR_VERSION = 0
Q3MAP_VERSION = 2.5.17n

# Executable extension
RADIANT_EXECUTABLE := $(EXE)

GIT_VERSION := $(shell $(GIT) rev-parse --short HEAD $(STDERR_TO_DEVNULL))
ifneq ($(GIT_VERSION),)
	RADIANT_VERSION := $(RADIANT_VERSION)-git-$(GIT_VERSION)
	Q3MAP_VERSION := $(Q3MAP_VERSION)-git-$(GIT_VERSION)
endif

CPPFLAGS_COMMON += -DRADIANT_VERSION="\"$(RADIANT_VERSION)\"" -DRADIANT_MAJOR_VERSION="\"$(RADIANT_MAJOR_VERSION)\"" -DRADIANT_MINOR_VERSION="\"$(RADIANT_MINOR_VERSION)\"" -DRADIANT_ABOUTMSG="\"$(RADIANT_ABOUTMSG)\"" -DQ3MAP_VERSION="\"$(Q3MAP_VERSION)\"" -DRADIANT_EXECUTABLE="\"$(RADIANT_EXECUTABLE)\""

.PHONY: all
all: \
	dependencies-check \
	binaries \
	install-data \
	install-dll \

.PHONY: dependencies-check
ifeq ($(findstring off,$(DEPENDENCIES_CHECK)),off)
dependencies-check:
	@$(ECHO) dependencies checking disabled, good luck...
else
dependencies-check:
	@$(ECHO)
	@if [ x"$(DEPENDENCIES_CHECK)" = x"verbose" ]; then set -x; exec 3>&2; else exec 3$(FD_TO_DEVNULL); fi; \
	failed=0; \
	checkbinary() \
	{ \
		$(ECHO_NOLF) "Checking for $$2 ($$1)... "; \
		$$2 --help >&3 $(STDERR_TO_STDOUT); \
		if [ $$? != 127 ]; then \
			$(ECHO) "found."; \
		else \
			$(ECHO) "not found, please install it or set PATH right!"; \
			$(ECHO) "To see the failed commands, set DEPENDENCIES_CHECK=verbose"; \
			$(ECHO) "To proceed anyway, set DEPENDENCIES_CHECK=off"; \
			failed=1; \
		fi; \
	}; \
	$(ECHO) checking that the build tools exist; \
	checkbinary "bash (or another shell)" "$(SH)"; \
	checkbinary coreutils "$(ECHO)"; \
	checkbinary coreutils "$(ECHO_NOLF)"; \
	checkbinary coreutils "$(CAT)"; \
	checkbinary coreutils "$(MKDIR)"; \
	checkbinary coreutils "$(CP)"; \
	checkbinary coreutils "$(CP_R)"; \
	checkbinary coreutils "$(RM)"; \
	checkbinary coreutils "$(RM_R)"; \
	checkbinary coreutils "$(MV)"; \
	checkbinary coreutils "$(ECHO) test $(TEE_STDERR)"; \
	checkbinary sed "$(SED)"; \
	checkbinary findutils "$(FIND)"; \
	checkbinary diff "$(DIFF)"; \
	checkbinary gcc "$(CC)"; \
	checkbinary g++ "$(CXX)"; \
	checkbinary binutils "$(RANLIB)"; \
	checkbinary binutils "$(AR)"; \
	checkbinary pkg-config "$(PKGCONFIG)"; \
	checkbinary unzip "$(UNZIPPER)"; \
	checkbinary git-core "$(GIT)"; \
	checkbinary wget "$(WGET)"; \
	[ "$(OS)" = "Win32" ] && checkbinary mingw32 "$(WINDRES)"; \
	[ -n "$(LDD)" ] && checkbinary libc6 "$(LDD)"; \
	[ -n "$(OTOOL)" ] && checkbinary xcode "$(OTOOL)"; \
	[ "$$failed" = "0" ] && $(ECHO) All required tools have been found!
	@$(ECHO)
	@if [ x"$(DEPENDENCIES_CHECK)" = x"verbose" ]; then set -x; exec 3>&2; else exec 3$(FD_TO_DEVNULL); fi; \
	failed=0; \
	checkheader() \
	{ \
		$(ECHO_NOLF) "Checking for $$2 ($$1)... "; \
		if \
			$(CXX) conftest.cpp $(CFLAGS) $(CXXFLAGS) $(CFLAGS_COMMON) $(CXXFLAGS_COMMON) $(CPPFLAGS) $(CPPFLAGS_COMMON) $$4 -DCONFTEST_HEADER="<$$2>" -DCONFTEST_SYMBOL="$$3" $(TARGET_ARCH) $(LDFLAGS) -c -o conftest.o >&3 $(STDERR_TO_STDOUT); \
		then \
			if \
				$(CXX) conftest.o $(LDFLAGS) $(LDFLAGS_COMMON) $$5 $(LIBS_COMMON) $(LIBS) -o conftest >&3 $(STDERR_TO_STDOUT); \
			then \
				$(RM) conftest conftest.o conftest.d; \
				$(ECHO) "found and links."; \
			else \
				$(RM) conftest.o conftest.d; \
				$(ECHO) "found but does not link, please install it or set PKG_CONFIG_PATH right!"; \
				$(ECHO) "To see the failed commands, set DEPENDENCIES_CHECK=verbose"; \
				$(ECHO) "To proceed anyway, set DEPENDENCIES_CHECK=off"; \
				failed=1; \
			fi; \
		else \
			$(RM) conftest conftest.o conftest.d; \
			$(ECHO) "not found, please install it or set PKG_CONFIG_PATH right!"; \
			$(ECHO) "To see the failed commands, set DEPENDENCIES_CHECK=verbose"; \
			$(ECHO) "To proceed anyway, set DEPENDENCIES_CHECK=off"; \
			failed=1; \
		fi; \
	}; \
	$(ECHO) checking that the dependencies exist; \
	checkheader libjpeg8-dev jpeglib.h jpeg_set_defaults "$(CPPFLAGS_JPEG)" "$(LIBS_JPEG)"; \
	checkheader libglib2.0-dev glib.h g_path_is_absolute "$(CPPFLAGS_GLIB)" "$(LIBS_GLIB)"; \
	checkheader libxml2-dev libxml/xpath.h xmlXPathInit "$(CPPFLAGS_XML)" "$(LIBS_XML)"; \
	checkheader libpng12-dev png.h png_create_read_struct "$(CPPFLAGS_PNG)" "$(LIBS_PNG)"; \
	checkheader "mesa-common-dev (or another OpenGL library)" GL/gl.h glClear "$(CPPFLAGS_GL)" "$(LIBS_GL)"; \
	checkheader Qt5Core QCoreApplication QCoreApplication::exec "$(CPPFLAGS_QTCORE)" "$(LIBS_QTCORE)"; \
	checkheader Qt5Gui QGuiApplication QGuiApplication::exec "$(CPPFLAGS_QTGUI)" "$(LIBS_QTGUI)"; \
	checkheader Qt5Widgets QApplication QApplication::exec "$(CPPFLAGS_QTWIDGETS)" "$(LIBS_QTWIDGETS)"; \
	checkheader Qt5Svg QSvgWidget QSvgWidget::mouseGrabber "$(CPPFLAGS_QTSVG)" "$(LIBS_QTSVG)"; \
	checkheader Qt5AdvancedDockingSystem DockManager.h ads::CDockManager::configFlags "$(CPPFLAGS_QTADS) $(CPPFLAGS_QTWIDGETS)" "$(LIBS_QTADS) $(LIBS_QTWIDGETS)"; \
	[ "$(ASSIMP_INTERNAL)" != "yes" ] && checkheader libassimp-dev assimp/Importer.hpp Assimp::Importer::MaxLenHint "$(CPPFLAGS_ASSIMP)" "$(LIBS_ASSIMP)"; \
	[ "$(OS)" != "Win32" ] && checkheader libc6-dev dlfcn.h dlopen "$(CPPFLAGS_DL)" "$(LIBS_DL)"; \
	checkheader zlib1g-dev zlib.h zlibVersion "$(CPPFLAGS_ZLIB)" "$(LIBS_ZLIB)"; \
	[ "$$failed" = "0" ] && $(ECHO) All required libraries have been found!
	@$(ECHO)
endif

.PHONY: binaries
binaries: \
	binaries-tools \
	binaries-radiant \

.PHONY: binaries-radiant-all
binaries-radiant: \
	binaries-radiant-modules \
	binaries-radiant-plugins \
	binaries-radiant-core \

.PHONY: binaries-radiant-modules
binaries-radiant-modules: \
	$(INSTALLDIR)/modules/archivepak.$(DLL) \
	$(INSTALLDIR)/modules/archivewad.$(DLL) \
	$(INSTALLDIR)/modules/archivezip.$(DLL) \
	$(INSTALLDIR)/modules/entity.$(DLL) \
	$(INSTALLDIR)/modules/image.$(DLL) \
	$(INSTALLDIR)/modules/imagehl.$(DLL) \
	$(INSTALLDIR)/modules/imagepng.$(DLL) \
	$(INSTALLDIR)/modules/imageq2.$(DLL) \
	$(INSTALLDIR)/modules/mapq3.$(DLL) \
	$(INSTALLDIR)/modules/mapxml.$(DLL) \
	$(INSTALLDIR)/modules/assmodel.$(DLL) \
	$(INSTALLDIR)/modules/shaders.$(DLL) \
	$(INSTALLDIR)/modules/vfspk3.$(DLL) \

.PHONY: binaries-radiant-plugins
binaries-radiant-plugins: \
	$(INSTALLDIR)/plugins/bobtoolz.$(DLL) \
	$(INSTALLDIR)/plugins/brushexport.$(DLL) \
	$(INSTALLDIR)/plugins/prtview.$(DLL) \
	$(INSTALLDIR)/plugins/shaderplug.$(DLL) \
	$(INSTALLDIR)/plugins/sunplug.$(DLL) \
	$(INSTALLDIR)/plugins/ufoaiplug.$(DLL) \
	$(INSTALLDIR)/plugins/meshtex.$(DLL) \
	$(INSTALLDIR)/plugins/terrain_generator.$(DLL) \

.PHONY: binaries-radiant
binaries-radiant-core: \
	$(INSTALLDIR)/radiant.$(EXE) \
	$(INSTALLDIR)/radiant \

.PHONY: binaries-tools
binaries-tools: \
	binaries-tools-quake2 \
	binaries-tools-quake3 \
	binaries-mbspc \

.PHONY: binaries-tools-quake2
binaries-tools-quake2: \
	binaries-q2map \
	binaries-qdata3 \
	binaries-h2data \

.PHONY: binaries-q2map
binaries-q2map: \
	$(INSTALLDIR)/q2map.$(EXE) \
	$(INSTALLDIR)/q2map \

.PHONY: binaries-qdata3
binaries-qdata3: \
	$(INSTALLDIR)/qdata3.$(EXE) \
	$(INSTALLDIR)/qdata3 \

.PHONY: binaries-h2data
binaries-h2data: \
	$(INSTALLDIR)/h2data.$(EXE) \
	$(INSTALLDIR)/h2data \

.PHONY: binaries-tools-quake3
binaries-tools-quake3: \
	binaries-q3map2 \

.PHONY: binaries-q3map2
binaries-q3map2: \
	$(INSTALLDIR)/q3map2.$(EXE) \
	$(INSTALLDIR)/q3map2 \

.PHONY: binaries-mbspc
binaries-mbspc: \
	$(INSTALLDIR)/mbspc.$(EXE) \
	$(INSTALLDIR)/mbspc \


.PHONY: clean
clean:
	#$(FIND) . \( -name \*.o -o -name \*.d -o -name \*.$(DLL) -o -name \*.$(A) -o -name \*.$(EXE) \) -exec $(RM) {} \;
	$(RM_R) $(OBJDIR)/
	$(RM_R) $(INSTALLDIR_BASE)/
	$(RM) icons/*.rc

%.$(EXE):
	file=$@; $(MKDIR) $${file%/*}
	$(CXX) $^ $(LDFLAGS) $(LDFLAGS_COMMON) $(LDFLAGS_EXTRA) $(LIBS_EXTRA) $(LIBS_COMMON) $(LIBS) -o $@
	[ -z "$(LDD)" ] || [ -z "`$(LDD) -r $@ $(STDERR_TO_STDOUT) $(STDOUT_TO_DEVNULL) $(TEE_STDERR)`" ] || { $(RM) $@; exit 1; }

$(INSTALLDIR)/%: $(INSTALLDIR)/%.$(EXE)
	if $(MAKE_EXE_SYMLINK); then o=$<; $(LN_SNF) $${o##*/} $@; else true; fi

$(OBJDIR)/%.$(A):
	@file=$@; $(MKDIR) $${file%/*}
	$(AR) rc $@ $^
	$(RANLIB) $@

%.$(DLL):
	file=$@; $(MKDIR) $${file%/*}
	$(CXX) $^ $(LDFLAGS) $(LDFLAGS_COMMON) $(LDFLAGS_EXTRA) $(LDFLAGS_DLL) $(LIBS_EXTRA) $(LIBS_COMMON) $(LIBS) -shared -o $@
	[ -z "$(LDD)" ] || [ -z "`$(LDD) -r $@ $(STDERR_TO_STDOUT) $(STDOUT_TO_DEVNULL) $(TEE_STDERR)`" ] || { $(RM) $@; exit 1; }

%.rc: %.ico
	$(ECHO) '1 ICON "$<"' > $@

ifeq ($(OS),Win32)
$(OBJDIR)/%.o: %.rc
	@file=$@; $(MKDIR) $${file%/*}
	$(WINDRES) $< $@
endif

$(OBJDIR)/%.o: %.cpp $(if $(findstring yes,$(DEPEND_ON_MAKEFILE)),$(wildcard Makefile*),) | dependencies-check
	@file=$@; $(MKDIR) $${file%/*}
	$(CXX) $< $(CFLAGS) $(CXXFLAGS) $(CFLAGS_COMMON) $(CXXFLAGS_COMMON) $(CPPFLAGS_EXTRA) $(CPPFLAGS_COMMON) $(CPPFLAGS) $(TARGET_ARCH) -c -o $@

$(OBJDIR)/%.o: %.c $(if $(findstring yes,$(DEPEND_ON_MAKEFILE)),$(wildcard Makefile*),) | dependencies-check
	@file=$@; $(MKDIR) $${file%/*}
	$(CC) $< $(CFLAGS) $(CFLAGS_COMMON) $(CPPFLAGS_EXTRA) $(CPPFLAGS_COMMON) $(CPPFLAGS) $(TARGET_ARCH) -c -o $@

ifeq ($(OS),Win32)
ifeq ($(shell ARCH),i686)
$(INSTALLDIR)/q3map2.$(EXE): LDFLAGS_EXTRA := -Wl,--large-address-aware,--stack,4194304
else
$(INSTALLDIR)/q3map2.$(EXE): LDFLAGS_EXTRA := -Wl,--stack,4194304
endif
endif
ifneq ($(OS),Win32)
ifeq ($(ASSIMP_INTERNAL),yes)
$(INSTALLDIR)/q3map2.$(EXE): LDFLAGS_EXTRA += -Wl,-rpath '-Wl,$$ORIGIN'
endif
endif
$(INSTALLDIR)/q3map2.$(EXE): LIBS_EXTRA := $(LIBS_XML) $(LIBS_GLIB) $(LIBS_PNG) $(LIBS_JPEG) $(LIBS_ZLIB) $(LIBS_ASSIMP)
$(INSTALLDIR)/q3map2.$(EXE): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) $(CPPFLAGS_GLIB) $(CPPFLAGS_PNG) $(CPPFLAGS_JPEG) -Itools/quake3/common -Ilibs -Iinclude $(CPPFLAGS_ASSIMP)
$(INSTALLDIR)/q3map2.$(EXE): \
	$(OBJDIR)/tools/quake3/common/cmdlib.o \
	$(OBJDIR)/tools/quake3/common/qimagelib.o \
	$(OBJDIR)/tools/quake3/common/inout.o \
	$(OBJDIR)/tools/quake3/common/jpeg.o \
	$(OBJDIR)/tools/quake3/common/md4.o \
	$(OBJDIR)/tools/quake3/common/mutex.o \
	$(OBJDIR)/tools/quake3/common/polylib.o \
	$(OBJDIR)/tools/quake3/common/scriplib.o \
	$(OBJDIR)/tools/quake3/common/threads.o \
	$(OBJDIR)/tools/quake3/common/unzip.o \
	$(OBJDIR)/tools/quake3/common/vfs.o \
	$(OBJDIR)/tools/quake3/common/miniz.o \
	$(OBJDIR)/tools/quake3/q3map2/autopk3.o \
	$(OBJDIR)/tools/quake3/q3map2/brush.o \
	$(OBJDIR)/tools/quake3/q3map2/bspfile_abstract.o \
	$(OBJDIR)/tools/quake3/q3map2/bspfile_ibsp.o \
	$(OBJDIR)/tools/quake3/q3map2/bspfile_rbsp.o \
	$(OBJDIR)/tools/quake3/q3map2/bsp.o \
	$(OBJDIR)/tools/quake3/q3map2/convert_ase.o \
	$(OBJDIR)/tools/quake3/q3map2/convert_bsp.o \
	$(OBJDIR)/tools/quake3/q3map2/convert_json.o \
	$(OBJDIR)/tools/quake3/q3map2/convert_map.o \
	$(OBJDIR)/tools/quake3/q3map2/convert_obj.o \
	$(OBJDIR)/tools/quake3/q3map2/decals.o \
	$(OBJDIR)/tools/quake3/q3map2/exportents.o \
	$(OBJDIR)/tools/quake3/q3map2/facebsp.o \
	$(OBJDIR)/tools/quake3/q3map2/fog.o \
	$(OBJDIR)/tools/quake3/q3map2/games.o \
	$(OBJDIR)/tools/quake3/q3map2/help.o \
	$(OBJDIR)/tools/quake3/q3map2/image.o \
	$(OBJDIR)/tools/quake3/q3map2/leakfile.o \
	$(OBJDIR)/tools/quake3/q3map2/light_bounce.o \
	$(OBJDIR)/tools/quake3/q3map2/lightmaps_ydnar.o \
	$(OBJDIR)/tools/quake3/q3map2/light.o \
	$(OBJDIR)/tools/quake3/q3map2/light_trace.o \
	$(OBJDIR)/tools/quake3/q3map2/light_ydnar.o \
	$(OBJDIR)/tools/quake3/q3map2/main.o \
	$(OBJDIR)/tools/quake3/q3map2/map.o \
	$(OBJDIR)/tools/quake3/q3map2/minimap.o \
	$(OBJDIR)/tools/quake3/q3map2/mesh.o \
	$(OBJDIR)/tools/quake3/q3map2/model.o \
	$(OBJDIR)/tools/quake3/q3map2/patch.o \
	$(OBJDIR)/tools/quake3/q3map2/path_init.o \
	$(OBJDIR)/tools/quake3/q3map2/portals.o \
	$(OBJDIR)/tools/quake3/q3map2/prtfile.o \
	$(OBJDIR)/tools/quake3/q3map2/shaders.o \
	$(OBJDIR)/tools/quake3/q3map2/surface_extra.o \
	$(OBJDIR)/tools/quake3/q3map2/surface_foliage.o \
	$(OBJDIR)/tools/quake3/q3map2/surface_fur.o \
	$(OBJDIR)/tools/quake3/q3map2/surface_meta.o \
	$(OBJDIR)/tools/quake3/q3map2/surface.o \
	$(OBJDIR)/tools/quake3/q3map2/tjunction.o \
	$(OBJDIR)/tools/quake3/q3map2/tree.o \
	$(OBJDIR)/tools/quake3/q3map2/visflow.o \
	$(OBJDIR)/tools/quake3/q3map2/vis.o \
	$(OBJDIR)/tools/quake3/q3map2/writebsp.o \
	$(OBJDIR)/libcrnlib.$(A) \
	$(OBJDIR)/libddslib.$(A) \
	$(OBJDIR)/libetclib.$(A) \
	$(OBJDIR)/libfilematch.$(A) \
	$(OBJDIR)/libl_net.$(A) \
	$(OBJDIR)/libwebplib.$(A) \
	$(if $(findstring Win32,$(OS)),$(OBJDIR)/icons/q3map2.o,) \
	| $(if $(findstring yes,$(ASSIMP_INTERNAL)),$(INSTALLDIR)/libassimp_.$(DLL),) \

$(OBJDIR)/libmathlib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libmathlib.$(A): \
	$(OBJDIR)/libs/mathlib/bbox.o \
	$(OBJDIR)/libs/mathlib/line.o \
	$(OBJDIR)/libs/mathlib/m4x4.o \
	$(OBJDIR)/libs/mathlib/mathlib.o \
	$(OBJDIR)/libs/mathlib/ray.o \

$(OBJDIR)/libl_net.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libl_net.$(A): \
	$(OBJDIR)/libs/l_net/l_net.o \
	$(OBJDIR)/libs/l_net/l_net_wins.o \

$(OBJDIR)/libpicomodel.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libpicomodel.$(A): \
	$(OBJDIR)/libs/picomodel/lwo/clip.o \
	$(OBJDIR)/libs/picomodel/lwo/envelope.o \
	$(OBJDIR)/libs/picomodel/lwo/list.o \
	$(OBJDIR)/libs/picomodel/lwo/lwio.o \
	$(OBJDIR)/libs/picomodel/lwo/lwo2.o \
	$(OBJDIR)/libs/picomodel/lwo/lwob.o \
	$(OBJDIR)/libs/picomodel/lwo/pntspols.o \
	$(OBJDIR)/libs/picomodel/lwo/surface.o \
	$(OBJDIR)/libs/picomodel/lwo/vecmath.o \
	$(OBJDIR)/libs/picomodel/lwo/vmap.o \
	$(OBJDIR)/libs/picomodel/picointernal.o \
	$(OBJDIR)/libs/picomodel/picomodel.o \
	$(OBJDIR)/libs/picomodel/picomodules.o \
	$(OBJDIR)/libs/picomodel/pm_3ds.o \
	$(OBJDIR)/libs/picomodel/pm_ase.o \
	$(OBJDIR)/libs/picomodel/pm_fm.o \
	$(OBJDIR)/libs/picomodel/pm_lwo.o \
	$(OBJDIR)/libs/picomodel/pm_md2.o \
	$(OBJDIR)/libs/picomodel/pm_md3.o \
	$(OBJDIR)/libs/picomodel/pm_mdc.o \
	$(OBJDIR)/libs/picomodel/pm_ms3d.o \
	$(OBJDIR)/libs/picomodel/pm_obj.o \
	$(OBJDIR)/libs/picomodel/pm_terrain.o \

$(INSTALLDIR)/libassimp_.$(DLL): LIBS_EXTRA := $(LIBS_ZLIB)
$(INSTALLDIR)/libassimp_.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_ZLIB) \
	-Ilibs/assimp/include -Ilibs/assimp/code -Ilibs/assimp/contrib/pugixml/src -Ilibs/assimp/contrib/unzip \
	-Ilibs/assimp -Ilibs/assimp/contrib/openddlparser/include -Ilibs/assimp/contrib/rapidjson/include -Ilibs/assimp/contrib \
	-DASSIMP_BUILD_DLL_EXPORT -DASSIMP_BUILD_NO_C4D_IMPORTER -DASSIMP_BUILD_NO_EXPORT -DASSIMP_BUILD_NO_IFC_IMPORTER \
	-DASSIMP_BUILD_NO_OWN_ZLIB -DASSIMP_IMPORTER_GLTF_USE_OPEN3DGC=1 -DMINIZ_USE_UNALIGNED_LOADS_AND_STORES=0 -DOPENDDLPARSER_BUILD \
	-DRAPIDJSON_HAS_STDSTRING=1 -DRAPIDJSON_NOMEMBERITERATORCLASS -DWIN32_LEAN_AND_MEAN -Dassimp_EXPORTS \
	-fvisibility=hidden -Wno-long-long -fexceptions -frtti -Wno-cast-qual
$(INSTALLDIR)/libassimp_.$(DLL): \
	$(OBJDIR)/libs/assimp/code/Common/Assimp.o \
	$(OBJDIR)/libs/assimp/code/CApi/CInterfaceIOWrapper.o \
	$(OBJDIR)/libs/assimp/code/Common/BaseImporter.o \
	$(OBJDIR)/libs/assimp/code/Common/BaseProcess.o \
	$(OBJDIR)/libs/assimp/code/Common/PostStepRegistry.o \
	$(OBJDIR)/libs/assimp/code/Common/ImporterRegistry.o \
	$(OBJDIR)/libs/assimp/code/Common/DefaultIOStream.o \
	$(OBJDIR)/libs/assimp/code/Common/DefaultIOSystem.o \
	$(OBJDIR)/libs/assimp/code/Common/ZipArchiveIOSystem.o \
	$(OBJDIR)/libs/assimp/code/Common/Importer.o \
	$(OBJDIR)/libs/assimp/code/Common/SGSpatialSort.o \
	$(OBJDIR)/libs/assimp/code/Common/VertexTriangleAdjacency.o \
	$(OBJDIR)/libs/assimp/code/Common/SpatialSort.o \
	$(OBJDIR)/libs/assimp/code/Common/SceneCombiner.o \
	$(OBJDIR)/libs/assimp/code/Common/ScenePreprocessor.o \
	$(OBJDIR)/libs/assimp/code/Common/SkeletonMeshBuilder.o \
	$(OBJDIR)/libs/assimp/code/Common/StandardShapes.o \
	$(OBJDIR)/libs/assimp/code/Common/TargetAnimation.o \
	$(OBJDIR)/libs/assimp/code/Common/RemoveComments.o \
	$(OBJDIR)/libs/assimp/code/Common/Subdivision.o \
	$(OBJDIR)/libs/assimp/code/Common/scene.o \
	$(OBJDIR)/libs/assimp/code/Common/Bitmap.o \
	$(OBJDIR)/libs/assimp/code/Common/Version.o \
	$(OBJDIR)/libs/assimp/code/Common/CreateAnimMesh.o \
	$(OBJDIR)/libs/assimp/code/Common/simd.o \
	$(OBJDIR)/libs/assimp/code/Common/material.o \
	$(OBJDIR)/libs/assimp/code/Common/AssertHandler.o \
	$(OBJDIR)/libs/assimp/code/Common/Exceptional.o \
	$(OBJDIR)/libs/assimp/code/Common/DefaultLogger.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/CalcTangentsProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ComputeUVMappingProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ConvertToLHProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/EmbedTexturesProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/FindDegenerates.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/FindInstancesProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/FindInvalidDataProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/FixNormalsStep.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/DropFaceNormalsProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/GenFaceNormalsProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/GenVertexNormalsProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/PretransformVertices.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ImproveCacheLocality.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/JoinVerticesProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/LimitBoneWeightsProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/RemoveRedundantMaterials.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/RemoveVCProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/SortByPTypeProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/SplitLargeMeshes.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/TextureTransform.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/TriangulateProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ValidateDataStructure.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/OptimizeGraph.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/OptimizeMeshes.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/DeboneProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ProcessHelper.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/MakeVerboseFormat.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ScaleProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/ArmaturePopulate.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/GenBoundingBoxesProcess.o \
	$(OBJDIR)/libs/assimp/code/PostProcessing/SplitByBoneCountProcess.o \
	$(OBJDIR)/libs/assimp/code/Material/MaterialSystem.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/STEPParser/STEPFileReader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/STEPParser/STEPFileEncoding.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/AMF/AMFImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/AMF/AMFImporter_Geometry.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/AMF/AMFImporter_Material.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/AMF/AMFImporter_Postprocess.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/3DS/3DSConverter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/3DS/3DSLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/AC/ACLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/ASE/ASELoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/ASE/ASEParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Assbin/AssbinLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/B3D/B3DImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/BVH/BVHLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Collada/ColladaHelper.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Collada/ColladaLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Collada/ColladaParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/DXF/DXFLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/CSM/CSMLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/HMP/HMPLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Irr/IRRMeshLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Irr/IRRShared.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Irr/IRRLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/LWO/LWOAnimation.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/LWO/LWOBLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/LWO/LWOLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/LWO/LWOMaterial.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/LWS/LWSLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/M3D/M3DImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/M3D/M3DWrapper.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MD2/MD2Loader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MD3/MD3Loader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MD5/MD5Loader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MD5/MD5Parser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MDC/MDCLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MDL/MDLLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MDL/MDLMaterialLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MDL/HalfLife/HL1MDLLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MDL/HalfLife/UniqueNameGenerator.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/NFF/NFFLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/NDO/NDOLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/OFF/OFFLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Obj/ObjFileImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Obj/ObjFileMtlImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Obj/ObjFileParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ogre/OgreImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ogre/OgreStructs.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ogre/OgreBinarySerializer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ogre/OgreXmlSerializer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ogre/OgreMaterial.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/OpenGEX/OpenGEXImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ply/PlyLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Ply/PlyParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MS3D/MS3DLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/COB/COBLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderDNA.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderScene.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderModifier.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderBMesh.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderTessellator.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Blender/BlenderCustomData.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/XGL/XGLLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXTokenizer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXConverter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXUtil.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXDocument.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXProperties.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXMeshGeometry.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXMaterial.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXModel.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXAnimation.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXNodeAttribute.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXDeformer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXBinaryTokenizer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/FBX/FBXDocumentUtil.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/IQM/IQMImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Q3D/Q3DLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Q3BSP/Q3BSPFileParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Q3BSP/Q3BSPFileImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Raw/RawLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/SIB/SIBImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/SMD/SMDLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/STL/STLLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Terragen/TerragenLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/Unreal/UnrealLoader.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X/XFileImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X/XFileParser.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DGeoHelper.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Geometry2D.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Geometry3D.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Group.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Light.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Metadata.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Networking.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Postprocess.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Rendering.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Shape.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DImporter_Texturing.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/X3D/X3DXmlHelper.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/glTF/glTFCommon.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/glTF/glTFImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/glTF2/glTF2Importer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/3MF/D3MFImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/3MF/D3MFOpcPackage.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/3MF/XmlSerializer.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MMD/MMDImporter.o \
	$(OBJDIR)/libs/assimp/code/AssetLib/MMD/MMDPmxParser.o \
	$(OBJDIR)/libs/assimp/contrib/unzip/crypt.o \
	$(OBJDIR)/libs/assimp/contrib/unzip/ioapi.o \
	$(OBJDIR)/libs/assimp/contrib/unzip/unzip.o \
	# i don't know why these are cc and i'm afraid to touch them
	libs/assimp/contrib/poly2tri/poly2tri/common/shapes.cc \
	libs/assimp/contrib/poly2tri/poly2tri/sweep/advancing_front.cc \
	libs/assimp/contrib/poly2tri/poly2tri/sweep/cdt.cc \
	libs/assimp/contrib/poly2tri/poly2tri/sweep/sweep.cc \
	libs/assimp/contrib/poly2tri/poly2tri/sweep/sweep_context.cc \
	$(OBJDIR)/libs/assimp/contrib/clipper/clipper.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/OpenDDLParser.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/DDLNode.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/OpenDDLCommon.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/OpenDDLExport.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/Value.o \
	$(OBJDIR)/libs/assimp/contrib/openddlparser/code/OpenDDLStream.o \
	$(OBJDIR)/libs/assimp/contrib/Open3DGC/o3dgcArithmeticCodec.o \
	$(OBJDIR)/libs/assimp/contrib/Open3DGC/o3dgcDynamicVectorDecoder.o \
	$(OBJDIR)/libs/assimp/contrib/Open3DGC/o3dgcDynamicVectorEncoder.o \
	$(OBJDIR)/libs/assimp/contrib/Open3DGC/o3dgcTools.o \
	$(OBJDIR)/libs/assimp/contrib/Open3DGC/o3dgcTriangleFans.o \
	$(OBJDIR)/libs/assimp/contrib/zip/src/zip.o \

$(OBJDIR)/libcrnlib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libcrnlib.$(A): \
	$(OBJDIR)/libs/crnlib/crnlib.o \

$(OBJDIR)/libddslib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libddslib.$(A): \
	$(OBJDIR)/libs/ddslib/ddslib.o \

$(OBJDIR)/libetclib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libetclib.$(A): \
	$(OBJDIR)/libs/etclib.o \

$(OBJDIR)/libwebplib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libwebplib.$(A): \
	$(OBJDIR)/libs/webplib/webplib.o \

$(INSTALLDIR)/radiant.$(EXE): LDFLAGS_EXTRA := $(MWINDOWS)
$(INSTALLDIR)/radiant.$(EXE): LIBS_EXTRA := $(LIBS_GL) $(LIBS_DL) $(LIBS_XML) $(LIBS_GLIB) $(LIBS_QTADS) $(LIBS_QTWIDGETS) $(LIBS_QTSVG) $(LIBS_ZLIB)
$(INSTALLDIR)/radiant.$(EXE): CPPFLAGS_EXTRA := $(CPPFLAGS_GL) $(CPPFLAGS_DL) $(CPPFLAGS_XML) $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) $(CPPFLAGS_QTSVG) $(CPPFLAGS_QTADS) -Ilibs -Iinclude
$(INSTALLDIR)/radiant.$(EXE): \
	$(OBJDIR)/radiant/autosave.o \
	$(OBJDIR)/radiant/brushmanip.o \
	$(OBJDIR)/radiant/brushmodule.o \
	$(OBJDIR)/radiant/brushnode.o \
	$(OBJDIR)/radiant/brush.o \
	$(OBJDIR)/radiant/brush_primit.o \
	$(OBJDIR)/radiant/brushtokens.o \
	$(OBJDIR)/radiant/brushxml.o \
	$(OBJDIR)/radiant/build.o \
	$(OBJDIR)/radiant/camwindow.o \
	$(OBJDIR)/radiant/clippertool.o \
	$(OBJDIR)/radiant/colors.o \
	$(OBJDIR)/radiant/commands.o \
	$(OBJDIR)/radiant/console.o \
	$(OBJDIR)/radiant/csg.o \
	$(OBJDIR)/radiant/dialog.o \
	$(OBJDIR)/radiant/eclass_def.o \
	$(OBJDIR)/radiant/eclass_doom3.o \
	$(OBJDIR)/radiant/eclass_fgd.o \
	$(OBJDIR)/radiant/eclass.o \
	$(OBJDIR)/radiant/eclass_xml.o \
	$(OBJDIR)/radiant/entityinspector.o \
	$(OBJDIR)/radiant/entitylist.o \
	$(OBJDIR)/radiant/entity.o \
	$(OBJDIR)/radiant/environment.o \
	$(OBJDIR)/radiant/error.o \
	$(OBJDIR)/radiant/feedback.o \
	$(OBJDIR)/radiant/filetypes.o \
	$(OBJDIR)/radiant/filterbar.o \
	$(OBJDIR)/radiant/filters.o \
	$(OBJDIR)/radiant/findtexturedialog.o \
	$(OBJDIR)/radiant/glwidget.o \
	$(OBJDIR)/radiant/grid.o \
	$(OBJDIR)/radiant/groupdialog.o \
	$(OBJDIR)/radiant/gtkdlgs.o \
	$(OBJDIR)/radiant/gtkmisc.o \
	$(OBJDIR)/radiant/help.o \
	$(OBJDIR)/radiant/image.o \
	$(OBJDIR)/radiant/layerswindow.o \
	$(OBJDIR)/radiant/mainframe.o \
	$(OBJDIR)/radiant/main.o \
	$(OBJDIR)/radiant/map.o \
	$(OBJDIR)/radiant/modelwindow.o \
	$(OBJDIR)/radiant/mru.o \
	$(OBJDIR)/radiant/nullmodel.o \
	$(OBJDIR)/radiant/parse.o \
	$(OBJDIR)/radiant/patchdialog.o \
	$(OBJDIR)/radiant/patchmanip.o \
	$(OBJDIR)/radiant/patchmodule.o \
	$(OBJDIR)/radiant/patch.o \
	$(OBJDIR)/radiant/pluginapi.o \
	$(OBJDIR)/radiant/pluginmanager.o \
	$(OBJDIR)/radiant/pluginmenu.o \
	$(OBJDIR)/radiant/plugin.o \
	$(OBJDIR)/radiant/plugintoolbar.o \
	$(OBJDIR)/radiant/points.o \
	$(OBJDIR)/radiant/preferencedictionary.o \
	$(OBJDIR)/radiant/preferences.o \
	$(OBJDIR)/radiant/qe3.o \
	$(OBJDIR)/radiant/qgl.o \
	$(OBJDIR)/radiant/referencecache.o \
	$(OBJDIR)/radiant/renderer.o \
	$(OBJDIR)/radiant/renderstate.o \
	$(OBJDIR)/radiant/scenegraph.o \
	$(OBJDIR)/radiant/selection.o \
	$(OBJDIR)/radiant/selection_mtor_clip.o \
	$(OBJDIR)/radiant/selection_mtor_drag.o \
	$(OBJDIR)/radiant/selection_mtor_rotate.o \
	$(OBJDIR)/radiant/selection_mtor_scale.o \
	$(OBJDIR)/radiant/selection_mtor_skew.o \
	$(OBJDIR)/radiant/selection_mtor_translate.o \
	$(OBJDIR)/radiant/selection_mtor_uv.o \
	$(OBJDIR)/radiant/select.o \
	$(OBJDIR)/radiant/server.o \
	$(OBJDIR)/radiant/sockets.o \
	$(OBJDIR)/radiant/stacktrace.o \
	$(OBJDIR)/radiant/surfacedialog.o \
	$(OBJDIR)/radiant/texmanip.o \
	$(OBJDIR)/radiant/textures.o \
	$(OBJDIR)/radiant/texwindow.o \
	$(OBJDIR)/radiant/theme.o \
	$(OBJDIR)/radiant/tools.o \
	$(OBJDIR)/radiant/treemodel.o \
	$(OBJDIR)/radiant/undo.o \
	$(OBJDIR)/radiant/url.o \
	$(OBJDIR)/radiant/view.o \
	$(OBJDIR)/radiant/watchbsp.o \
	$(OBJDIR)/radiant/winding.o \
	$(OBJDIR)/radiant/windowobservers.o \
	$(OBJDIR)/radiant/xmlstuff.o \
	$(OBJDIR)/radiant/xywindow.o \
	$(OBJDIR)/libcommandlib.$(A) \
	$(OBJDIR)/libgtkutil.$(A) \
	$(OBJDIR)/libl_net.$(A) \
	$(OBJDIR)/libquickhull.$(A) \
	$(OBJDIR)/libxmllib.$(A) \
	$(if $(findstring Win32,$(OS)),$(OBJDIR)/icons/radiant.o,) \

$(OBJDIR)/libfilematch.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libfilematch.$(A): \
	$(OBJDIR)/libs/filematch.o \

$(OBJDIR)/libcommandlib.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libcommandlib.$(A): \
	$(OBJDIR)/libs/commandlib.o \

$(OBJDIR)/libgtkutil.$(A): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(OBJDIR)/libgtkutil.$(A): \
	$(OBJDIR)/libs/gtkutil/accelerator.o \
	$(OBJDIR)/libs/gtkutil/clipboard.o \
	$(OBJDIR)/libs/gtkutil/dialog.o \
	$(OBJDIR)/libs/gtkutil/entry.o \
	$(OBJDIR)/libs/gtkutil/filechooser.o \
	$(OBJDIR)/libs/gtkutil/glfont.o \
	$(OBJDIR)/libs/gtkutil/glwidget.o \
	$(OBJDIR)/libs/gtkutil/guisettings.o \
	$(OBJDIR)/libs/gtkutil/idledraw.o \
	$(OBJDIR)/libs/gtkutil/image.o \
	$(OBJDIR)/libs/gtkutil/menu.o \
	$(OBJDIR)/libs/gtkutil/messagebox.o \
	$(OBJDIR)/libs/gtkutil/nonmodal.o \
	$(OBJDIR)/libs/gtkutil/toolbar.o \
	$(OBJDIR)/libs/gtkutil/widget.o \
	$(OBJDIR)/libs/gtkutil/xorrectangle.o \

$(OBJDIR)/libxmllib.$(A): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) $(CPPFLAGS_GLIB) -Ilibs -Iinclude
$(OBJDIR)/libxmllib.$(A): \
	$(OBJDIR)/libs/xml/ixml.o \
	$(OBJDIR)/libs/xml/xmlelement.o \
	$(OBJDIR)/libs/xml/xmlparser.o \
	$(OBJDIR)/libs/xml/xmltextags.o \
	$(OBJDIR)/libs/xml/xmlwriter.o \

$(OBJDIR)/libquickhull.$(A): CPPFLAGS_EXTRA := -Ilibs
$(OBJDIR)/libquickhull.$(A): \
	$(OBJDIR)/libs/quickhull/QuickHull.o \

$(INSTALLDIR)/modules/archivezip.$(DLL): LIBS_EXTRA := $(LIBS_ZLIB)
$(INSTALLDIR)/modules/archivezip.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_ZLIB) -Ilibs -Iinclude
$(INSTALLDIR)/modules/archivezip.$(DLL): \
	$(OBJDIR)/plugins/archivezip/archive.o \
	$(OBJDIR)/plugins/archivezip/pkzip.o \
	$(OBJDIR)/plugins/archivezip/plugin.o \
	$(OBJDIR)/plugins/archivezip/zlibstream.o \

$(INSTALLDIR)/modules/archivewad.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude
$(INSTALLDIR)/modules/archivewad.$(DLL): \
	$(OBJDIR)/plugins/archivewad/archive.o \
	$(OBJDIR)/plugins/archivewad/plugin.o \
	$(OBJDIR)/plugins/archivewad/wad.o \

$(INSTALLDIR)/modules/archivepak.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude
$(INSTALLDIR)/modules/archivepak.$(DLL): \
	$(OBJDIR)/plugins/archivepak/archive.o \
	$(OBJDIR)/plugins/archivepak/pak.o \
	$(OBJDIR)/plugins/archivepak/plugin.o \

$(INSTALLDIR)/modules/entity.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude $(CPPFLAGS_QTGUI)
$(INSTALLDIR)/modules/entity.$(DLL): \
	$(OBJDIR)/plugins/entity/angle.o \
	$(OBJDIR)/plugins/entity/angles.o \
	$(OBJDIR)/plugins/entity/colour.o \
	$(OBJDIR)/plugins/entity/doom3group.o \
	$(OBJDIR)/plugins/entity/eclassmodel.o \
	$(OBJDIR)/plugins/entity/entity.o \
	$(OBJDIR)/plugins/entity/filters.o \
	$(OBJDIR)/plugins/entity/generic.o \
	$(OBJDIR)/plugins/entity/group.o \
	$(OBJDIR)/plugins/entity/light.o \
	$(OBJDIR)/plugins/entity/miscmodel.o \
	$(OBJDIR)/plugins/entity/model.o \
	$(OBJDIR)/plugins/entity/modelskinkey.o \
	$(OBJDIR)/plugins/entity/namedentity.o \
	$(OBJDIR)/plugins/entity/origin.o \
	$(OBJDIR)/plugins/entity/plugin.o \
	$(OBJDIR)/plugins/entity/rotation.o \
	$(OBJDIR)/plugins/entity/scale.o \
	$(OBJDIR)/plugins/entity/skincache.o \
	$(OBJDIR)/plugins/entity/targetable.o \

$(INSTALLDIR)/modules/image.$(DLL): LIBS_EXTRA := $(LIBS_JPEG)
$(INSTALLDIR)/modules/image.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_JPEG) -Ilibs -Iinclude
$(INSTALLDIR)/modules/image.$(DLL): \
	$(OBJDIR)/plugins/image/bmp.o \
	$(OBJDIR)/plugins/image/crn.o \
	$(OBJDIR)/plugins/image/dds.o \
	$(OBJDIR)/plugins/image/image.o \
	$(OBJDIR)/plugins/image/jpeg.o \
	$(OBJDIR)/plugins/image/ktx.o \
	$(OBJDIR)/plugins/image/pcx.o \
	$(OBJDIR)/plugins/image/tga.o \
	$(OBJDIR)/plugins/image/webp.o \
	$(OBJDIR)/libcrnlib.$(A) \
	$(OBJDIR)/libddslib.$(A) \
	$(OBJDIR)/libetclib.$(A) \
	$(OBJDIR)/libwebplib.$(A) \

$(INSTALLDIR)/modules/imageq2.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude
$(INSTALLDIR)/modules/imageq2.$(DLL): \
	$(OBJDIR)/plugins/imageq2/imageq2.o \
	$(OBJDIR)/plugins/imageq2/wal32.o \
	$(OBJDIR)/plugins/imageq2/wal.o \

$(INSTALLDIR)/modules/imagehl.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude
$(INSTALLDIR)/modules/imagehl.$(DLL): \
	$(OBJDIR)/plugins/imagehl/hlw.o \
	$(OBJDIR)/plugins/imagehl/imagehl.o \
	$(OBJDIR)/plugins/imagehl/mip.o \
	$(OBJDIR)/plugins/imagehl/sprite.o \

$(INSTALLDIR)/modules/imagepng.$(DLL): LIBS_EXTRA := $(LIBS_PNG)
$(INSTALLDIR)/modules/imagepng.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_PNG) -Ilibs -Iinclude
$(INSTALLDIR)/modules/imagepng.$(DLL): \
	$(OBJDIR)/plugins/imagepng/plugin.o \

$(INSTALLDIR)/modules/mapq3.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude
$(INSTALLDIR)/modules/mapq3.$(DLL): \
	$(OBJDIR)/plugins/mapq3/parse.o \
	$(OBJDIR)/plugins/mapq3/plugin.o \
	$(OBJDIR)/plugins/mapq3/write.o \

$(INSTALLDIR)/modules/mapxml.$(DLL): LIBS_EXTRA := $(LIBS_XML) $(LIBS_GLIB)
$(INSTALLDIR)/modules/mapxml.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) $(CPPFLAGS_GLIB) -Ilibs -Iinclude
$(INSTALLDIR)/modules/mapxml.$(DLL): \
	$(OBJDIR)/plugins/mapxml/plugin.o \
	$(OBJDIR)/plugins/mapxml/xmlparse.o \
	$(OBJDIR)/plugins/mapxml/xmlwrite.o \

ifneq ($(OS),Win32)
ifeq ($(ASSIMP_INTERNAL),yes)
$(INSTALLDIR)/modules/assmodel.$(DLL): LDFLAGS_EXTRA := -Wl,-rpath '-Wl,$$ORIGIN/..'
endif
endif
$(INSTALLDIR)/modules/assmodel.$(DLL): LIBS_EXTRA := $(LIBS_ASSIMP)
$(INSTALLDIR)/modules/assmodel.$(DLL): CPPFLAGS_EXTRA := -Ilibs -Iinclude $(CPPFLAGS_ASSIMP) $(CPPFLAGS_QTGUI)
$(INSTALLDIR)/modules/assmodel.$(DLL): \
	$(OBJDIR)/plugins/assmodel/mdlimage.o \
	$(OBJDIR)/plugins/assmodel/model.o \
	$(OBJDIR)/plugins/assmodel/plugin.o \
	| $(if $(findstring yes,$(ASSIMP_INTERNAL)),$(INSTALLDIR)/libassimp_.$(DLL),) \

$(INSTALLDIR)/modules/shaders.$(DLL): LIBS_EXTRA := $(LIBS_GLIB)
$(INSTALLDIR)/modules/shaders.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) -Ilibs -Iinclude
$(INSTALLDIR)/modules/shaders.$(DLL): \
	$(OBJDIR)/plugins/shaders/plugin.o \
	$(OBJDIR)/plugins/shaders/shaders.o \
	$(OBJDIR)/libcommandlib.$(A) \

$(INSTALLDIR)/modules/vfspk3.$(DLL): LIBS_EXTRA := $(LIBS_GLIB)
$(INSTALLDIR)/modules/vfspk3.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) -Ilibs -Iinclude
$(INSTALLDIR)/modules/vfspk3.$(DLL): \
	$(OBJDIR)/plugins/vfspk3/archive.o \
	$(OBJDIR)/plugins/vfspk3/vfs.o \
	$(OBJDIR)/plugins/vfspk3/vfspk3.o \
	$(OBJDIR)/libfilematch.$(A) \

$(INSTALLDIR)/plugins/bobtoolz.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/bobtoolz.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/bobtoolz.$(DLL): \
	$(OBJDIR)/contrib/bobtoolz/bobToolz-GTK.o \
	$(OBJDIR)/contrib/bobtoolz/bsploader.o \
	$(OBJDIR)/contrib/bobtoolz/cportals.o \
	$(OBJDIR)/contrib/bobtoolz/DBobView.o \
	$(OBJDIR)/contrib/bobtoolz/DBrush.o \
	$(OBJDIR)/contrib/bobtoolz/DEntity.o \
	$(OBJDIR)/contrib/bobtoolz/DEPair.o \
	$(OBJDIR)/contrib/bobtoolz/dialogs/dialogs-gtk.o \
	$(OBJDIR)/contrib/bobtoolz/DMap.o \
	$(OBJDIR)/contrib/bobtoolz/DPatch.o \
	$(OBJDIR)/contrib/bobtoolz/DPlane.o \
	$(OBJDIR)/contrib/bobtoolz/DPoint.o \
	$(OBJDIR)/contrib/bobtoolz/DShape.o \
	$(OBJDIR)/contrib/bobtoolz/DTrainDrawer.o \
	$(OBJDIR)/contrib/bobtoolz/DTreePlanter.o \
	$(OBJDIR)/contrib/bobtoolz/DVisDrawer.o \
	$(OBJDIR)/contrib/bobtoolz/DWinding.o \
	$(OBJDIR)/contrib/bobtoolz/funchandlers-GTK.o \
	$(OBJDIR)/contrib/bobtoolz/lists.o \
	$(OBJDIR)/contrib/bobtoolz/misc.o \
	$(OBJDIR)/contrib/bobtoolz/ScriptParser.o \
	$(OBJDIR)/contrib/bobtoolz/shapes.o \
	$(OBJDIR)/contrib/bobtoolz/visfind.o \
	$(OBJDIR)/libcommandlib.$(A) \
	$(OBJDIR)/libmathlib.$(A) \

$(INSTALLDIR)/plugins/brushexport.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/brushexport.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/brushexport.$(DLL): \
	$(OBJDIR)/contrib/brushexport/callbacks.o \
	$(OBJDIR)/contrib/brushexport/export.o \
	$(OBJDIR)/contrib/brushexport/interface.o \
	$(OBJDIR)/contrib/brushexport/plugin.o \

$(INSTALLDIR)/plugins/prtview.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/prtview.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/prtview.$(DLL): \
	$(OBJDIR)/contrib/prtview/AboutDialog.o \
	$(OBJDIR)/contrib/prtview/ConfigDialog.o \
	$(OBJDIR)/contrib/prtview/LoadPortalFileDialog.o \
	$(OBJDIR)/contrib/prtview/portals.o \
	$(OBJDIR)/contrib/prtview/prtview.o \

$(INSTALLDIR)/plugins/shaderplug.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS) $(LIBS_XML)
$(INSTALLDIR)/plugins/shaderplug.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) $(CPPFLAGS_XML) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/shaderplug.$(DLL): \
	$(OBJDIR)/contrib/shaderplug/shaderplug.o \
	$(OBJDIR)/libxmllib.$(A) \

$(INSTALLDIR)/plugins/sunplug.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/sunplug.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/sunplug.$(DLL): \
	$(OBJDIR)/contrib/sunplug/sunplug.o \

$(INSTALLDIR)/plugins/terrain_generator.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/terrain_generator.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/terrain_generator.$(DLL): \
	$(OBJDIR)/contrib/terrain_generator/terrain_generator.o \
	$(OBJDIR)/contrib/terrain_generator/noise.o \
	$(OBJDIR)/contrib/terrain_generator/terrain_engine.o \
	$(OBJDIR)/contrib/terrain_generator/brush_builder.o \

$(INSTALLDIR)/qdata3.$(EXE): LIBS_EXTRA := $(LIBS_XML)
$(INSTALLDIR)/qdata3.$(EXE): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) -Itools/quake2/common -Ilibs -Iinclude -Wno-format-overflow
$(INSTALLDIR)/qdata3.$(EXE): \
	$(OBJDIR)/tools/quake2/common/bspfile.o \
	$(OBJDIR)/tools/quake2/common/cmdlib.o \
	$(OBJDIR)/tools/quake2/common/inout.o \
	$(OBJDIR)/tools/quake2/common/l3dslib.o \
	$(OBJDIR)/tools/quake2/common/lbmlib.o \
	$(OBJDIR)/tools/quake2/common/mathlib.o \
	$(OBJDIR)/tools/quake2/common/md4.o \
	$(OBJDIR)/tools/quake2/common/path_init.o \
	$(OBJDIR)/tools/quake2/common/polylib.o \
	$(OBJDIR)/tools/quake2/common/scriplib.o \
	$(OBJDIR)/tools/quake2/common/threads.o \
	$(OBJDIR)/tools/quake2/common/trilib.o \
	$(OBJDIR)/tools/quake2/qdata/images.o \
	$(OBJDIR)/tools/quake2/qdata/models.o \
	$(OBJDIR)/tools/quake2/qdata/qdata.o \
	$(OBJDIR)/tools/quake2/qdata/sprites.o \
	$(OBJDIR)/tools/quake2/qdata/tables.o \
	$(OBJDIR)/tools/quake2/qdata/video.o \
	$(OBJDIR)/libl_net.$(A) \
	$(if $(findstring Win32,$(OS)),$(OBJDIR)/icons/qdata3.o,) \

$(INSTALLDIR)/q2map.$(EXE): LIBS_EXTRA := $(LIBS_XML)
$(INSTALLDIR)/q2map.$(EXE): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) -Itools/quake2/common -Ilibs -Iinclude -Wno-format-overflow
$(INSTALLDIR)/q2map.$(EXE): \
	$(OBJDIR)/tools/quake2/common/bspfile.o \
	$(OBJDIR)/tools/quake2/common/cmdlib.o \
	$(OBJDIR)/tools/quake2/common/inout.o \
	$(OBJDIR)/tools/quake2/common/l3dslib.o \
	$(OBJDIR)/tools/quake2/common/lbmlib.o \
	$(OBJDIR)/tools/quake2/common/mathlib.o \
	$(OBJDIR)/tools/quake2/common/md4.o \
	$(OBJDIR)/tools/quake2/common/path_init.o \
	$(OBJDIR)/tools/quake2/common/polylib.o \
	$(OBJDIR)/tools/quake2/common/scriplib.o \
	$(OBJDIR)/tools/quake2/common/threads.o \
	$(OBJDIR)/tools/quake2/common/trilib.o \
	$(OBJDIR)/tools/quake2/q2map/brushbsp.o \
	$(OBJDIR)/tools/quake2/q2map/csg.o \
	$(OBJDIR)/tools/quake2/q2map/faces.o \
	$(OBJDIR)/tools/quake2/q2map/flow.o \
	$(OBJDIR)/tools/quake2/q2map/glfile.o \
	$(OBJDIR)/tools/quake2/q2map/leakfile.o \
	$(OBJDIR)/tools/quake2/q2map/lightmap.o \
	$(OBJDIR)/tools/quake2/q2map/main.o \
	$(OBJDIR)/tools/quake2/q2map/map.o \
	$(OBJDIR)/tools/quake2/q2map/nodraw.o \
	$(OBJDIR)/tools/quake2/q2map/patches.o \
	$(OBJDIR)/tools/quake2/q2map/portals.o \
	$(OBJDIR)/tools/quake2/q2map/prtfile.o \
	$(OBJDIR)/tools/quake2/q2map/qbsp.o \
	$(OBJDIR)/tools/quake2/q2map/qrad.o \
	$(OBJDIR)/tools/quake2/q2map/qvis.o \
	$(OBJDIR)/tools/quake2/q2map/textures.o \
	$(OBJDIR)/tools/quake2/q2map/trace.o \
	$(OBJDIR)/tools/quake2/q2map/tree.o \
	$(OBJDIR)/tools/quake2/q2map/writebsp.o \
	$(OBJDIR)/libl_net.$(A) \
	$(if $(findstring Win32,$(OS)),$(OBJDIR)/icons/q2map.o,) \

$(INSTALLDIR)/plugins/ufoaiplug.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/ufoaiplug.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/ufoaiplug.$(DLL): \
	$(OBJDIR)/contrib/ufoaiplug/ufoai_filters.o \
	$(OBJDIR)/contrib/ufoaiplug/ufoai_gtk.o \
	$(OBJDIR)/contrib/ufoaiplug/ufoai_level.o \
	$(OBJDIR)/contrib/ufoaiplug/ufoai.o \

$(INSTALLDIR)/plugins/meshtex.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/meshtex.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/meshtex.$(DLL): \
	$(OBJDIR)/contrib/meshtex/GeneralFunctionDialog.o \
	$(OBJDIR)/contrib/meshtex/GenericDialog.o \
	$(OBJDIR)/contrib/meshtex/GenericMainMenu.o \
	$(OBJDIR)/contrib/meshtex/GenericPluginUI.o \
	$(OBJDIR)/contrib/meshtex/GetInfoDialog.o \
	$(OBJDIR)/contrib/meshtex/MainMenu.o \
	$(OBJDIR)/contrib/meshtex/MeshEntity.o \
	$(OBJDIR)/contrib/meshtex/MeshVisitor.o \
	$(OBJDIR)/contrib/meshtex/PluginModule.o \
	$(OBJDIR)/contrib/meshtex/PluginRegistration.o \
	$(OBJDIR)/contrib/meshtex/PluginUI.o \
	$(OBJDIR)/contrib/meshtex/RefCounted.o \
	$(OBJDIR)/contrib/meshtex/SetScaleDialog.o \

$(INSTALLDIR)/plugins/bkgrnd2d.$(DLL): LIBS_EXTRA := $(LIBS_GLIB) $(LIBS_QTWIDGETS)
$(INSTALLDIR)/plugins/bkgrnd2d.$(DLL): CPPFLAGS_EXTRA := $(CPPFLAGS_GLIB) $(CPPFLAGS_QTWIDGETS) -Ilibs -Iinclude
$(INSTALLDIR)/plugins/bkgrnd2d.$(DLL): \
	$(OBJDIR)/contrib/bkgrnd2d/bkgrnd2d.o \
	$(OBJDIR)/contrib/bkgrnd2d/dialog.o \
	$(OBJDIR)/contrib/bkgrnd2d/plugin.o \

$(INSTALLDIR)/h2data.$(EXE): LIBS_EXTRA := $(LIBS_XML)
$(INSTALLDIR)/h2data.$(EXE): CPPFLAGS_EXTRA := $(CPPFLAGS_XML) -Wno-format-overflow \
	-Itools/quake2/qdata_heretic2/common -Itools/quake2/qdata_heretic2/qcommon -Itools/quake2/qdata_heretic2 -Itools/quake2/common -Ilibs -Iinclude
$(INSTALLDIR)/h2data.$(EXE): \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/bspfile.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/cmdlib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/inout.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/l3dslib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/lbmlib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/mathlib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/md4.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/path_init.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/qfiles.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/scriplib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/threads.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/token.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/common/trilib.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/qcommon/reference.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/qcommon/resourcemanager.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/qcommon/skeletons.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/animcomp.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/book.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/fmodels.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/images.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/jointed.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/models.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/pics.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/qdata.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/qd_skeletons.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/sprites.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/svdcmp.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/tables.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/tmix.o \
	$(OBJDIR)/tools/quake2/qdata_heretic2/video.o \
	$(OBJDIR)/libl_net.$(A) \
	$(if $(findstring Win32,$(OS)),$(OBJDIR)/icons/h2data.o,) \

$(INSTALLDIR)/mbspc.$(EXE): CPPFLAGS_EXTRA := -Wstrict-prototypes -Wno-format-overflow -DNDEBUG -DBSPC -DBSPCINCLUDE -Ilibs
$(INSTALLDIR)/mbspc.$(EXE): \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_bspq3.o \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_cluster.o \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_move.o \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_optimize.o \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_reach.o \
	$(OBJDIR)/tools/mbspc/botlib/be_aas_sample.o \
	$(OBJDIR)/tools/mbspc/botlib/l_libvar.o \
	$(OBJDIR)/tools/mbspc/botlib/l_precomp.o \
	$(OBJDIR)/tools/mbspc/botlib/l_script.o \
	$(OBJDIR)/tools/mbspc/botlib/l_struct.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_areamerging.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_cfg.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_create.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_edgemelting.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_facemerging.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_file.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_gsubdiv.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_map.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_prunenodes.o \
	$(OBJDIR)/tools/mbspc/mbspc/aas_store.o \
	$(OBJDIR)/tools/mbspc/mbspc/be_aas_bspc.o \
	$(OBJDIR)/tools/mbspc/mbspc/brushbsp.o \
	$(OBJDIR)/tools/mbspc/mbspc/bspc.o \
	$(OBJDIR)/tools/mbspc/mbspc/csg.o \
	$(OBJDIR)/tools/mbspc/mbspc/faces.o \
	$(OBJDIR)/tools/mbspc/mbspc/glfile.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_ent.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_hl.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_q1.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_q2.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_q3.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_bsp_sin.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_cmd.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_log.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_math.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_mem.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_poly.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_qfiles.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_threads.o \
	$(OBJDIR)/tools/mbspc/mbspc/l_utils.o \
	$(OBJDIR)/tools/mbspc/mbspc/leakfile.o \
	$(OBJDIR)/tools/mbspc/mbspc/map.o \
	$(OBJDIR)/tools/mbspc/mbspc/map_hl.o \
	$(OBJDIR)/tools/mbspc/mbspc/map_q1.o \
	$(OBJDIR)/tools/mbspc/mbspc/map_q2.o \
	$(OBJDIR)/tools/mbspc/mbspc/map_q3.o \
	$(OBJDIR)/tools/mbspc/mbspc/map_sin.o \
	$(OBJDIR)/tools/mbspc/mbspc/nodraw.o \
	$(OBJDIR)/tools/mbspc/mbspc/portals.o \
	$(OBJDIR)/tools/mbspc/mbspc/prtfile.o \
	$(OBJDIR)/tools/mbspc/mbspc/textures.o \
	$(OBJDIR)/tools/mbspc/mbspc/tree.o \
	$(OBJDIR)/tools/mbspc/mbspc/writebsp.o \
	$(OBJDIR)/tools/mbspc/qcommon/cm_load.o \
	$(OBJDIR)/tools/mbspc/qcommon/cm_patch.o \
	$(OBJDIR)/tools/mbspc/qcommon/cm_test.o \
	$(OBJDIR)/tools/mbspc/qcommon/cm_trace.o \
	$(OBJDIR)/tools/mbspc/qcommon/md4.o \
	$(OBJDIR)/tools/mbspc/qcommon/unzip.o \

.PHONY: install-data
install-data: binaries
ifeq ($(INSTALL_DATA),yes)
	GIT="$(GIT)" SVN="$(SVN)" WGET="$(WGET)" RM_R="$(RM_R)" MV="$(MV)" UNZIPPER="$(UNZIPPER)" ECHO="$(ECHO)" SH="$(SH)" CP="$(CP)" CP_R="$(CP_R)"
	$(ECHO) $(RADIANT_MINOR_VERSION) > $(INSTALLDIR)/RADIANT_MINOR
	$(ECHO) $(RADIANT_MAJOR_VERSION) > $(INSTALLDIR)/RADIANT_MAJOR
	$(CP_R) setup/data/tools/* $(INSTALLDIR)/
	$(MKDIR) $(INSTALLDIR)/docs
	$(CP_R) docs/* $(INSTALLDIR)/docs/
endif

.PHONY: install-dll
ifeq ($(OS),Win32)
install-dll: binaries
ifeq ($(INSTALL_DLLS),yes)
	MKDIR="$(MKDIR)" CP="$(CP)" CAT="$(CAT)" GTKDIR="$(GTKDIR)" WHICHDLL="$(WHICHDLL)" INSTALLDIR="$(INSTALLDIR)" $(SH) $(DLLINSTALL)
endif
else
install-dll: binaries
	@$(ECHO) No DLL inclusion implemented for this target.
endif

# release building... NOT for general users
# these may use tools not in the list that is checked by the build system
release-src: BUILD_DATE := $(shell date +%Y%m%d)
release-src: INSTALLDIR := netradiant-$(RADIANT_VERSION_NUMBER)-$(BUILD_DATE)
release-src:
	$(GIT) archive --format=tar --prefix=$(INSTALLDIR)/ HEAD | bzip2 > ../$(INSTALLDIR).tar.bz2

release-win32: BUILD_DATE := $(shell date +%Y%m%d)
release-win32: INSTALLDIR := netradiant-$(RADIANT_VERSION_NUMBER)-$(BUILD_DATE)
release-win32:
	$(MAKE) all INSTALLDIR=$(INSTALLDIR) MAKEFILE_CONF=cross-Makefile.conf RADIANT_ABOUTMSG="Official release build" BUILD=release
	7za a -sfx../../../../../../../../../../$(HOME)/7z.sfx ../$(INSTALLDIR)-win32-7z.exe $(INSTALLDIR)/
	chmod 644 ../$(INSTALLDIR)-win32-7z.exe # 7zip is evil
	$(MAKE) clean INSTALLDIR=$(INSTALLDIR) MAKEFILE_CONF=cross-Makefile.conf RADIANT_ABOUTMSG="Official release build" BUILD=release

release-all:
	$(GIT) clean -xdf
	$(MAKE) release-src
	$(MAKE) release-win32

# load dependency files
#-include $(shell find . -name \*.d)
-include $(shell $(FIND) $(OBJDIR) -name \*.d)
