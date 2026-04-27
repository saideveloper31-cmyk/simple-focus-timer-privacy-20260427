#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SIMULATOR_APP_PATH="/Applications/Xcode.app/Contents/Developer/Applications/Simulator.app"
IOS_DEVICE_NAME="${IOS_DEVICE_NAME:-iPhone 15 Plus}"

cd "$ROOT_DIR"

if ! xcrun simctl list devices >/dev/null 2>&1; then
  echo "❌ simctl が利用できません。Xcode / Simulator の状態を確認してください。"
  exit 1
fi

UDID="$(
  xcrun simctl list devices available | awk -v device="$IOS_DEVICE_NAME" '
    index($0, device " (") {
      if (match($0, /\(([A-F0-9-]{36})\)/)) {
        print substr($0, RSTART + 1, RLENGTH - 2);
        exit;
      }
    }
  '
)"

if [ -z "$UDID" ]; then
  echo "❌ 指定デバイスが見つかりません: $IOS_DEVICE_NAME"
  echo "   利用可能なデバイスは: xcrun simctl list devices available"
  exit 1
fi

open "$SIMULATOR_APP_PATH" >/dev/null 2>&1 || true
xcrun simctl boot "$UDID" >/dev/null 2>&1 || true
xcrun simctl bootstatus "$UDID" -b

echo "🚀 iOS Simulator でデバッグ起動します: $IOS_DEVICE_NAME ($UDID)"
flutter run -d "$UDID" --debug "$@"
