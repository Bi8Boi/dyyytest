#!/usr/bin/env bash
set -euo pipefail

SDK_PATH=$(xcrun --sdk iphoneos --show-sdk-path)
echo "Using iOS SDK: $SDK_PATH"

mkdir -p build/obj_arm64 build/obj_arm64e build/out

CXX_BASE_FLAGS=(
  -std=gnu++17
  -ObjC++
  -isysroot "$SDK_PATH"
  -miphoneos-version-min=14.0
  -fobjc-arc
  -fno-objc-arc-exceptions
  -fpermissive
  -fvisibility=hidden
  -Os
  -w
  -Wno-error
  -IHeaders
  -Isrc
  -DDYINS_VERSION=@\"1.1.8\"
)

FRAMEWORKS=(
  -framework Foundation
  -framework UIKit
  -framework QuartzCore
  -framework CoreGraphics
  -framework ImageIO
  -framework UniformTypeIdentifiers
  -framework Security
  -framework AVFoundation
  -framework AVKit
  -framework CoreMedia
  -framework CoreText
  -framework Photos
  -framework PhotosUI
  -framework AudioToolbox
  -framework MediaToolbox
  -framework MediaPlayer
  -framework CoreMotion
  -framework Accelerate
  -framework CoreVideo
  -framework CoreImage
  -framework WebKit
  -framework JavaScriptCore
  -framework Vision
  -framework SafariServices
)

find src -type f \( -name '*.mm' -o -name '*.m' -o -name '*.c' \) | sort > build/sources.txt
echo "Total source files to compile: $(wc -l < build/sources.txt)"

compile_arch() {
  local ARCH="$1"
  local OBJ_DIR="build/obj_${ARCH}"
  local PCH="build/DYinsHeaders_${ARCH}.pch"

  echo "=== [1/3] Precompiling Umbrella Header (${ARCH}) ==="
  xcrun --sdk iphoneos clang++ -arch "$ARCH" "${CXX_BASE_FLAGS[@]}" -x objective-c++-header Headers/DYinsHeaders.h -o "$PCH"

  echo "=== [2/3] Compiling all source files (${ARCH}) with PCH ==="
  export ARCH OBJ_DIR SDK_PATH PCH
  cat build/sources.txt | xargs -P 4 -I {} bash -c '
    SRC="$1"
    FLAT=$(echo "$SRC" | tr "/" "_")
    OBJ="${OBJ_DIR}/${FLAT}.o"
    if [[ "$SRC" == *.c ]]; then
      xcrun --sdk iphoneos clang -arch "$ARCH" -isysroot "$SDK_PATH" -miphoneos-version-min=14.0 -Os -w -IHeaders -Isrc -c "$SRC" -o "$OBJ"
    elif [[ "$SRC" == *DYinsConstantObjects.mm ]]; then
      xcrun --sdk iphoneos clang++ -std=gnu++17 -ObjC++ -arch "$ARCH" -isysroot "$SDK_PATH" -miphoneos-version-min=14.0 -fobjc-arc -Os -w -IHeaders -Isrc -c "$SRC" -o "$OBJ"
    else
      xcrun --sdk iphoneos clang++ -std=gnu++17 -ObjC++ -arch "$ARCH" -isysroot "$SDK_PATH" -miphoneos-version-min=14.0 -fobjc-arc -fno-objc-arc-exceptions -fpermissive -fvisibility=hidden -Os -w -Wno-error -IHeaders -Isrc -DDYINS_VERSION=@\"1.1.8\" -include-pch "$PCH" -c "$SRC" -o "$OBJ"
    fi
  ' _ {}

  echo "=== [3/3] Linking DYins_${ARCH}.dylib ==="
  find "$OBJ_DIR" -name '*.o' | sort > "build/objects_${ARCH}.filelist"
  xcrun --sdk iphoneos clang++ -arch "$ARCH" -dynamiclib \
    -isysroot "$SDK_PATH" \
    -miphoneos-version-min=14.0 \
    -install_name "@rpath/DYins.dylib" \
    -filelist "build/objects_${ARCH}.filelist" \
    "${FRAMEWORKS[@]}" \
    -lz -lc++ -lobjc \
    -Wl,-undefined,dynamic_lookup \
    -Wl,-headerpad,0x400 \
    -o "build/DYins_${ARCH}.dylib"
}

compile_arch arm64
compile_arch arm64e

echo "=== Creating FAT Universal Binary (arm64 + arm64e) ==="
xcrun lipo -create build/DYins_arm64.dylib build/DYins_arm64e.dylib -output build/out/DYins.dylib
codesign -f -s - build/out/DYins.dylib
cp DYins.plist build/out/DYins.plist

xcrun lipo -info build/out/DYins.dylib
xcrun otool -L build/out/DYins.dylib | head -n 35
ls -lh build/out/
