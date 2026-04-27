#!/bin/bash

set -euo pipefail
shopt -s nullglob
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SCREENSHOT_RETRY_COUNT="${SCREENSHOT_RETRY_COUNT:-1}"
# IOS_PARALLEL_DEVICES は DEVICES 確定後に既定値を設定する（未指定時は台数ぶん同時＝iPhone+iPad で高速化）
SCREENSHOT_TIMEOUT_SECONDS="${SCREENSHOT_TIMEOUT_SECONDS:-240}"
USE_PREBUILT_IOS_APP="${USE_PREBUILT_IOS_APP:-false}"
IOS_DEVICE_SET="${IOS_DEVICE_SET:-both}" # both | iphone | ipad
SIMULATOR_APP_PATH="/Applications/Xcode.app/Contents/Developer/Applications/Simulator.app"
IOS_APP_BINARY_PATH="build/ios/iphonesimulator/Runner.app"
SCREENSHOTS_ROOT="${SCREENSHOTS_ROOT:-screenshots}"
IOS_CAPTURE_ROOT="${SCREENSHOTS_ROOT}/ios_capture"
IOS_RAW_ROOT="${SCREENSHOTS_ROOT}/ios_raw"
IOS_STORE_ROOT="${SCREENSHOTS_ROOT}/ios"
COMPOSE_SCRIPT="${SCRIPT_DIR}/scripts/compose_store_screenshots.py"
# 複数プロセス並列実行時は、各プロセスで別ディレクトリを指定して衝突を避ける。
# 例: SCREENSHOTS_ROOT="screenshots_tmp/group1"
CLEAN_OUTPUT="${CLEAN_OUTPUT:-true}"

print_manual_recovery_steps() {
  echo "❌ CoreSimulatorService の復旧に失敗しました。手動で以下を実行してください。"
  echo "1) open \"$SIMULATOR_APP_PATH\""
  echo "2) xcrun simctl list devices"
  echo "3) xcrun simctl boot \"iPhone 15 Plus\""
  echo "4) xcrun simctl bootstatus \"iPhone 15 Plus\" -b"
}

is_simctl_healthy() {
  xcrun simctl list devices >/dev/null 2>&1
}

recover_core_simulator_once() {
  echo "⚠️  CoreSimulatorService 異常を検知。復旧処理を 1 回実行します。"

  osascript -e 'tell application "Simulator" to quit' >/dev/null 2>&1 || true
  osascript -e 'tell application "Xcode" to quit' >/dev/null 2>&1 || true
  killall -9 com.apple.CoreSimulator.CoreSimulatorService >/dev/null 2>&1 || true
  killall -9 Simulator >/dev/null 2>&1 || true
  killall -9 simctl >/dev/null 2>&1 || true
  launchctl kickstart -k "gui/$(id -u)/com.apple.CoreSimulator.CoreSimulatorService" >/dev/null 2>&1 || true
  open "$SIMULATOR_APP_PATH" >/dev/null 2>&1 || true
  sleep 2
}

ensure_simctl_ready() {
  if is_simctl_healthy; then
    return 0
  fi

  recover_core_simulator_once

  if is_simctl_healthy; then
    echo "✅ CoreSimulatorService の復旧に成功しました。"
    return 0
  fi

  print_manual_recovery_steps
  return 1
}

# 既存のiOS向けスクリーンショットフォルダを削除してクリーンな状態にする
if [ "$CLEAN_OUTPUT" = "true" ]; then
  rm -rf "${IOS_CAPTURE_ROOT}" "${IOS_RAW_ROOT}" "${IOS_STORE_ROOT}"
fi
mkdir -p "${IOS_CAPTURE_ROOT}" "${IOS_RAW_ROOT}" "${IOS_STORE_ROOT}"

# 撮影したいシミュレーターのデバイス名（App Store申請用の主要サイズ）
# 既定は iPhone + iPad を同一実行で撮影する。
case "$IOS_DEVICE_SET" in
both)
  DEVICES=(
    "iPhone 15 Plus"
    "iPad Pro (12.9-inch) (6th generation)" # Appleの12.9インチ要件(2048x2732)に合わせるため変更
  )
  ;;
iphone)
  DEVICES=("iPhone 15 Plus")
  ;;
ipad)
  DEVICES=("iPad Pro (12.9-inch) (6th generation)")
  ;;
*)
  echo "❌ IOS_DEVICE_SET は both / iphone / ipad のいずれかを指定してください: $IOS_DEVICE_SET"
  exit 1
  ;;
esac

