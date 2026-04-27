#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OWNER="${1:-}"
REPO="${2:-}"
VISIBILITY="${3:-public}" # public or private
WORK_DIR="$ROOT_DIR/.privacy_pages_publish_tmp"
REPO_CREATED="false"

if [ -z "$OWNER" ] || [ -z "$REPO" ]; then
  echo "Usage: bash scripts/github_pages_first_setup.sh <github-owner> <repo-name> [public|private]"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "❌ gh command is required. Install GitHub CLI first."
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "❌ git command is required."
  exit 1
fi

cd "$ROOT_DIR"

bash "$ROOT_DIR/scripts/generate_privacy_policy.sh"

if ! gh auth status >/dev/null 2>&1; then
  echo "❌ GitHub CLI is not authenticated. Run: gh auth login"
  exit 1
fi

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/docs" "$WORK_DIR/.github/workflows"

# GitHub へはプライバシーポリシー公開に必要な最小ファイルのみ配置する。
cp "$ROOT_DIR/docs/index.html" "$WORK_DIR/docs/index.html"
cp "$ROOT_DIR/docs/privacy_policy_en.html" "$WORK_DIR/docs/privacy_policy_en.html"
cp "$ROOT_DIR/.github/workflows/deploy-privacy-policy.yml" \
  "$WORK_DIR/.github/workflows/deploy-privacy-policy.yml"

cat >"$WORK_DIR/README.md" <<EOF
# Privacy Policy Site

This repository hosts the privacy policy page for store submission.

- /docs/privacy_policy_en.html
- /docs/index.html
EOF

cd "$WORK_DIR"
git init
git add .
git commit -m "Publish privacy policy site"

if gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
  echo "✅ 既存リポジトリを使用します: $OWNER/$REPO"
else
  echo "ℹ️ リポジトリが見つからないため新規作成します: $OWNER/$REPO ($VISIBILITY)"
  gh repo create "$OWNER/$REPO" --"$VISIBILITY" >/dev/null
  REPO_CREATED="true"
  echo "✅ リポジトリを作成しました: https://github.com/$OWNER/$REPO"
fi

git remote add origin "https://github.com/$OWNER/$REPO.git"
git branch -M main
git push -u origin main

if gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1; then
  echo "✅ GitHub Pages は既に有効です"
else
  echo "ℹ️ GitHub Pages を有効化します（build_type=workflow）"
  gh api -X POST "repos/$OWNER/$REPO/pages" -f build_type=workflow >/dev/null
  echo "✅ GitHub Pages を有効化しました"
fi

cd "$ROOT_DIR"
rm -rf "$WORK_DIR"

echo ""
echo "✅ Initial setup completed (privacy-policy files only)."
echo "   repo created: $REPO_CREATED"
echo "Next step:"
echo "1) Open https://github.com/$OWNER/$REPO/actions/workflows/deploy-privacy-policy.yml"
echo "2) Run workflow_dispatch once if needed"
echo "3) Your policy URL will be:"
echo "   https://$OWNER.github.io/$REPO/privacy_policy_en.html"
echo ""
echo "Use this env when generating metadata:"
echo "export GITHUB_PAGES_BASE_URL=\"https://$OWNER.github.io/$REPO\""
