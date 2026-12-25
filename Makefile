# 季音 频谱 (JiyinViz)
# 目标：iOS 15.0–17.3.1 全系列机型，arm64 + arm64e
#
# 打包：
#   make clean package THEOS_PACKAGE_SCHEME=rootless THEOS_PACKAGE_DEBUG=0
#   make clean package THEOS_PACKAGE_SCHEME=roothide THEOS_PACKAGE_DEBUG=0

TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = JiyinViz
JiyinViz_FILES = src/JVModel.c src/JVVertex.c \
                 Audio/JVAudio.m \
                 Render/JVShaders.m Render/JVVizView.m \
                 UI/JVOverlay.m UI/JVPanel.m UI/JVBadgeView.m \
                 UI/JVOverlayWindow.m UI/JVTapWatcher.m \
                 Support/JVPrefs.m Support/JVEntry.m \
                 Support/fishhook.c

# 头文件搜索路径：把工程根、src、Support 都加进去，
# 这样 #include "fishhook.h" 和 #import "JVModel.h" 都能解析
JiyinViz_CFLAGS = -fobjc-arc -O2 \
                  -I$(THEOS_PROJECT_DIR) \
                  -I$(THEOS_PROJECT_DIR)/src \
                  -I$(THEOS_PROJECT_DIR)/Support \
                  -Wno-deprecated-declarations \
                  -Wno-nullability-completeness \
                  -Wno-unused-parameter

JiyinViz_FRAMEWORKS = UIKit Foundation QuartzCore OpenGLES AVFoundation \
                      AudioToolbox Accelerate CoreMedia

# 不链接 substrate 的 hook API（只用 fishhook + objc runtime）；
# 包本身保留 mobilesubstrate 依赖，由 CydiaSubstrate 按 plist 加载。
JiyinViz_LIBRARIES =

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 Aweme 2>/dev/null || true"