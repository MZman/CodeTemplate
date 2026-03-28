#!/usr/bin/env bash

set -euo pipefail

if ! command -v swiftlint >/dev/null 2>&1; then
  echo "SwiftLint is not installed."
  echo "Install via Homebrew: brew install swiftlint"
  exit 0
fi

swiftlint
