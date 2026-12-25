## Makefile.am -- Process this file with automake to produce Makefile.in
## Copyright (C) 2007 Peng Wu
##
## This program is free software; you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation; either version 2, or (at your option)
## any later version.
##
## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with this program; if not, write to the Free Software
## Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.

AM_CPPFLAGS             = -I$(top_srcdir)/src/include \
			  -I$(top_srcdir)/src/storage \
			  -I$(top_srcdir)/src/lookup \
                          -DSCIM_ICONDIR=\"@SCIM_ICONDIR@\" \
                          -DNOVEL_PINYIN_LOCALEDIR=\"$(localedir)\" \
                          -DNOVEL_PINYIN_DATADIR=\"@NOVEL_PINYIN_DATADIR@\" \
                          -DNOVEL_PINYIN_ICON_FILE=\"@SCIM_ICONDIR@/novel-pinyin.png\" \
			  @GLIB2_CFLAGS@

noinst_PROGRAMS          = 

noinst_HEADERS 		 = novel_special_table.h \
			   novel_pinyin_imengine_config_keys.h \
			   novel_pinyin_private.h \
			   novel_pinyin_global.h \
			   novel_native_lookup_table.h \
			   novel_pinyin_imengine.h

if SCIM_BUILD_SETUP
SETUP_MODULE = novel-pinyin-imengine-setup.la
endif

setupmoduledir           = @SCIM_MODULEDIR@/SetupUI
setupmodule_LTLIBRARIES  = $(SETUP_MODULE)

novel_pinyin_imengine_setup_la_SOURCES = novel_pinyin_imengine_setup.cpp

novel_pinyin_imengine_setup_la_CFLAGS  = @SCIM_GTKUTILS_CFLAGS@ @SCIM_CFLAGS@

novel_pinyin_imengine_setup_la_CXXFLAGS= @SCIM_GTKUTILS_CFLAGS@ @SCIM_CFLAGS@

novel_pinyin_imengine_setup_la_LDFLAGS = -avoid-version \
					-module \
					@LIBTOOL_EXPORT_OPTIONS@

novel_pinyin_imengine_setup_la_LIBADD = @SCIM_GTKUTILS_LIBS@ @SCIM_LIBS@ @LTLIBINTL@

moduledir               = @SCIM_MODULEDIR@/IMEngine
module_LTLIBRARIES      = novel_pinyin.la

noinst_LTLIBRARIES        = libnovel_pinyin.la

libnovel_pinyin_la_SOURCES = novel_special_table.cpp \
                                novel_pinyin_global.cpp \
                                novel_native_lookup_table.cpp 

libnovel_pinyin_la_CFLAGS   = @SCIM_CFLAGS@
libnovel_pinyin_la_CXXFLAGS = @SCIM_CFLAGS@


novel_pinyin_la_SOURCES    = novel_pinyin_imengine.cpp

novel_pinyin_la_CFLAGS        = @SCIM_CFLAGS@
novel_pinyin_la_CXXFLAGS      = @SCIM_CFLAGS@

novel_pinyin_la_LDFLAGS       = -avoid-version \
				-module \
				@LIBTOOL_EXPORT_OPTIONS@

novel_pinyin_la_LIBADD        = libnovel_pinyin.la \
				../../src/storage/libstorage.la \
				../../src/lookup/liblookup.la \
				@SCIM_LIBS@ @GLIB2_LIBS@ @DB_LIBS@ @LTLIBINTL@

# SCIM loads modules with dlopen(3); the libtool archives are not needed.
install-data-hook:
	rm -f $(DESTDIR)$(moduledir)/novel_pinyin.la
	rm -f $(DESTDIR)$(setupmoduledir)/novel-pinyin-imengine-setup.la

uninstall-hook:
	rm -f $(DESTDIR)$(moduledir)/novel_pinyin.so
	rm -f $(DESTDIR)$(setupmoduledir)/novel-pinyin-imengine-setup.so

