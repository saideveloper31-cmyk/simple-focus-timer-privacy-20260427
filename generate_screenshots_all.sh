#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/lib/release_exit_codes.sh"
source "$SCRIPT_DIR/scripts/lib/release_flags.sh"
source "$SCRIPT_DIR/scripts/lib/release_messages.sh"
IOS_SCRIPT="$SCRIPT_DIR/generate_screenshots.sh"
ANDROID_SCRIPT="$SCRIPT_DIR/generate_screenshots_android.sh"
VERIFY_SCRIPT="$SCRIPT_DIR/verify_screenshots.sh"
SCREENSHOT_USAGE=$'   使用例: ./generate_screenshots_all.sh\n   使用例: ./generate_screenshots_all.sh --with-android'
if ! WITH_ANDROID="$(parse_with_android_flag "$SCREENSHOT_USAGE" "$@")"; then
  exit "$EXIT_INVALID_ARGUMENT"
fi

if [ ! -x "$IOS_SCRIPT" ]; then
  msg_error "iOS用スクリプトが実行可能ではありません: $IOS_SCRIPT"
  exit "$EXIT_RUNTIME_ERROR"
fi

if [ "$WITH_ANDROID" = true ] && [ ! -x "$ANDROID_SCRIPT" ]; then
  msg_error "Android用スクリプトが実行可能ではありません: $ANDROID_SCRIPT"
  exit "$EXIT_RUNTIME_ERROR"
fi

if [ "$WITH_ANDROID" = true ]; then
  msg_step "iOS/Android のスクリーンショット撮影を直列実行します（1台ずつ）"
else
  msg_step "iOS のスクリーンショット撮影のみ実行します（既定）"
fi

"$IOS_SCRIPT"
if [ "$WITH_ANDROID" = true ]; then
  "$ANDROID_SCRIPT"
fi

if [ -x "$VERIFY_SCRIPT" ]; then
  if [ "$WITH_ANDROID" = true ]; then
    "$VERIFY_SCRIPT" --with-android
  else
    "$VERIFY_SCRIPT" --ios-only
  fi
fi

if [ "$WITH_ANDROID" = true ]; then
  msg_done "iOS/Android 両方のスクリーンショット撮影が完了しました！"
else
  msg_done "iOS のスクリーンショット撮影が完了しました！（Android はスキップ）"
fi
