#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator:$PATH"

AVD_NAME="${ANDROID_AVD_NAME:-Pixel_8_API_36_1_ARM64}"
EMULATOR_PORT="${ANDROID_EMULATOR_PORT:-5554}"
SERIAL="emulator-${EMULATOR_PORT}"

cd "$ROOT_DIR"

if ! command -v adb >/dev/null 2>&1 || ! command -v emulator >/dev/null 2>&1; then
  echo "❌ adb / emulator が見つかりません。ANDROID_SDK_ROOT と PATH を確認してください。"
  exit 1
fi

if ! emulator -list-avds | awk -v avd="$AVD_NAME" '$0 == avd { found=1 } END { exit(found ? 0 : 1) }'; then
  echo "❌ 指定AVDが見つかりません: $AVD_NAME"
  echo "   利用可能なAVD: "
  emulator -list-avds
  exit 1
fi

if ! adb devices | awk -v serial="$SERIAL" '$1 == serial && $2 == "device" { found=1 } END { exit(found ? 0 : 1) }'; then
  echo "📱 エミュレーターを起動します: $AVD_NAME ($SERIAL)"
  emulator -avd "$AVD_NAME" -port "$EMULATOR_PORT" -no-snapshot-load -no-boot-anim >/dev/null 2>&1 &
  adb -s "$SERIAL" wait-for-device
  until [ "$(adb -s "$SERIAL" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do
    sleep 2
  done
fi

echo "🚀 Android Emulator でデバッグ起動します: $SERIAL"
flutter run -d "$SERIAL" --debug "$@"