# 外部からデバイスを上書きしたい場合（`|` 区切り）
# 例: DEVICES_OVERRIDE="iPhone 15 Plus|iPad Pro (12.9-inch) (6th generation)" bash generate_screenshots.sh
if [ -n "${DEVICES_OVERRIDE:-}" ]; then
  IFS='|' read -r -a DEVICES <<<"${DEVICES_OVERRIDE}"
fi

# 端末並列数: 未設定のときはデバイス台数に合わせる（既定 both なら iPhone と iPad を同時実行）。
# 負荷・Simulator 不安定時は IOS_PARALLEL_DEVICES=1 で直列に戻せる。
if [ -z "${IOS_PARALLEL_DEVICES+x}" ]; then
  IOS_PARALLEL_DEVICES="${#DEVICES[@]}"
fi

# 撮影したい言語（フォルダ名としても使用されます）
LOCALES=(
  "en-US"
  "ja"
  "ko"
  "zh-Hant"
  "zh-Hans"
  "de-DE"
  "es-ES"
  "pt-BR"
  "id"
  "hi"
  "vi"
  "ru"
  "ar"
  "fr-FR"
  "th"
  "tr-TR"
  "it-IT"
  "pl-PL"
  "nl-NL"
  "ms"
  "tl"
  "ur"
  "bn"
  "fa"
  "uk"
  "ro"
  "cs"
  "sv"
  "he"
  "hu"
  "el"
  "nb"
  "da"
  "fi"
  "bg"
  "sr"
  "hr"
  "sk"
  "lt"
  "sl"
  "ca"
  "eu"
  "gl"
  "et"
  "lv"
  "af"
  "sq"
  "mk"
  "kk"
  "uz"
)

# 外部からロケールを上書きしたい場合（スペース区切り）
# 例: LOCALES_OVERRIDE="en-US ja ko" bash generate_screenshots.sh
if [ -n "${LOCALES_OVERRIDE:-}" ]; then
  read -r -a LOCALES <<<"${LOCALES_OVERRIDE}"
fi

run_flutter_drive_with_retry() {
  local device="$1"
  local device_tag="$2"
  local locale="$3"
  local ios_binary_path="$4"
  local max_retry="$SCREENSHOT_RETRY_COUNT"
  local attempt=0

  run_flutter_drive_once_with_timeout() {
    local timeout_seconds="$1"
    shift

    "$@" &
    local cmd_pid=$!
    local start_ts
    start_ts="$(date +%s)"

    while kill -0 "$cmd_pid" >/dev/null 2>&1; do
      local now_ts
      now_ts="$(date +%s)"
      if [ $((now_ts - start_ts)) -ge "$timeout_seconds" ]; then
        echo "⏱️  flutter drive timeout (${timeout_seconds}s): device=$device locale=$locale"
        kill -TERM "$cmd_pid" >/dev/null 2>&1 || true
        sleep 2
        kill -KILL "$cmd_pid" >/dev/null 2>&1 || true
        wait "$cmd_pid" 2>/dev/null || true
        return 124
      fi
      sleep 2
    done

    wait "$cmd_pid"
    return $?
  }

  while true; do
    local -a drive_cmd=(
      flutter drive
      --no-pub
      --driver=test_driver/integration_test.dart
      --target=integration_test/screenshot_test.dart
      -d "$device"
      --dart-define=IS_UI_TEST=true
      --dart-define=SHOW_SCREENSHOT_CATCHCOPY=true
      --dart-define=DEVICE_NAME="$device_tag"
      --dart-define=LOCALE="$locale"
    )
    if [ "$USE_PREBUILT_IOS_APP" = "true" ]; then
      drive_cmd+=(--use-application-binary="$ios_binary_path")
    fi

    if run_flutter_drive_once_with_timeout \
      "$SCREENSHOT_TIMEOUT_SECONDS" \
      "${drive_cmd[@]}"; then
      return 0
    fi

    if [ "$attempt" -ge "$max_retry" ]; then
      echo "❌ flutter drive 失敗 (device=$device locale=$locale retries=$max_retry)"
      return 1
    fi

    attempt=$((attempt + 1))
    echo "⚠️  flutter drive を再試行します (${attempt}/${max_retry})"
    # 接続異常時の再試行では、シミュレーターを再起動して安定化する。
    xcrun simctl shutdown "$device" >/dev/null 2>&1 || true
    boot_ios_simulator "$device" >/dev/null 2>&1 || true
    sleep 2
  done
}

remove_alpha_via_jpeg_roundtrip() {
  local -a images=("$@")
  local img
  for img in "${images[@]}"; do
    [ -e "$img" ] || continue
    sips -s format jpeg -s formatOptions 100 "$img" --out "${img%.png}.jpg" >/dev/null 2>&1
    sips -s format png "${img%.png}.jpg" --out "$img" >/dev/null 2>&1
    rm -f "${img%.png}.jpg"
  done
}

