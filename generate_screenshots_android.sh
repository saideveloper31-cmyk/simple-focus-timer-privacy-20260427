#!/bin/bash

set -euo pipefail
shopt -s nullglob

# Android SDKツールのPATHを補完（未設定環境でも実行しやすくする）
export PATH="$HOME/Library/Android/sdk/platform-tools:$HOME/Library/Android/sdk/emulator:$PATH"
SCREENSHOT_RETRY_COUNT="${SCREENSHOT_RETRY_COUNT:-1}"
SCREENSHOTS_ROOT="${SCREENSHOTS_ROOT:-screenshots}"
CLEAN_OUTPUT="${CLEAN_OUTPUT:-true}"

# 既存のAndroid向けスクリーンショットを削除してクリーンな状態にする
if [ "$CLEAN_OUTPUT" = "true" ]; then
  rm -rf "${SCREENSHOTS_ROOT}/android"
fi
mkdir -p "${SCREENSHOTS_ROOT}/android"

# 使いたいAVD候補（上から順に存在チェック。ストア提出ではスマホ＋タブレット併用を推奨）
declare -a PREFERRED_AVDS=(
  "Medium_Phone_API_36"
  "Medium_Tablet_API_36"
  "Pixel_8_Pro_API_35"
  "Pixel_Tablet_API_35"
  "Pixel_8_API_36_1_ARM64"
  # API 36 系のデフォルト名（Studio の Device Manager 名に合わせて追加）
  "Medium_Phone_API_36.1"
  "Medium_Tablet_API_36.1"
)
MAX_PARALLEL_DEVICES="${MAX_PARALLEL_DEVICES:-1}"
declare -a selected_avds=()

# タブレット扱いとする名前パターン（大文字小文字無視で部分一致）
is_tablet_avd() {
  local n_lc
  n_lc="$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')"
  case "$n_lc" in
  *tablet*) return 0 ;;
  *pixel_c*) return 0 ;;
  esac
  return 1
}

# 配列に未登録なら追加する（bash 3.2 互換）
add_unique_avd() {
  local candidate="$1"
  local s
  for s in "${selected_avds[@]-}"; do
    [ "$s" = "$candidate" ] && return 0
  done
  selected_avds+=("$candidate")
}

# 選択済みにスマホ／タブレットが含まれるか
selection_has_phone() {
  local s
  for s in "${selected_avds[@]-}"; do
    if ! is_tablet_avd "$s"; then
      return 0
    fi
  done
  return 1
}

selection_has_tablet() {
  local s
  for s in "${selected_avds[@]-}"; do
    if is_tablet_avd "$s"; then
      return 0
    fi
  done
  return 1
}

# 優先リストで複数ヒットした場合など、台数を抑えつつスマホ＋タブレットを優先
finalize_selection_count() {
  local max="$MAX_PARALLEL_DEVICES"
  local -a phones=()
  local -a tablets=()
  local s

  if [ "${#selected_avds[@]}" -le "$max" ]; then
    return 0
  fi

  for s in "${selected_avds[@]-}"; do
    if is_tablet_avd "$s"; then
      tablets+=("$s")
    else
      phones+=("$s")
    fi
  done

  selected_avds=()
  if [ "${#phones[@]}" -gt 0 ]; then
    selected_avds+=("${phones[0]}")
  fi
  if [ "$max" -ge 2 ]; then
    if [ "${#tablets[@]}" -gt 0 ]; then
      selected_avds+=("${tablets[0]}")
    elif [ "${#phones[@]}" -gt 1 ]; then
      selected_avds+=("${phones[1]}")
    fi
  fi
}

