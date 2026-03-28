#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TPL="$ROOT/StandardAppleApp.xctemplate"
PLIST="$TPL/TemplateInfo.plist"

if [ ! -f "$PLIST" ]; then
  echo "Missing TemplateInfo.plist"
  exit 1
fi

plutil -lint "$PLIST"

echo "Template file count:"
find "$TPL" -type f | wc -l

echo "Included top-level files:"
find "$TPL" -maxdepth 2 -type f | sort

required_files=(
  "$TPL/PROJECT.md"
  "$TPL/ARCHITECTURE.md"
  "$TPL/FEATURES.md"
  "$TPL/DECISIONS.md"
  "$TPL/TASKS.md"
  "$TPL/HANDBUCH.md"
  "$TPL/ENGINEERING_PLAYBOOK.md"
  "$TPL/.github/pull_request_template.md"
  "$TPL/Docs/Work/_TEMPLATE-feature-delivery.md"
  "$TPL/Docs/Work/_TEMPLATE-hotfix.md"
)

echo "Required process and memory files:"
for file in "${required_files[@]}"; do
  if [ -f "$file" ]; then
    echo "OK  $file"
  else
    echo "MISSING  $file"
    exit 1
  fi
done
