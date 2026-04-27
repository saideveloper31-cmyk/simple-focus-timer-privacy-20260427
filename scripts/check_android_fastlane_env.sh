#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/scripts/lib/release_exit_codes.sh"
source "$ROOT_DIR/scripts/lib/release_flags.sh"
source "$ROOT_DIR/scripts/lib/release_messages.sh"
ENV_FILE="$ROOT_DIR/android/fastlane/.env"
MODE_USAGE=$'   使用例: bash scripts/check_android_fastlane_env.sh soft\n   使用例: bash scripts/check_android_fastlane_env.sh strict'
if ! MODE="$(parse_android_env_mode "$MODE_USAGE" "${1:-soft}")"; then
  exit "$EXIT_INVALID_ARGUMENT"
fi

msg_info "Android fastlane env check..."

if [ ! -f "$ENV_FILE" ]; then
  msg_error ".env が見つかりません: $ENV_FILE"
  echo "   先に android/fastlane/.env.default を .env にコピーして設定してください。"
  exit "$EXIT_RUNTIME_ERROR"
fi

set -a
# shellcheck disable=SC1090
source "$ENV_FILE"
set +a

require_var() {
  local key="$1"
  local val="${!key:-}"
  if [ -z "$val" ]; then
    msg_error "必須環境変数が空です: $key"
    exit "$EXIT_RUNTIME_ERROR"
  fi
}

require_var "SUPPLY_JSON_KEY"
require_var "SUPPLY_PACKAGE_NAME"

if [ ! -f "$SUPPLY_JSON_KEY" ]; then
  if [ "$MODE" = "strict" ]; then
    msg_error "SUPPLY_JSON_KEY のファイルが見つかりません: $SUPPLY_JSON_KEY"
    exit "$EXIT_RUNTIME_ERROR"
  fi
  msg_warn "SUPPLY_JSON_KEY のファイルが見つかりません（アップロード時は要設定）: $SUPPLY_JSON_KEY"
fi

if [[ "$SUPPLY_PACKAGE_NAME" != *.* ]]; then
  msg_error "SUPPLY_PACKAGE_NAME が applicationId 形式ではありません: $SUPPLY_PACKAGE_NAME"
  exit "$EXIT_RUNTIME_ERROR"
fi

msg_success "OK"

