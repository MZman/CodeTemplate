#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_TEMPLATE="$SCRIPT_DIR/StandardAppleApp.xctemplate"
DEST_DIR="$HOME/Library/Developer/Xcode/Templates/Project Templates/iOS"
DEST_TEMPLATE="$DEST_DIR/StandardAppleApp.xctemplate"

if [ ! -d "$SOURCE_TEMPLATE" ]; then
  echo "Template not found at: $SOURCE_TEMPLATE"
  exit 1
fi

mkdir -p "$DEST_DIR"
rm -rf "$DEST_TEMPLATE"
cp -R "$SOURCE_TEMPLATE" "$DEST_TEMPLATE"

if command -v plutil >/dev/null 2>&1; then
  plutil -lint "$DEST_TEMPLATE/TemplateInfo.plist"
fi

echo "Installed template: $DEST_TEMPLATE"
echo "Restart Xcode to see 'Standard Apple App' in iOS project templates."
