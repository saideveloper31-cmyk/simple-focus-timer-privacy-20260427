#!/bin/bash

set -euo pipefail
shopt -s nullglob

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/lib/release_exit_codes.sh"
source "$SCRIPT_DIR/scripts/lib/release_flags.sh"
source "$SCRIPT_DIR/scripts/lib/release_messages.sh"

MIN_FILES_PER_LOCALE="${MIN_FILES_PER_LOCALE:-3}"
MIN_FILE_SIZE_BYTES="${MIN_FILE_SIZE_BYTES:-30000}"
REQUIRE_NO_ALPHA="${REQUIRE_NO_ALPHA:-true}"
VERIFY_USAGE=$'   使用例: ./verify_screenshots.sh\n   使用例: ./verify_screenshots.sh --ios-only\n   使用例: ./verify_screenshots.sh --android-only'
if ! VERIFY_FLAGS_RESULT="$(parse_verify_screenshot_flags "$VERIFY_USAGE" "$@")"; then
  exit "$EXIT_INVALID_ARGUMENT"
fi
read -r VERIFY_IOS VERIFY_ANDROID <<< "$VERIFY_FLAGS_RESULT"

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
# 例: LOCALES_OVERRIDE="ja" bash verify_screenshots.sh --ios-only
if [ -n "${LOCALES_OVERRIDE:-}" ]; then
  read -r -a LOCALES <<<"${LOCALES_OVERRIDE}"
fi

verify_platform() {
  local platform="$1"
  local base_dir="screenshots/$platform"
  local has_error=0

  if [ ! -d "$base_dir" ]; then
    msg_error "ディレクトリが見つかりません: $base_dir"
    return 1
  fi

  for locale in "${LOCALES[@]}"; do
    local locale_dir="$base_dir/$locale"
    local files=("$locale_dir"/*.png)
    local count="${#files[@]}"

    if [ ! -d "$locale_dir" ]; then
      msg_error "[$platform] localeディレクトリなし: $locale_dir"
      has_error=1
      continue
    fi

    if [ "$count" -lt "$MIN_FILES_PER_LOCALE" ]; then
      msg_error "[$platform] $locale の枚数不足: ${count} (< $MIN_FILES_PER_LOCALE)"
      has_error=1
      continue
    fi

    for img in "${files[@]}"; do
      local size
      size="$(stat -f%z "$img")"
      if [ "$size" -lt "$MIN_FILE_SIZE_BYTES" ]; then
        msg_error "[$platform] $img のサイズが小さすぎます: ${size} bytes"
        has_error=1
      fi

      if [ "$REQUIRE_NO_ALPHA" = "true" ]; then
        local has_alpha
        has_alpha="$(sips -g hasAlpha "$img" 2>/dev/null | awk -F': ' '/hasAlpha/ {print $2; exit}')"
        if [ "$has_alpha" = "yes" ] || [ "$has_alpha" = "true" ]; then
          msg_error "[$platform] $img にアルファチャンネルが残っています"
          has_error=1
        fi
      fi
    done

    msg_success "[$platform] $locale: ${count} files"
  done

  return "$has_error"
}

if [ "$VERIFY_IOS" = true ]; then
  verify_platform "ios"
fi
if [ "$VERIFY_ANDROID" = true ]; then
  verify_platform "android"
fi
msg_done "スクリーンショット検証が完了しました。"
