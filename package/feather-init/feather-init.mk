GBOS_INIT_VERSION = 1.0
GBOS_INIT_SITE = $(BR2_EXTERNAL_GBOS_PATH)/package/gbos-init
GBOS_INIT_SITE_METHOD = local
GBOS_INIT_LICENSE = MIT
GBOS_INIT_INSTALL_TARGET = YES

define GBOS_INIT_INSTALL_TARGET_CMDS
    $(INSTALL) -D -m 0755 $(@D)/S99feather-init $(TARGET_DIR)/etc/init.d/S99feather-init
endef

$(eval $(generic-package))
