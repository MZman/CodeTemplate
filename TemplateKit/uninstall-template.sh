#!/usr/bin/env bash

set -euo pipefail

DEST_TEMPLATE="$HOME/Library/Developer/Xcode/Templates/Project Templates/iOS/StandardAppleApp.xctemplate"

if [ -d "$DEST_TEMPLATE" ]; then
  rm -rf "$DEST_TEMPLATE"
  echo "Removed template: $DEST_TEMPLATE"
else
  echo "Template not installed: $DEST_TEMPLATE"
fi
