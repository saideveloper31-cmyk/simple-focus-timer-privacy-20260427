# Flutter 最小テンプレート（広告 + 多言語化）

このテンプレートは、iOS/Android向けに以下を最小構成で残しています。

- Material 3 ベースの1画面UI
- Banner / Interstitial / Rewarded 広告（起動時広告は非採用）
- 50言語対応の `gen-l10n` 多言語化
- スクリーンショット自動撮影（`generate_screenshots.sh` / `generate_screenshots_android.sh` / `generate_screenshots_all.sh`）
- App Store Connect アップロード（`ios/fastlane/`）
- Google Play Console アップロード（`android/fastlane/`）
- ストア同時アップロード（`upload_stores_all.sh`）

## フォルダ構成（整理後）

- `lib/main.dart`: アプリ起点とホーム画面
- `lib/core/ads/`: 広告ID管理と各広告マネージャー
- `lib/l10n/`: ARB と生成済みローカライズDart
- `integration_test/screenshot_test.dart`: スクリーンショット撮影テスト
- `test_driver/integration_test.dart`: `flutter drive` 用ドライバー
- `ios/fastlane/`: App Store Connect メタデータ/スクショアップロード
- `android/fastlane/`: Play Console メタデータ/スクショアップロード

## 初期セットアップ

1. テンプレ複製後に識別子を一括変更
   - `bash scripts/rename_project.sh --pubspec-name <new_pubspec_name> --display-name "<日本語アプリ名>" --app-id <com.sakamoto.xxx>`
2. `ad_setup.dart` の本番広告IDを設定（必要時）
3. `flutter pub get`
4. `flutter gen-l10n`

## テンプレから新規アプリを始める（最短ルート）

1. **プロジェクト名/IDを変更**
   - `bash scripts/rename_project.sh --pubspec-name <new_pubspec_name> --display-name "<日本語アプリ名>" --app-id <com.example.app>`
2. **Fastlane の `.env` を作成（雛形から）**
   - iOS: `cp ios/fastlane/.env.default ios/fastlane/.env`
   - Android: `cp android/fastlane/.env.default android/fastlane/.env`
   - 必要に応じて `.env` の値を上書き（連絡先、Package 名、JSONキーなど）
3. **一括チェック（推奨）**
   - `bash scripts/release_preflight.sh`
   - Android も含める場合のみ `bash scripts/release_preflight.sh --with-android`
4. **生成物の掃除（必要時）**
   - `bash scripts/cleanup_generated.sh`

## デバッグ起動（実機優先回避）

- 接続中の実機がある環境では `flutter run` を直接実行すると実機が選ばれる場合があります。
- テンプレートには仮想端末を強制ターゲットにするスクリプトを同梱しています。
  - iOS Simulator: `bash scripts/run_debug_ios_simulator.sh`
  - Android Emulator: `bash scripts/run_debug_android_emulator.sh`
- 必要に応じて環境変数で端末を指定可能です。
  - `IOS_DEVICE_NAME="iPhone 16 Pro" bash scripts/run_debug_ios_simulator.sh`
  - `ANDROID_AVD_NAME="Pixel_8_API_36_1_ARM64" bash scripts/run_debug_android_emulator.sh`

## Android申請時の自動アップロード

1. `generate_screenshots_android.sh` で申請用スクリーンショットを生成
2. `android/fastlane/.env.default` を `.env` として複製し、`SUPPLY_JSON_KEY` / `SUPPLY_PACKAGE_NAME` を設定
3. `cd android && fastlane android upload_all`

補足:
- `bash scripts/release_preflight.sh` は `.env` の設定漏れを **警告（soft）** で検知します。
- `./upload_stores_all.sh` はアップロード前に `.env` を **厳格（strict）** チェックし、サービスアカウントJSONのパス誤りなどを早期に止めます。

更新時（リリースノートのみ更新）は以下を実行:

- `cd android && fastlane android upload_all`

## iOS/Androidを1コマンドでスクショ撮影

