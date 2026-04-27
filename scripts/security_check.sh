#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "🔎 Security scan started..."

has_error=0

scan() {
  local title="$1"
  local pattern="$2"
  echo ""
  echo "== $title =="
  if grep -RInE \
    --exclude-dir=build \
    --exclude-dir=.dart_tool \
    --exclude-dir=screenshots \
    --exclude-dir=store_metadata \
    --exclude-dir=ios/Pods \
    --exclude-dir=.git \
    -e "$pattern" .; then
    has_error=1
  else
    echo "OK"
  fi
}

# 鍵・トークン類の代表パターン
scan "Private key block" '-----BEGIN (RSA|EC|OPENSSH|PRIVATE) KEY-----'
scan "GitHub token" 'ghp_[0-9A-Za-z]{36}|github_pat_[0-9A-Za-z_]{20,}'
scan "AWS access key" 'AKIA[0-9A-Z]{16}'
scan "Google API key like string" 'AIza[0-9A-Za-z\-_]{35}'
scan "Hardcoded secret assignments" '(api[_-]?key|secret|token|password)\s*[:=]\s*["'"'"'][^"'"'"']+["'"'"']'

if [ "$has_error" -ne 0 ]; then
  echo ""
  echo "❌ Potential secrets found. Please remove or move to env vars."
  exit 1
fi

echo ""
echo "✅ Security scan passed."
