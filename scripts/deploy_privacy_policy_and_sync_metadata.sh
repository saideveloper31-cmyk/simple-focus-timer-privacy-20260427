#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$ROOT_DIR/.privacy_pages_sync_tmp"
WORKFLOW_FILE="deploy-privacy-policy.yml"
DEFAULT_REPO_NAME="${DEFAULT_REPO_NAME:-template-privacy-policy}"

OWNER="${1:-}"
REPO="${2:-}"
VISIBILITY="${3:-public}" # public / private
REPO_CREATED="false"

require_command() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "❌ 必須コマンドが見つかりません: $cmd"
    exit 1
  fi
}

upsert_env_var() {
  local file="$1"
  local key="$2"
  local value="$3"
  mkdir -p "$(dirname "$file")"
  touch "$file"

  python3 - "$file" "$key" "$value" <<'PY'
from pathlib import Path
import sys

target = Path(sys.argv[1])
key = sys.argv[2]
value = sys.argv[3]

lines = target.read_text(encoding="utf-8").splitlines()
needle = f"{key}="
updated = False
out = []

for line in lines:
    if line.startswith(needle):
        out.append(f'{key}="{value}"')
        updated = True
    else:
        out.append(line)

if not updated:
    if out and out[-1].strip() != "":
        out.append("")
    out.append(f'{key}="{value}"')

target.write_text("\n".join(out) + "\n", encoding="utf-8")
PY
}

resolve_owner_repo() {
  if [ -n "$OWNER" ] && [ -n "$REPO" ]; then
    return 0
  fi

  # ownerのみ指定時は、repoを既定名で補完する
  if [ -n "$OWNER" ] && [ -z "$REPO" ]; then
    REPO="$DEFAULT_REPO_NAME"
    return 0
  fi

  # 引数省略時は gh のデフォルトrepo設定を優先。なければ user + 既定repo名を使う
  local name_with_owner
  name_with_owner="$(gh repo view --json nameWithOwner --jq '.nameWithOwner' 2>/dev/null || true)"
  if [ -n "$name_with_owner" ]; then
    OWNER="${name_with_owner%%/*}"
    REPO="${name_with_owner##*/}"
    return 0
  fi

  OWNER="$(gh api user --jq '.login' 2>/dev/null || true)"
  if [ -z "$OWNER" ] || [ "$OWNER" = "null" ]; then
    echo "❌ GitHubユーザーを特定できませんでした。"
    echo "   例: bash scripts/deploy_privacy_policy_and_sync_metadata.sh <owner> <repo>"
    exit 1
  fi
  REPO="$DEFAULT_REPO_NAME"
}

ensure_repo_exists() {
  if gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
    echo "✅ 既存リポジトリを使用します: $OWNER/$REPO"
    return 0
  fi

  echo "ℹ️ リポジトリが見つからないため新規作成します: $OWNER/$REPO ($VISIBILITY)"
  gh repo create "$OWNER/$REPO" --"$VISIBILITY" >/dev/null
  REPO_CREATED="true"
  echo "✅ リポジトリを作成しました: https://github.com/$OWNER/$REPO"
}

ensure_pages_enabled() {
  if gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1; then
    echo "✅ GitHub Pages は有効です"
    return 0
  fi

  echo "ℹ️ GitHub Pages を有効化します（build_type=workflow）"
  gh api -X POST "repos/$OWNER/$REPO/pages" -f build_type=workflow >/dev/null
  echo "✅ GitHub Pages を有効化しました"
}