boot_ios_simulator() {
  local device="$1"
  local udid

  ensure_simctl_ready

  udid="$(
    xcrun simctl list devices available | awk -v device="$device" '
      index($0, device " (") {
        if (match($0, /\(([A-F0-9-]{36})\)/)) {
          print substr($0, RSTART + 1, RLENGTH - 2);
          exit;
        }
      }
    '
  )"

  if [ -z "$udid" ]; then
    echo "❌ 指定デバイスが見つかりません: $device"
    return 1
  fi

  # Simulator.appを起動してからbootすることで、flutter driveの接続失敗を減らす
  open "$SIMULATOR_APP_PATH" >/dev/null 2>&1 || true
  xcrun simctl boot "$udid" >/dev/null 2>&1 || true
  xcrun simctl bootstatus "$udid" -b
}

run_device_capture() {
  local device="$1"
  local ios_binary_path="$2"
  local device_tag
  device_tag="$(echo "$device" | tr -c 'A-Za-z0-9._-' '_')"
  local -a captured_images=()

  # シミュレーターを自動起動して、起動完了まで待機
  boot_ios_simulator "$device"

  for locale in "${LOCALES[@]}"; do
    echo "======================================"
    echo "📱 $device ($locale) の撮影を開始します"
    echo "======================================"

    mkdir -p "${IOS_CAPTURE_ROOT}/$locale"

    run_flutter_drive_with_retry "$device" "$device_tag" "$locale" "$ios_binary_path"

    # 生成されたスクショを対応する言語フォルダへ移動（デバイス別に限定）
    if [ -d "${SCREENSHOTS_ROOT}/$locale" ]; then
      for img in "${SCREENSHOTS_ROOT}/$locale/${device_tag}_"*.png; do
        [ -e "$img" ] || continue
        mv "$img" "${IOS_CAPTURE_ROOT}/$locale/"
      done
      rmdir "${SCREENSHOTS_ROOT}/$locale" 2>/dev/null || true
    fi

    # 画像を収集して、ループ後にまとめてアルファ除去する。
    for img in "${IOS_CAPTURE_ROOT}/$locale/${device_tag}_"*.png; do
      [ -e "$img" ] || continue
      captured_images+=("$img")
    done
  done

  # App Store Connect対策として、最終PNGのアルファチャンネルを除去する。
  remove_alpha_via_jpeg_roundtrip "${captured_images[@]-}"

  # シミュレーターを終了
  xcrun simctl shutdown "$device" || true
}

echo "📦 依存解決を先に実行します"
flutter pub get >/dev/null

ensure_simctl_ready

if [ "$USE_PREBUILT_IOS_APP" = "true" ]; then
  echo "📦 iOSシミュレータ向けアプリを事前ビルドします"
  flutter build ios --debug --simulator >/dev/null
  if [ ! -d "$IOS_APP_BINARY_PATH" ]; then
    echo "❌ iOSビルド成果物が見つかりません: $IOS_APP_BINARY_PATH"
    exit 1
  fi
else
  echo "ℹ️ 安定性優先のため、事前ビルドはスキップして flutter drive にビルドを任せます。"
fi

declare -a DEVICE_PIDS=()
device_count=0
for DEVICE in "${DEVICES[@]}"; do
  run_device_capture "$DEVICE" "$IOS_APP_BINARY_PATH" &
  DEVICE_PIDS+=("$!")
  device_count=$((device_count + 1))

  # 端末並列数を超えないよう制御（未指定時はデバイス台数ぶん＝既定 both では2台同時）
  if [ "$device_count" -ge "$IOS_PARALLEL_DEVICES" ]; then
    wait "${DEVICE_PIDS[0]}"
    DEVICE_PIDS=("${DEVICE_PIDS[@]:1}")
    device_count=$((device_count - 1))
  fi
done

for pid in "${DEVICE_PIDS[@]-}"; do
  [ -n "$pid" ] || continue
  wait "$pid"
done

if [ ! -f "$COMPOSE_SCRIPT" ]; then
  echo "❌ 申請用スクショ合成スクリプトが見つかりません: $COMPOSE_SCRIPT"
  exit 1
fi

echo "🖼️  画面スクショ(raw)から申請用スクショを合成します"
python3 "$COMPOSE_SCRIPT" \
  --input-root "$IOS_CAPTURE_ROOT" \
  --raw-output-root "$IOS_RAW_ROOT" \
  --store-output-root "$IOS_STORE_ROOT" \
  --delete-input

if [ -d "$IOS_RAW_ROOT" ]; then
  rm -rf "$IOS_RAW_ROOT"
fi

echo "🎉 iOS向けスクリーンショットの自動撮影が完了しました！"