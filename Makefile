TARGET = iphone:clang:16.5:15.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CAHighFPS

$(TWEAK_NAME)_FILES = Tweak.x
$(TWEAK_NAME)_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

before-package::
	find $(THEOS_STAGING_DIR) -type d -exec chmod g-s {} + -exec chmod 755 {} +

after-stage::
	find $(THEOS_STAGING_DIR) -name CAHighFPS.dylib -exec chmod 755 {} +
	find $(THEOS_STAGING_DIR) -name CAHighFPS.plist -exec chmod 644 {} +
