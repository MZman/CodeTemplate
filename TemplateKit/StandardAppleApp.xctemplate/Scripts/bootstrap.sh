#!/usr/bin/env bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Git repository already initialized."
else
  git init -b main
  echo "Initialized git repository on branch 'main'."
fi

if [ ! -f .gitignore ]; then
  cat > .gitignore <<'GITIGNORE_EOF'
DerivedData/
build/
.DS_Store
GITIGNORE_EOF
  echo "Created fallback .gitignore"
fi

required_dirs=(
  "Sources/App"
  "Sources/Domain"
  "Sources/Data"
  "Sources/Presentation"
  "Sources/Shared"
  "Tests"
)

missing=0
for dir in "${required_dirs[@]}"; do
  if [ ! -d "$dir" ]; then
    echo "Missing required directory: $dir"
    missing=1
  fi
done

if [ "$missing" -ne 0 ]; then
  echo "Structure check failed."
  exit 1
fi

echo "Structure check passed."
echo "Bundle prefix (template): ___VARIABLE_bundlePrefix___"
echo "Team ID (template): ___VARIABLE_teamIdentifier___"
echo "Target strategy (template): ___VARIABLE_targetStrategy___"
echo "SwiftData enabled (template): ___VARIABLE_persistenceEnabled___"
