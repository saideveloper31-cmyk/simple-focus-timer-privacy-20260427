#!/bin/bash

# リリース系スクリプトの共通ログ出力。

msg_info() {
  echo "ℹ️ $*"
}

msg_step() {
  echo "🚀 $*"
}

msg_success() {
  echo "✅ $*"
}

msg_warn() {
  echo "⚠️  $*"
}

msg_error() {
  echo "❌ $*"
}

msg_done() {
  echo "🎉 $*"
}
