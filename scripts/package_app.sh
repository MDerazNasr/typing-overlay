#!/usr/bin/env bash
set -euo pipefail

APP_NAME="TouchType"
BUNDLE_NAME="TouchType Overlay"
BUNDLE_ID="dev.local.touchtype-overlay"
BUILD_CONFIG="${BUILD_CONFIG:-debug}"
EXECUTABLE=".build/${BUILD_CONFIG}/TouchTypeOverlay"
APP_DIR="dist/${BUNDLE_NAME}.app"
CONTENTS_DIR="${APP_DIR}/Contents"
MACOS_DIR="${CONTENTS_DIR}/MacOS"
RESOURCES_DIR="${CONTENTS_DIR}/Resources"
APP_ICON="assets/AppIcon.icns"
APP_ICON_PNG="assets/AppIcon.png"

swift build -c "${BUILD_CONFIG}"

rm -rf "${APP_DIR}"
mkdir -p "${MACOS_DIR}"
mkdir -p "${RESOURCES_DIR}"
cp "${EXECUTABLE}" "${MACOS_DIR}/TouchTypeOverlay"
if [[ -f "${APP_ICON}" ]]; then
  cp "${APP_ICON}" "${RESOURCES_DIR}/AppIcon.icns"
elif [[ -f "${APP_ICON_PNG}" ]]; then
  cp "${APP_ICON_PNG}" "${RESOURCES_DIR}/AppIcon.png"
fi

cat > "${CONTENTS_DIR}/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>en</string>
  <key>CFBundleExecutable</key>
  <string>TouchTypeOverlay</string>
  <key>CFBundleIdentifier</key>
  <string>${BUNDLE_ID}</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>${APP_NAME}</string>
  <key>CFBundleDisplayName</key>
  <string>${APP_NAME}</string>
  <key>CFBundleIconFile</key>
  <string>AppIcon.png</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>0.1.0</string>
  <key>CFBundleVersion</key>
  <string>1</string>
  <key>LSMinimumSystemVersion</key>
  <string>13.0</string>
  <key>LSUIElement</key>
  <true/>
  <key>NSHumanReadableCopyright</key>
  <string>Personal touch typing practice utility.</string>
  <key>NSInputMonitoringUsageDescription</key>
  <string>TouchType Overlay needs keyboard monitoring permission to detect physical key presses and show the matching touch-typing finger guide. It does not read, store, or display the words you type.</string>
</dict>
</plist>
PLIST

codesign --force --deep --sign - "${APP_DIR}"

echo "Built ${APP_DIR}"