# 撮影したい言語（フォルダ名としても使用されます）
declare -a LOCALES=(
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
# 例: LOCALES_OVERRIDE="en-US ja ko" bash generate_screenshots_android.sh
if [ -n "${LOCALES_OVERRIDE:-}" ]; then
  read -r -a LOCALES <<<"${LOCALES_OVERRIDE}"
fi

for required_cmd in emulator adb flutter sips; do
  if ! command -v "$required_cmd" >/dev/null 2>&1; then
    echo "❌ 必須コマンドが見つかりません: $required_cmd"
    exit 1
  fi
done

declare -a DEVICES=()

build_device_list() {
  local -a installed_avds=()
  local -a phone_avds=()
  local -a tablet_avds=()
  local port=5554
  local installed preferred p t
  local max_count i avd_name

  selected_avds=()

  while IFS= read -r avd; do
    [ -n "$avd" ] && installed_avds+=("$avd")
  done < <(emulator -list-avds)
  if [ "${#installed_avds[@]}" -eq 0 ]; then
    echo "❌ 利用可能なAVDがありません。Android StudioでAVDを作成してください。"
    exit 1
  fi

  # フォームファクター別に分類（ストア提出用にスマホ＋タブレット併用しやすくする）
  for installed in "${installed_avds[@]}"; do
    if is_tablet_avd "$installed"; then
      tablet_avds+=("$installed")
    else
      phone_avds+=("$installed")
    fi
  done

  # 1) 優先リストに名前が完全一致するものを順に追加
  for preferred in "${PREFERRED_AVDS[@]}"; do
    for installed in "${installed_avds[@]}"; do
      if [ "$preferred" = "$installed" ]; then
        add_unique_avd "$installed"
        break
      fi
    done
  done

  # 2) まだ片方のフォームファクターが無ければ補完（例: Pixel のみ入っていて Tablet を追加）
  if ! selection_has_phone && [ "${#phone_avds[@]}" -gt 0 ]; then
    add_unique_avd "${phone_avds[0]}"
  fi
  if ! selection_has_tablet && [ "${#tablet_avds[@]}" -gt 0 ]; then
    add_unique_avd "${tablet_avds[0]}"
  fi

  # 優先リストで複数一致した場合に台数を整理（スマホ＋タブレットを残す）
  finalize_selection_count

  # 2b) タブレットAVDが無くスマホのみ複数ある場合は第2スマホを追加（並列・端末差分用）
  if [ "${#selected_avds[@]}" -eq 1 ] \
    && [ "$MAX_PARALLEL_DEVICES" -ge 2 ] \
    && [ "${#tablet_avds[@]}" -eq 0 ] \
    && [ "${#phone_avds[@]}" -gt 1 ]; then
    add_unique_avd "${phone_avds[1]}"
  fi

  # 3) 優先が1件もヒットしなかった場合は「スマホ1＋タブレット1」を最優先で選ぶ
  if [ "${#selected_avds[@]}" -eq 0 ]; then
    if [ "${#phone_avds[@]}" -gt 0 ] && [ "${#tablet_avds[@]}" -gt 0 ]; then
      selected_avds=("${phone_avds[0]}" "${tablet_avds[0]}")
    elif [ "${#phone_avds[@]}" -ge 2 ]; then
      selected_avds=("${phone_avds[0]}" "${phone_avds[1]}")
    elif [ "${#phone_avds[@]}" -eq 1 ]; then
      selected_avds=("${phone_avds[0]}")
    elif [ "${#tablet_avds[@]}" -ge 2 ]; then
      selected_avds=("${tablet_avds[0]}" "${tablet_avds[1]}")
    else
      selected_avds=("${tablet_avds[0]}")
    fi
  fi

  # 並列数上限までに切り詰め（ストア用は通常スマホ＋タブレットで2台）
  max_count="$MAX_PARALLEL_DEVICES"
  if [ "${#selected_avds[@]}" -lt "$max_count" ]; then
    max_count="${#selected_avds[@]}"
  fi

  for ((i = 0; i < max_count; i++)); do
    avd_name="${selected_avds[$i]}"
    DEVICES+=("${avd_name}|emulator-${port}|${port}")
    port=$((port + 2))
  done

  echo "📋 使用AVD（ストア提出向け: 可能ならスマホ＋タブレット）: ${DEVICES[*]}"
}

wait_for_boot() {
  local serial="$1"
  local timeout_seconds="${2:-300}"
  local emulator_pid="${3:-}"
  local start_ts
  start_ts="$(date +%s)"

  # adb wait-for-device は起動失敗時に無限待機するため、PID監視付きのポーリングにする
  until [ "$(adb -s "$serial" get-state 2>/dev/null | tr -d '\r')" = "device" ]; do
    local now_ts
    now_ts="$(date +%s)"
    if [ -n "$emulator_pid" ] && ! kill -0 "$emulator_pid" >/dev/null 2>&1; then
      echo "❌ $serial のエミュレータプロセスが終了しました。AVD起動に失敗しています。"
      return 1
    fi
    if [ $((now_ts - start_ts)) -gt "$timeout_seconds" ]; then
      echo "❌ $serial がADBに接続されません（${timeout_seconds}秒）"
      return 1
    fi
    sleep 2
  done

  until [ "$(adb -s "$serial" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do
    local now_ts
    now_ts="$(date +%s)"
    if [ -n "$emulator_pid" ] && ! kill -0 "$emulator_pid" >/dev/null 2>&1; then
      echo "❌ $serial の起動中にエミュレータプロセスが終了しました。"
      return 1
    fi
    if [ $((now_ts - start_ts)) -gt "$timeout_seconds" ]; then
      echo "❌ $serial の起動待ちがタイムアウトしました（${timeout_seconds}秒）"
      return 1
    fi
    sleep 2
  done

  # ロック画面解除で初回描画の失敗を防ぐ
  adb -s "$serial" shell input keyevent 82 >/dev/null 2>&1 || true
}

cleanup_device() {
  local serial="$1"
  local emulator_pid="$2"

  adb -s "$serial" emu kill >/dev/null 2>&1 || true
  wait "$emulator_pid" 2>/dev/null || true
}

run_flutter_drive_with_retry() {
  local serial="$1"
  local device_tag="$2"
  local locale="$3"
  local max_retry="$SCREENSHOT_RETRY_COUNT"
  local attempt=0

  while true; do
    if flutter drive \
      --no-pub \
      --driver=test_driver/integration_test.dart \
      --target=integration_test/screenshot_test.dart \
      -d "$serial" \
      --dart-define=IS_UI_TEST=true \
      --dart-define=DEVICE_NAME="$device_tag" \
      --dart-define=LOCALE="$locale"; then
      return 0
    fi

    if [ "$attempt" -ge "$max_retry" ]; then
      echo "❌ flutter drive 失敗 (serial=$serial locale=$locale retries=$max_retry)"
      return 1
    fi

    attempt=$((attempt + 1))
    echo "⚠️  flutter drive を再試行します (${attempt}/${max_retry})"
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

run_device_capture() {
  local device_info="$1"
  IFS='|' read -r avd_name serial port <<<"$device_info"
  local device_tag
  device_tag="$(echo "$avd_name" | tr -c 'A-Za-z0-9._-' '_')"
  local -a captured_images=()

  echo "======================================"
  echo "🤖 $avd_name ($serial) を起動します"
  echo "======================================"

  adb -s "$serial" emu kill >/dev/null 2>&1 || true
  sleep 2

  emulator -avd "$avd_name" -port "$port" -no-snapshot-load -no-boot-anim >/dev/null 2>&1 &
  local emulator_pid=$!
  sleep 2
  if ! kill -0 "$emulator_pid" >/dev/null 2>&1; then
    echo "❌ $avd_name の起動に失敗しました。AVD名を確認してください。"
    return 1
  fi

  # 途中失敗時もエミュレータを確実に終了する
  trap 'cleanup_device "$serial" "$emulator_pid"' RETURN

  wait_for_boot "$serial" 300 "$emulator_pid"

  for locale in "${LOCALES[@]}"; do
    echo "--------------------------------------"
    echo "📱 $avd_name ($locale) の撮影を開始します"
    echo "--------------------------------------"

    mkdir -p "${SCREENSHOTS_ROOT}/android/$locale"

    run_flutter_drive_with_retry "$serial" "$device_tag" "$locale"

    # 並行実行でも競合しないよう、対象デバイス分のみ移動する
    if [ -d "${SCREENSHOTS_ROOT}/$locale" ]; then
      for img in "${SCREENSHOTS_ROOT}/$locale/${device_tag}_"*.png; do
        [ -e "$img" ] || continue
        mv "$img" "${SCREENSHOTS_ROOT}/android/$locale/"
      done
      rmdir "${SCREENSHOTS_ROOT}/$locale" 2>/dev/null || true
    fi

    # 画像を収集して、ループ後にまとめてアルファ除去する。
    for img in "${SCREENSHOTS_ROOT}/android/$locale/${device_tag}_"*.png; do
      [ -e "$img" ] || continue
      captured_images+=("$img")
    done
  done

  # Google Play Console要件に合わせて、最終PNGのアルファチャンネルを除去する。
  remove_alpha_via_jpeg_roundtrip "${captured_images[@]-}"

  echo "🛑 $avd_name を終了します"
  cleanup_device "$serial" "$emulator_pid"
  trap - RETURN
}

build_device_list
echo "📦 依存解決を先に実行します"
flutter pub get >/dev/null

declare -a PIDS=()
for DEVICE_INFO in "${DEVICES[@]}"; do
  run_device_capture "$DEVICE_INFO" &
  PIDS+=("$!")
done

for pid in "${PIDS[@]}"; do
  wait "$pid"
done

echo "🎉 Android向けスクリーンショットの自動撮影が完了しました！"
