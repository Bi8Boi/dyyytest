#
#  DYins (v1.1.8) — Reconstructed Theos Project Makefile
#  Binary Install Name: @rpath/DYins.dylib
#  Architectures: arm64 + arm64e (iOS min 14.0.0, SDK 26.5.0)
#

TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e
INSTALL_TARGET_PROCESSES := Aweme

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := DYins

DYins_FILES := $(shell find src -type f \( -name '*.m' -o -name '*.mm' -o -name '*.xm' -o -name '*.c' \) | sort)
DYins_CCFLAGS := -std=gnu++17 -fobjc-arc -w -Os -fvisibility=hidden -IHeaders -Isrc
DYins_CFLAGS := -fobjc-arc -w -Os -fvisibility=hidden -IHeaders -Isrc -DDYINS_VERSION=@\"1.1.8\"
DYins_FRAMEWORKS := Foundation UIKit QuartzCore CoreGraphics ImageIO UniformTypeIdentifiers Security AVFoundation AVKit CoreMedia CoreText Photos PhotosUI AudioToolbox MediaToolbox MediaPlayer CoreMotion Accelerate CoreVideo CoreImage WebKit JavaScriptCore Vision SafariServices
DYins_LDFLAGS := -lc++ -lz -Wl,-dead_strip -Wl,-x
DYins_INSTALL_PATH := @rpath

export LOGOS_DEFAULT_GENERATOR := internal
export ERROR_ON_WARNINGS := 0

include $(THEOS_MAKE_PATH)/tweak.mk
