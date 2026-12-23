TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = JiyinViz
JiyinViz_FILES = src/JVModel.c src/JVVertex.c \
                 Audio/JVAudio.m \
                 Render/JVShaders.m Render/JVVizView.m \
                 UI/JVOverlay.m UI/JVPanel.m \
                 Support/JVPrefs.m Support/JVEntry.m \
                 Support/fishhook.c
JiyinViz_CFLAGS = -fobjc-arc -O2 -I$(THEOS_PROJECT_DIR)/src \
                  -Wno-deprecated-declarations -Wno-nullability-completeness
JiyinViz_FRAMEWORKS = UIKit Foundation QuartzCore OpenGLES AVFoundation \
                      AudioToolbox Accelerate CoreMedia

include $(THEOS_MAKE_PATH)/tweak.mk