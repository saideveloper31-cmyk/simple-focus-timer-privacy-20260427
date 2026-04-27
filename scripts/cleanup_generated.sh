#!/bin/bash

set -euo pipefail
shopt -s nullglob

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "🧹 Cleaning generated files..."

# Flutter build artifacts
rm -rf build .dart_tool coverage

# Fastlane 実行ログ（再生成不要）
rm -f ios/fastlane/report.xml android/fastlane/report.xml

# ストア向け自動生成物（Fastlane / スクリプトで再生成可能）
rm -rf store_metadata store_metadata_variants
rm -f README_STORE.md

# Screenshot artifacts
rm -rf screenshots screenshots_tmp
mkdir -p screenshots/ios screenshots/android

# macOS metadata files
rm -f .DS_Store
find . -name ".DS_Store" -type f -print0 2>/dev/null | while IFS= read -r -d '' f; do
  rm -f "$f"
done

echo "✅ Done."

