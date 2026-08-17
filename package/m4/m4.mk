################################################################################
#
# m4
#
################################################################################

M4_VERSION = 1.4.19
M4_SOURCE = m4-$(M4_VERSION).tar.xz
M4_SITE = $(BR2_GNU_MIRROR)/m4
M4_LICENSE = GPL-3.0+
M4_LICENSE_FILES = COPYING
HOST_M4_CONF_OPTS = --disable-static

# Fix gnulib _GL_ATTRIBUTE_NODISCARD for GCC 15/C23: use warn_unused_result
# instead of [[__nodiscard__]] which doesn't work in C mode with GCC 15
define HOST_M4_FIX_NODISCARD
	$(SED) 's/#if 201710L < __STDC_VERSION__/#if 0/' $(@D)/lib/config.h
endef
HOST_M4_POST_CONFIGURE_HOOKS = HOST_M4_FIX_NODISCARD

$(eval $(host-autotools-package))
