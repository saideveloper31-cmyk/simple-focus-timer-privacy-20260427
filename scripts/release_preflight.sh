#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib/release_exit_codes.sh"
source "$ROOT_DIR/scripts/lib/release_flags.sh"
source "$ROOT_DIR/scripts/lib/release_messages.sh"
cd "$ROOT_DIR"

RUN_IOS=true
RUN_ANDROID=false
TARGET_PLATFORM="ios"

if [ "${1:-}" = "android" ] || [ "${1:-}" = "all" ]; then
  # 互換のため既存の引数指定も許可する（新規運用は --with-android 推奨）
  RUN_ANDROID=true
  TARGET_PLATFORM="$1"
elif [ "${1:-}" = "ios" ]; then
  TARGET_PLATFORM="ios"
fi

for arg in "$@"; do
  case "$arg" in
    --with-android)
      RUN_ANDROID=true
      TARGET_PLATFORM="ios+android"
      ;;
    ios|android|all)
      # 互換引数は上で処理済み
      ;;
    "")
      ;;
    *)
      PREFLIGHT_USAGE=$'   use: bash scripts/release_preflight.sh [--with-android]\n   compat: bash scripts/release_preflight.sh ios|android|all'
      print_unknown_option_and_exit "$arg" "$PREFLIGHT_USAGE" || true
      exit "$EXIT_INVALID_ARGUMENT"
      ;;
  esac
done

msg_step "Preflight started..."
msg_info "target: $TARGET_PLATFORM"

echo ""
echo "== Flutter =="
flutter gen-l10n
flutter analyze
flutter test test/screenshot_catchcopy_layout_test.dart

echo ""
echo "== Syntax check =="
if [ "$RUN_IOS" = true ]; then
  ruby -c ios/fastlane/Fastfile
  bash -n generate_screenshots.sh
fi
if [ "$RUN_ANDROID" = true ]; then
  ruby -c android/fastlane/Fastfile
  bash -n generate_screenshots_android.sh
fi
bash -n verify_screenshots.sh
if [ "$RUN_ANDROID" = true ]; then
  bash -n scripts/check_android_fastlane_env.sh
fi

echo ""
echo "== Env check =="
if [ "$RUN_ANDROID" = true ]; then
  # Android upload に必要な .env とサービスアカウントJSONの存在確認
  bash scripts/check_android_fastlane_env.sh soft
else
  msg_info "Android env check skipped (target=$TARGET_PLATFORM)"
fi

echo ""
echo "== Generate store metadata =="
# fastlane がスクショディレクトリの存在を前提にしているため、空でも作成しておく
mkdir -p screenshots/ios screenshots/android
if [ "$RUN_IOS" = true ]; then
  (
    cd ios
    fastlane ios generate_metadata_only
  )
fi
if [ "$RUN_ANDROID" = true ]; then
  (
    cd android
    fastlane android generate_metadata_only
  )
fi

echo ""
echo "== Quality checks =="
# 推奨文字数などはガイドラインのため、通常は WARN 扱いで通す。
# 強制したい場合は以下のように実行する:
#   python3 scripts/check_release_quality.py --strict-metadata-lengths
python3 scripts/check_release_quality.py

echo ""
echo "== Notes =="
echo "ℹ️ ARB の英語残存（en と完全一致）を機械翻訳で埋めたい場合は、必要に応じて以下を実行してください:"
echo "  .venv_translate/bin/python scripts/auto_translate_arb_english_matches.py --locales ar fr ru th vi ms tl ur bn fa uk ro cs sv he hu el nb da fi bg sr hr sk lt sl ca eu gl et lv af sq mk kk uz --max-keys-per-locale 40"
echo "ℹ️ 実行例: bash scripts/release_preflight.sh（既定: iOSのみ） / bash scripts/release_preflight.sh --with-android"

echo ""
msg_success "Preflight passed."

