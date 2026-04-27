#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

# ロケールを分割して並列実行する（注意: 安定性重視時は非推奨）
#
# 使い方:
#   ALLOW_PARALLEL_SCREENSHOTS=true bash scripts/generate_screenshots_locales_parallel.sh ios 3
#   ALLOW_PARALLEL_SCREENSHOTS=true bash scripts/generate_screenshots_locales_parallel.sh android 3
#
# 備考:
# - 生成物は一旦 screenshots_tmp/* に出して最後に screenshots/ に集約する。
# - iOS/Android ともに、ロケールごとの処理は直列だが、グループが並列になる。

platform="${1:-ios}"          # ios | android
groups="${2:-1}"              # 並列グループ数（既定は直列）
max_groups=8

if [ "$groups" -gt 1 ] && [ "${ALLOW_PARALLEL_SCREENSHOTS:-false}" != "true" ]; then
  echo "❌ 並列実行は既定で無効です（安定性優先）。"
  echo "   並列にする場合のみ ALLOW_PARALLEL_SCREENSHOTS=true を付けて再実行してください。"
  echo "   例: ALLOW_PARALLEL_SCREENSHOTS=true bash scripts/generate_screenshots_locales_parallel.sh ios 3"
  exit 1
fi

if [ "$groups" -lt 1 ] || [ "$groups" -gt "$max_groups" ]; then
  echo "❌ groups は 1〜${max_groups} の範囲で指定してください: $groups"
  exit 1
fi

if [ "$platform" != "ios" ] && [ "$platform" != "android" ]; then
  echo "❌ platform は ios / android を指定してください: $platform"
  exit 1
fi

# 既定ロケール（元スクリプトと合わせる）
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

tmp_root="screenshots_tmp/${platform}"
final_root="screenshots/${platform}"

rm -rf "$tmp_root"
mkdir -p "$tmp_root"

echo "🚀 locales=${#LOCALES[@]} groups=${groups} platform=${platform}"

declare -a PIDS=()

for ((g = 0; g < groups; g++)); do
  # round-robin でロケールを振り分け
  group_locales=()
  for ((i = 0; i < ${#LOCALES[@]}; i++)); do
    if [ $((i % groups)) -eq "$g" ]; then
      group_locales+=("${LOCALES[$i]}")
    fi
  done

  if [ "${#group_locales[@]}" -eq 0 ]; then
    continue
  fi

  group_dir="${tmp_root}/group_${g}"
  mkdir -p "$group_dir"

  echo "== group_${g} locales (${#group_locales[@]}) =="
  printf '  - %s\n' "${group_locales[@]}"

  # スペース区切りで渡す
  LOCALES_OVERRIDE="${group_locales[*]}"

  if [ "$platform" = "ios" ]; then
    (SCREENSHOTS_ROOT="$group_dir" CLEAN_OUTPUT="false" LOCALES_OVERRIDE="$LOCALES_OVERRIDE" bash generate_screenshots.sh) &
  else
    (SCREENSHOTS_ROOT="$group_dir" CLEAN_OUTPUT="false" LOCALES_OVERRIDE="$LOCALES_OVERRIDE" bash generate_screenshots_android.sh) &
  fi
  PIDS+=("$!")
done

for pid in "${PIDS[@]}"; do
  wait "$pid"
done

echo "📦 merging into ${final_root}"
rm -rf "$final_root"
mkdir -p "$final_root"

# group_* 配下のスクショを集約（locale フォルダ単位でコピー）
for group_dir in "$tmp_root"/group_*/"$platform"/*; do
  [ -d "$group_dir" ] || continue
  locale="$(basename "$group_dir")"
  mkdir -p "${final_root}/${locale}"
  cp -R "$group_dir/"* "${final_root}/${locale}/" >/dev/null 2>&1 || true
done

echo "✅ done: ${final_root}"