- `./generate_screenshots_all.sh`（既定: iOS のみ）
- Android も撮影する場合のみ `./generate_screenshots_all.sh --with-android`
- 既定運用では iOS を優先し、Android 撮影は Google Play 申請時にのみ実行します。
- 依存解決は先頭で1回のみ実行し、`flutter drive --no-pub` で再ビルド時間を削減しています。
- `SCREENSHOT_RETRY_COUNT=1`（既定）で、各ロケールの撮影失敗時に1回だけ自動再試行します。
- iOS は `generate_screenshots.sh` 実行時に Simulator を自動起動し、起動完了まで待機してから撮影します。
- **iPhone + iPad の高速化**: 既定（`IOS_DEVICE_SET=both`）ではシミュレータを **同時に起動して並列撮影**します（`IOS_PARALLEL_DEVICES` 未指定時はデバイス台数に合わせる）。負荷で不安定な場合のみ `IOS_PARALLEL_DEVICES=1` で直列にしてください。
- **Google Play 提出向け（推奨）**: Android は `generate_screenshots_android.sh` 内の `PREFERRED_AVDS` に、**スマホ用 AVD とタブレット用 AVD** を用意すると、自動で両方を起動して **スマホ＋タブレット併用**で撮影します（例: `Pixel_8_Pro_API_35` と `Pixel_Tablet_API_35`、または Studio 既定の `Medium_Phone_*` / `Medium_Tablet_*`）。優先名が未インストールの場合も、インストール済み一覧から **スマホ1台＋タブレット1台** を選ぶようになっています。
- 出力先:
  - iOS: `screenshots/ios/[locale]/`
  - Android: `screenshots/android/[locale]/`

### スクショ撮影の高速化（ロケール分割並列）

ロケール数が多い場合は、ロケールを分割して並列撮影すると大幅に短縮できます。

- iOS: `bash scripts/generate_screenshots_locales_parallel.sh ios 4`
- Android: `bash scripts/generate_screenshots_locales_parallel.sh android 3`

### スクリーンショット生成後の自動検証

- `./verify_screenshots.sh`
- 各言語ごとの画像枚数と最小ファイルサイズを機械チェックします。

## App Store Connect / Google Play を1コマンドでアップロード

- 既定（iOSのみ、全メタデータ更新）:
  - `./upload_stores_all.sh`
- スクショを撮影してからアップロード（iOSのみ）:
  - `./upload_stores_all.sh --with-screenshots`
- Android も同時申請する場合（明示指定）:
  - `./upload_stores_all.sh --with-android`
  - `./upload_stores_all.sh --with-android --with-screenshots`
- 互換入力として `new` / `update` も受け付けますが、内部処理は統一レーン（`upload_all`）で動作します。
- 実行内容:
  - iOS: `fastlane ios upload_all`（常に全メタデータ更新。スクショはオプション連動）
  - Android（`--with-android` 指定時のみ）: `fastlane android upload_all`（常に全メタデータ更新。スクショはオプション連動）
- 事前準備:
  - Android を申請する場合のみ `android/fastlane/.env.default` を `android/fastlane/.env` にコピーして値を設定

### 終了コード（CI向け）

- `0`: 正常終了
- `1`: 実行時エラー（外部コマンド失敗、必須ファイル不足、環境不備など）
- `2`: 引数/入力エラー（未知オプション、不正モード指定など）

主要スクリプト（`upload_stores_all.sh` / `generate_screenshots_all.sh` / `verify_screenshots.sh` / `scripts/release_preflight.sh` / `scripts/check_android_fastlane_env.sh`）で共通仕様です。

## ストアメタデータ自動生成

- `fastlane ios upload_all` 実行時に、`store_metadata/[言語コード]/` を自動生成
- `fastlane android upload_all` 実行時にも同様に自動生成
- iOS/Android とも、ストア文字数制限を超える文言はアップロード前に自動調整（トリム）します。
- アップロードせず生成だけ行う場合:
  - `cd ios && fastlane ios generate_metadata_only`
  - `cd android && fastlane android generate_metadata_only`
- 生成ファイル:
  - `app_name.txt`
  - `subtitle.txt`
  - `promotional_text.txt`（iOS）
  - `short_description.txt`
  - `full_description.txt`
  - `keywords.txt`
  - `release_notes.txt`
  - `privacy_policy_url.txt`（iOS/Android 申請情報の管理用）
  - `support_url.txt` / `marketing_url.txt` / `primary_category.txt` / `secondary_category.txt`（iOS）
  - `default_language.txt` / `app_category.txt` / `contact_email.txt` / `contact_phone.txt` / `contact_website.txt`（Android）
  - `ads_declaration.txt` / `data_safety_note.txt` / `content_rating_note.txt` / `target_audience_note.txt`（Android）
  - `store_metadata/_submission/ios|android/*.txt`（審査フォーム入力補助の共通テンプレート）