wait_for_deploy_run() {
  local owner="$1"
  local repo="$2"
  local previous_run_id="$3"
  local run_id=""

  echo "🚀 GitHub Actions デプロイをトリガーします"
  gh workflow run "$WORKFLOW_FILE" --repo "$owner/$repo" --ref main >/dev/null

  # 新しい run が出るまで待機
  for _ in $(seq 1 60); do
    sleep 2
    run_id="$(
      gh run list \
        --repo "$owner/$repo" \
        --workflow "$WORKFLOW_FILE" \
        --branch main \
        --limit 1 \
        --json databaseId \
        --jq '.[0].databaseId // 0'
    )"
    if [ "$run_id" -gt "$previous_run_id" ]; then
      break
    fi
  done

  if [ -z "$run_id" ] || [ "$run_id" -le "$previous_run_id" ]; then
    echo "❌ デプロイworkflowの起動を確認できませんでした。"
    exit 1
  fi

  echo "⏳ デプロイ完了を待機中..."
  gh run watch "$run_id" --repo "$owner/$repo" --exit-status
}

require_command gh
require_command git
require_command fastlane
require_command python3

if ! gh auth status >/dev/null 2>&1; then
  echo "❌ GitHub CLI が未ログインです。先に gh auth login を実行してください。"
  exit 1
fi

resolve_owner_repo
ensure_repo_exists

echo "📝 プライバシーポリシーを再生成します"
bash "$ROOT_DIR/scripts/generate_privacy_policy.sh"

echo "📥 公開用リポジトリを同期します"
rm -rf "$WORK_DIR"
trap 'rm -rf "$WORK_DIR"' EXIT
gh repo clone "$OWNER/$REPO" "$WORK_DIR" -- --depth 1 >/dev/null

cd "$WORK_DIR"
if git rev-parse --verify main >/dev/null 2>&1; then
  git checkout main >/dev/null 2>&1
else
  git checkout -b main >/dev/null 2>&1
fi

mkdir -p docs .github/workflows
cp "$ROOT_DIR/docs/index.html" docs/index.html
cp "$ROOT_DIR/docs/privacy_policy_en.html" docs/privacy_policy_en.html
cp "$ROOT_DIR/.github/workflows/deploy-privacy-policy.yml" ".github/workflows/deploy-privacy-policy.yml"

git add docs/index.html docs/privacy_policy_en.html .github/workflows/deploy-privacy-policy.yml
if git diff --cached --quiet; then
  echo "ℹ️ 公開ファイルに差分がないため、pushはスキップします。"
else
  git commit -m "Update privacy policy site" >/dev/null
  git push origin main >/dev/null
  echo "✅ GitHub へ push しました。"
fi

ensure_pages_enabled

previous_run_id="$(
  gh run list \
    --repo "$OWNER/$REPO" \
    --workflow "$WORKFLOW_FILE" \
    --branch main \
    --limit 1 \
    --json databaseId \
    --jq '.[0].databaseId // 0'
)"

wait_for_deploy_run "$OWNER" "$REPO" "$previous_run_id"

page_url="$(gh api "repos/$OWNER/$REPO/pages" --jq '.html_url' 2>/dev/null || true)"
if [ -z "$page_url" ] || [ "$page_url" = "null" ]; then
  page_url="https://$OWNER.github.io/$REPO/"
fi

github_pages_base_url="${page_url%/}"
privacy_policy_url="$github_pages_base_url/privacy_policy_en.html"

echo "🔗 取得した公開URL: $privacy_policy_url"

upsert_env_var "$ROOT_DIR/ios/fastlane/.env" "GITHUB_PAGES_BASE_URL" "$github_pages_base_url"
upsert_env_var "$ROOT_DIR/android/fastlane/.env" "GITHUB_PAGES_BASE_URL" "$github_pages_base_url"

echo "🧾 store_metadata を再生成します（iOS/Android）"
(
  cd "$ROOT_DIR/ios"
  fastlane ios generate_metadata_only >/dev/null
)
(
  cd "$ROOT_DIR/android"
  fastlane android generate_metadata_only >/dev/null
)

echo ""
echo "✅ 完了"
echo "  - repo: $OWNER/$REPO (created=$REPO_CREATED)"
echo "  - GITHUB_PAGES_BASE_URL: $github_pages_base_url"
echo "  - privacy_policy_url:    $privacy_policy_url"
echo "  - updated: ios/fastlane/.env, android/fastlane/.env"
echo "  - regenerated: store_metadata/*/privacy_policy_url.txt"
