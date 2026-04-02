#!/bin/bash
set -euo pipefail

SCHEME="AMS-SDK"
FRAMEWORK_NAME="AMS_SDK"
BUILD_DIR="$(pwd)/build"
OUTPUT="$(pwd)/${FRAMEWORK_NAME}.xcframework"

# Clean previous builds
rm -rf "$BUILD_DIR"
rm -rf "$OUTPUT"

echo "==> Archiving for iOS device (arm64)..."
xcodebuild archive \
  -workspace AMS-SDK/AMS-SDK.xcworkspace \
  -scheme "$SCHEME" \
  -destination "generic/platform=iOS" \
  -archivePath "$BUILD_DIR/ios-device" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
  ONLY_ACTIVE_ARCH=NO \
  2>&1 | tail -5

echo "==> Archiving for iOS Simulator (arm64 + x86_64)..."
xcodebuild archive \
  -workspace AMS-SDK/AMS-SDK.xcworkspace \
  -scheme "$SCHEME" \
  -destination "generic/platform=iOS Simulator" \
  -archivePath "$BUILD_DIR/ios-simulator" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
  ONLY_ACTIVE_ARCH=NO \
  2>&1 | tail -5

DEVICE_FW="$BUILD_DIR/ios-device.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework"
SIM_FW="$BUILD_DIR/ios-simulator.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework"

echo "==> Creating XCFramework..."
xcodebuild -create-xcframework \
  -framework "$DEVICE_FW" \
  -framework "$SIM_FW" \
  -output "$OUTPUT"

echo ""
echo "==> Done! XCFramework created at: $OUTPUT"
echo ""
echo "Contents:"
ls -la "$OUTPUT"
