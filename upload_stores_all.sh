#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/lib/release_exit_codes.sh"
source "$SCRIPT_DIR/scripts/lib/release_flags.sh"
source "$SCRIPT_DIR/scripts/lib/release_messages.sh"
LEGACY_MODE=""
if [ "${1:-}" = "new" ] || [ "${1:-}" = "update" ]; then
  LEGACY_MODE="$1"
  shift || true
fi
UPLOAD_USAGE=$'   使用例: ./upload_stores_all.sh\n   使用例: ./upload_stores_all.sh --with-screenshots\n   使用例: ./upload_stores_all.sh --with-android --with-screenshots'
if ! FLAGS_RESULT="$(parse_upload_flags "$UPLOAD_USAGE" "$@")"; then
  exit "$EXIT_INVALID_ARGUMENT"
fi
read -r WITH_SCREENSHOTS WITH_ANDROID <<< "$FLAGS_RESULT"

# fastlaneの文字コードエラー回避（日本語パスでも安定実行）
export LANG="ja_JP.UTF-8"
export LC_ALL="ja_JP.UTF-8"

IOS_DIR="$SCRIPT_DIR/ios"
ANDROID_DIR="$SCRIPT_DIR/android"
ANDROID_ENV="$ANDROID_DIR/fastlane/.env"
ANDROID_ENV_CHECK="$SCRIPT_DIR/scripts/check_android_fastlane_env.sh"
IOS_LANE="upload_all"
ANDROID_LANE="upload_all"

if [ -n "$LEGACY_MODE" ]; then
  msg_info "第1引数 '$LEGACY_MODE' は互換入力として受け付けました。現在は upload_all（全メタデータ更新）で実行します。"
fi

if [ "$WITH_SCREENSHOTS" = true ]; then
  msg_info "スクリーンショット撮影はスキップします（事前作成済みの画像をそのままアップロードします）。"
fi

run_ios_upload() {
  msg_step "App Store Connect へアップロードを開始します（lane: ${IOS_LANE}）"
  (
    if [ "$WITH_SCREENSHOTS" = true ]; then
      export FASTLANE_INCLUDE_SCREENSHOTS=true
    else
      export FASTLANE_INCLUDE_SCREENSHOTS=false
    fi
    cd "$IOS_DIR"
    fastlane ios "${IOS_LANE}"
  )
}

run_android_upload() {
  if [ ! -f "$ANDROID_ENV" ]; then
    msg_error "Android用の環境変数ファイルが見つかりません: $ANDROID_ENV"
    echo "   android/fastlane/.env.default を .env にコピーして設定してください。"
    return 1
  fi
  if [ -x "$ANDROID_ENV_CHECK" ]; then
    # アップロード時は厳格チェック（サービスアカウントJSONの実在など）
    bash "$ANDROID_ENV_CHECK" strict
  fi
  msg_step "Google Play Console へアップロードを開始します（lane: ${ANDROID_LANE}）"
  (
    set -a
    # Androidの認証情報をFastlane実行前に環境変数として読み込む
    source "$ANDROID_ENV"
    if [ "$WITH_SCREENSHOTS" = true ]; then
      export FASTLANE_INCLUDE_SCREENSHOTS=true
    else
      export FASTLANE_INCLUDE_SCREENSHOTS=false
    fi
    set +a
    cd "$ANDROID_DIR"
    fastlane android "${ANDROID_LANE}"
  )
}

run_ios_upload &
IOS_PID=$!

IOS_STATUS=0
ANDROID_STATUS=0

wait "$IOS_PID" || IOS_STATUS=$?

if [ "$WITH_ANDROID" = true ]; then
  run_android_upload &
  ANDROID_PID=$!
  wait "$ANDROID_PID" || ANDROID_STATUS=$?
else
  msg_info "Android 申請は既定でスキップしました（--with-android 指定時のみ実行）。"
fi

if [ "$IOS_STATUS" -ne 0 ] || [ "$ANDROID_STATUS" -ne 0 ]; then
  msg_error "どちらかのアップロードに失敗しました。"
  echo "   iOS exit code: $IOS_STATUS"
  echo "   Android exit code: $ANDROID_STATUS"
  exit "$EXIT_RUNTIME_ERROR"
fi

if [ "$WITH_ANDROID" = true ]; then
  msg_done "App Store Connect / Google Play Console のアップロードが完了しました！"
else
  msg_done "App Store Connect へのアップロードが完了しました！（Android はスキップ）"
fi
