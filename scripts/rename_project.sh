#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

PUBSPEC_NAME=""
DISPLAY_NAME=""
APP_ID=""
DRY_RUN=false

usage() {
  cat <<'EOF'
Usage:
  bash scripts/rename_project.sh \
    --pubspec-name <new_pubspec_name> \
    --display-name <new_display_name_ja> \
    --app-id <new_application_id> \
    [--dry-run]

Example:
  bash scripts/rename_project.sh \
    --pubspec-name habit_reward \
    --display-name "習慣リワード" \
    --app-id com.sakamoto.habitreward
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --pubspec-name)
      PUBSPEC_NAME="${2:-}"
      shift 2
      ;;
    --display-name)
      DISPLAY_NAME="${2:-}"
      shift 2
      ;;
    --app-id)
      APP_ID="${2:-}"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "❌ Unknown option: $1"
      usage
      exit 1
      ;;
  esac
done

if [ -z "$PUBSPEC_NAME" ] || [ -z "$DISPLAY_NAME" ] || [ -z "$APP_ID" ]; then
  echo "❌ --pubspec-name / --display-name / --app-id は必須です。"
  usage
  exit 1
fi

if ! [[ "$PUBSPEC_NAME" =~ ^[a-z0-9_]{3,20}$ ]]; then
  echo "❌ pubspec 名は 3-20 文字の [a-z0-9_] で指定してください。"
  exit 1
fi

if ! [[ "$APP_ID" =~ ^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$ ]]; then
  echo "❌ applicationId / bundleId はドット区切り形式で指定してください。例: com.sakamoto.habitreward"
  exit 1
fi

export ROOT_DIR PUBSPEC_NAME DISPLAY_NAME APP_ID DRY_RUN

python3 - <<'PY'
import os
import re
from pathlib import Path

root = Path(os.environ["ROOT_DIR"])
new_pub = os.environ["PUBSPEC_NAME"]
new_display = os.environ["DISPLAY_NAME"]
new_app_id = os.environ["APP_ID"]
dry_run = os.environ["DRY_RUN"].lower() == "true"

pubspec = root / "pubspec.yaml"
build_gradle = root / "android/app/build.gradle.kts"
main_activity_candidates = list((root / "android/app/src/main/kotlin").rglob("MainActivity.kt"))

if not pubspec.exists():
    raise SystemExit("❌ pubspec.yaml が見つかりません。")
if not build_gradle.exists():
    raise SystemExit("❌ android/app/build.gradle.kts が見つかりません。")
if not main_activity_candidates:
    raise SystemExit("❌ MainActivity.kt が見つかりません。")

pubspec_text = pubspec.read_text(encoding="utf-8")
m = re.search(r"^name:\s*([a-z0-9_]+)\s*$", pubspec_text, flags=re.M)
if not m:
    raise SystemExit("❌ pubspec.yaml から既存 name を取得できません。")
old_pub = m.group(1)

gradle_text = build_gradle.read_text(encoding="utf-8")
m_app = re.search(r'applicationId\s*=\s*"([^"]+)"', gradle_text)
m_ns = re.search(r'namespace\s*=\s*"([^"]+)"', gradle_text)
if not m_app:
    raise SystemExit("❌ build.gradle.kts から既存 applicationId を取得できません。")
old_app_id = m_app.group(1)
old_namespace = m_ns.group(1) if m_ns else old_app_id

main_activity_path = main_activity_candidates[0]
main_activity_text = main_activity_path.read_text(encoding="utf-8")
m_pkg = re.search(r"^package\s+([A-Za-z0-9_.]+)\s*$", main_activity_text, flags=re.M)
old_kotlin_pkg = m_pkg.group(1) if m_pkg else old_namespace
new_kotlin_pkg = new_app_id

targets = [
    root / "pubspec.yaml",
    root / "android/app/build.gradle.kts",
    root / "ios/Runner.xcodeproj/project.pbxproj",
    root / "ios/fastlane/Fastfile",
    root / "ios/fastlane/Appfile",
    root / "android/fastlane/.env.default",
    root / "android/fastlane/.env",
    root / "test/widget_test.dart",
    root / "integration_test/screenshot_test.dart",
    root / ".vscode/launch.json",
    root / "README_STORE.md",
]

def replace_file(path: Path):
    if not path.exists():
        return
    text = path.read_text(encoding="utf-8")
    original = text

    if path.name == "pubspec.yaml":
        text = re.sub(r"^name:\s*[a-z0-9_]+\s*$", f"name: {new_pub}", text, flags=re.M)

    # package import の固定名を置換
    text = text.replace(f"package:{old_pub}/", f"package:{new_pub}/")
    text = text.replace(old_app_id, new_app_id)
    text = text.replace(old_namespace, new_app_id)

    # 表示名変更（Android strings / iOS InfoPlist.strings）
    if path.match("**/strings.xml") and "<string name=\"app_name\">" in text:
        text = re.sub(
            r"(<string name=\"app_name\">)(.*?)(</string>)",
            rf"\1{new_display}\3",
            text,
        )
    if path.name == "Info.plist":
        text = re.sub(r"(<key>CFBundleDisplayName</key>\s*<string>)(.*?)(</string>)", rf"\1{new_display}\3", text, flags=re.S)
        text = re.sub(r"(<key>CFBundleName</key>\s*<string>)(.*?)(</string>)", rf"\1{new_display}\3", text, flags=re.S)
    if path.name == "InfoPlist.strings":
        text = re.sub(r'("CFBundleDisplayName"\s*=\s*").*?(";\s*)', rf'\1{new_display}\2', text)

    if text != original and not dry_run:
        path.write_text(text, encoding="utf-8")

for t in targets:
    replace_file(t)

# iOS ローカライズ display name ファイル群を更新
for plist_strings in (root / "ios/Runner").glob("*.lproj/InfoPlist.strings"):
    replace_file(plist_strings)

# Android app_name を更新
for strings_xml in (root / "android/app/src/main/res").glob("**/strings.xml"):
    replace_file(strings_xml)

# MainActivity package 行更新 + ディレクトリ移動
new_activity_rel = Path("android/app/src/main/kotlin") / Path(new_kotlin_pkg.replace(".", "/")) / "MainActivity.kt"
new_activity = root / new_activity_rel
updated_activity = re.sub(r"^package\s+[A-Za-z0-9_.]+\s*$", f"package {new_kotlin_pkg}", main_activity_text, flags=re.M)

if not dry_run:
    new_activity.parent.mkdir(parents=True, exist_ok=True)
    new_activity.write_text(updated_activity, encoding="utf-8")
    if main_activity_path.resolve() != new_activity.resolve():
        main_activity_path.unlink(missing_ok=True)
        # 旧ディレクトリを空なら掃除
        cur = main_activity_path.parent
        stop = (root / "android/app/src/main/kotlin").resolve()
        while cur.resolve() != stop and cur.exists():
            try:
                cur.rmdir()
            except OSError:
                break
            cur = cur.parent

print("===== rename_project summary =====")
print(f"old pubspec name : {old_pub}")
print(f"new pubspec name : {new_pub}")
print(f"old app id       : {old_app_id}")
print(f"new app id       : {new_app_id}")
print(f"display name     : {new_display}")
print(f"dry run          : {dry_run}")
print(f"main activity    : {new_activity_rel}")
PY

if [ "$DRY_RUN" = true ]; then
  echo "✅ dry-run 完了（ファイル変更なし）"
  exit 0
fi

cd "$ROOT_DIR"
flutter pub get >/dev/null
flutter gen-l10n >/dev/null
echo "✅ 置換完了。続けて flutter analyze を推奨します。"
