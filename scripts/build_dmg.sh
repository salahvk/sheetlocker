#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

FLUTTER="${FLUTTER_ROOT:-/Users/muhammedsalah/Documents/Me/flutter}/bin/flutter"

echo "Building SheetLocker (macOS release)..."
"$FLUTTER" build macos --release

APP_NAME="SheetLocker"
APP_PATH="$ROOT_DIR/build/macos/Build/Products/Release/${APP_NAME}.app"
DMG_PATH="$ROOT_DIR/build/SheetLocker.dmg"
STAGING="$ROOT_DIR/build/dmg_staging"

if [[ ! -d "$APP_PATH" ]]; then
  echo "Expected app bundle not found: $APP_PATH"
  exit 1
fi

rm -rf "$STAGING" "$DMG_PATH"
mkdir -p "$STAGING"
cp -R "$APP_PATH" "$STAGING/"
ln -s /Applications "$STAGING/Applications"

echo "Creating DMG at $DMG_PATH..."
hdiutil create -volname "$APP_NAME" -srcfolder "$STAGING" -ov -format UDZO "$DMG_PATH"

rm -rf "$STAGING"
echo "Done: $DMG_PATH"