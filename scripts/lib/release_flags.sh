#!/bin/bash

# リリース系スクリプトの共通フラグ解析ヘルパー。

print_unknown_option_and_exit() {
  local option="$1"
  local usage_lines="$2"
  echo "❌ 未知のオプションです: ${option}"
  printf "%s\n" "${usage_lines}"
  return 1
}

# --with-android のみを受け付ける共通解析。
# 標準出力: "true" | "false"
parse_with_android_flag() {
  local with_android="false"
  local usage_lines="$1"
  shift || true

  for arg in "$@"; do
    case "$arg" in
      --with-android)
        with_android="true"
        ;;
      *)
        print_unknown_option_and_exit "$arg" "${usage_lines}" || true
        return 1
        ;;
    esac
  done

  echo "$with_android"
  return 0
}

# upload_stores_all.sh 用の複合フラグ解析。
# 標準出力: "<with_screenshots> <with_android>"
parse_upload_flags() {
  local usage_lines="$1"
  shift || true

  local with_screenshots="false"
  local with_android="false"

  for arg in "$@"; do
    case "$arg" in
      --with-screenshots)
        with_screenshots="true"
        ;;
      --with-android)
        with_android="true"
        ;;
      *)
        print_unknown_option_and_exit "$arg" "${usage_lines}" || true
        return 1
        ;;
    esac
  done

  echo "${with_screenshots} ${with_android}"
}

# verify_screenshots.sh 用のフラグ解析。
# 標準出力: "<verify_ios> <verify_android>"
parse_verify_screenshot_flags() {
  local usage_lines="$1"
  shift || true

  local verify_ios="true"
  local verify_android="true"

  for arg in "$@"; do
    case "$arg" in
      --ios-only)
        verify_android="false"
        ;;
      --android-only)
        verify_ios="false"
        ;;
      --with-android)
        verify_android="true"
        ;;
      *)
        print_unknown_option_and_exit "$arg" "${usage_lines}" || true
        return 1
        ;;
    esac
  done

  echo "${verify_ios} ${verify_android}"
}

# check_android_fastlane_env.sh 用のモード解析。
# 標準出力: "soft" | "strict"
parse_android_env_mode() {
  local usage_lines="$1"
  local raw_mode="${2:-soft}"

  case "$raw_mode" in
    soft|strict)
      echo "$raw_mode"
      ;;
    *)
      print_unknown_option_and_exit "$raw_mode" "${usage_lines}" || true
      return 1
      ;;
  esac
}