- 一覧サマリーは `README_STORE.md` に自動出力

### ASO文言 A/B ひな形生成

- `bash scripts/generate_aso_variants.sh`
- `store_metadata_variants/variant_a|variant_b/` に、タイトル/サブタイトル/短文説明の比較用ファイルを生成します。
- 採用案を Fastlane のメタデータ定義へ反映して運用します。

## GitHub Pages でプライバシーポリシー公開

### 1) ポリシー自動生成

- `bash scripts/generate_privacy_policy.sh`
- 出力:
  - `docs/privacy_policy_en.md`
  - `docs/privacy_policy_en.html`
  - `docs/index.html`

環境変数で app 名や連絡先を差し替え可能:

- `APP_NAME`（例: `Template`）
- `SUPPORT_EMAIL`（例: `support@example.com`）

### 2) GitHub 初期設定（初回のみ）

1. `gh auth login`
2. `bash scripts/github_pages_first_setup.sh <GitHubユーザー名> <リポジトリ名>`
3. スクリプトがリポジトリ存在チェックを行い、未作成なら自動で新規作成します
4. GitHub Pages も自動有効化（`build_type=workflow`）します

このスクリプトは **GitHub へプライバシーポリシー関連ファイルのみ**（`docs/index.html`, `docs/privacy_policy_en.html`, Pages workflow）を push します。  
以後は `main` ブランチに `docs/privacy_policy_en.html` を push すると、自動で公開更新されます。

### 3) 公開URLを Fastlane メタデータへ反映

iOS Fastlane は `GITHUB_PAGES_BASE_URL` を参照して `privacy_policy_url.txt` を出力します。

```bash
export GITHUB_PAGES_BASE_URL="https://<GitHubユーザー名>.github.io/<リポジトリ名>"
cd ios && fastlane ios generate_metadata_only
```

生成されるURL例:

- `https://<GitHubユーザー名>.github.io/<リポジトリ名>/privacy_policy_en.html`

### 3.1) デプロイ→URL取得→メタデータ反映を自動化（推奨）

以下の1コマンドで、**リポジトリ存在チェック（未作成なら自動新規作成）**と **GitHub Pages へのデプロイ完了待ち**まで行い、取得した公開URLを iOS/Android の Fastlane `.env` に保存した上で `store_metadata` を再生成します。

```bash
bash scripts/deploy_privacy_policy_and_sync_metadata.sh <GitHubユーザー名> <リポジトリ名>
```

実行内容:
- `docs/privacy_policy_en.html` / `docs/index.html` を生成
- GitHub リポジトリへ反映して Pages デプロイを待機
- 公開URLを取得して `GITHUB_PAGES_BASE_URL` を更新
  - `ios/fastlane/.env`
  - `android/fastlane/.env`
- `fastlane ios/android generate_metadata_only` を実行し、`store_metadata/*/privacy_policy_url.txt` を更新

> 事前に `gh auth login` が必要です。

### 3.2) 認証情報の安全運用（推奨）

- `.p8` は **リポジトリ外** に置き、`ios/fastlane/.env` に絶対パスで設定する
- `ios/fastlane/.env.default` は雛形のみを保持し、実値は書かない
- 公開前に以下を実行:

```bash
bash scripts/security_check.sh
```

### 4) AI用プロンプト雛形

- 統合版: `prompts/flutter_store_release_prompt.md`

## 多言語（ARB）翻訳の安全運用

- **プレースホルダ**（例: `{count}`）は翻訳で壊すとクラッシュ/表示崩れにつながるため、必ず保持する。
- 英語残存（`app_en.arb` と完全一致）を段階的に埋めたい場合:
  - `python3 scripts/check_release_quality.py --details-english-matches`
  - `.venv_translate/bin/python scripts/auto_translate_arb_english_matches.py --locales ar fr ru th vi ms tl ur bn fa uk ro cs sv he hu el nb da fi bg sr hr sk lt sl ca eu gl et lv af sq mk kk uz --max-keys-per-locale 40 --report scripts/translate_report.json`
  - 既定では **プレースホルダ付き文言は翻訳対象から除外**され、事故が起きにくい設定になっています。
