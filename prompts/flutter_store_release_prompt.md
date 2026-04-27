# Flutter Store Release Prompt（テンプレート標準）

このドキュメントは **本リポジトリ（テンプレート）における「新規アプリ開発」と「ストア申請準備」の唯一の標準手順**である。  
新規アプリの依頼を受けたときは、**毎回この順序・チェック項目で均一に進める**（省略・飛ばしはしない。危険操作・公開操作は別途ユーザー確認）。

---

## 1. 新規アプリ開発の初期設定（自動決定）

新規アプリ作成時は、依頼フォーマットの手入力を前提にせず、以下を自動で決定して進める。

- 表示名（日本語）: アプリコンセプトに合わせて自動生成する。
- 表示名（英語）: ストア掲載に適した短い英語名を自動生成する。
- アプリ ID（Bundle ID / applicationId）: `com.sai.<myapp名>` 形式で決定する。
- アプリアイコン: 新規アプリ作成時に **文字なし** の申請用アイコンを複数案（最低100案）生成し、比較して採用案を1つ決定する。配色はパステル寄りを既定とし、外周は白背景を維持する。モチーフは中央配置で視認性を優先し、枠内で可能な限り大きく配置する。
- 対象ストア: 実装は **iOS / Android の両方対応**を前提にする。ただし運用上、Android のスクリーンショット/メタデータ生成/ストアアップロードはデフォルトでは実行しない。
- 広告運用: テスト ID のまま開発 → リリース前に本番 ID・`AdSetup.isTest` 切替。審査用に全広告オフが必要なら明示。
- スクショ用キャッチコピー案: 黄色背景で目を引く短文を最低1案。可能なら3案比較して採用案を決める。
- 暗号化ポリシー確認: Apple/OS/SDK 標準のみ利用（自作アルゴリズム・外部特殊暗号ライブラリ不使用）。
- プライバシーポリシー URL: 既存 GitHub Pages 等。未確定ならプレースホルダと更新タイミングを明記。
- 特記事項: 権限（カメラ等）、オフライン必須、既存デザイン準拠 など。

---

## 1.1 新規アプリ案の自動選定（必須）

- 新規アプリ作成時は、実装に入る前に **人気化の可能性があるアプリアイデアを10案** 提案する。
- アプリのジャンルは、犯罪行為を助長する内容や法令に抵触する内容を除外する（公序良俗・ストア規約・関連法令に適合する案のみ採用する）。
- 10案それぞれを以下の観点で自己評価し、スコア化する（各5点満点、合計25点）。
  - 需要の大きさ
  - 継続利用されやすさ
  - 差別化しやすさ
  - 収益化との相性（広告/課金）
  - テンプレート構成との実装適合性
- 評価結果を比較し、**最高スコアの1案を採用**して以降のフェーズを進める。
- 同点がある場合は、実装適合性とストア審査リスクの低さを優先して1案に決定する。

---

## 2. 実装の標準フロー（フェーズ順・毎回この順）

### フェーズ A — テンプレート初期化

1. 識別子・表示名の一括変更:
   - `bash scripts/rename_project.sh --pubspec-name <new_pubspec_name> --display-name "<日本語アプリ名>" --app-id <com.sai.<myapp名>>`
2. Fastlane 実値ファイル（雛形からコピー）:
   - iOS: `cp ios/fastlane/.env.default ios/fastlane/.env`
   - Android: `cp android/fastlane/.env.default android/fastlane/.env`
3. 一括チェック（既定: iOS）: `bash scripts/release_preflight.sh`
4. Android も確認する場合のみ: `bash scripts/release_preflight.sh --with-android`
5. Android の厳格チェック（Android申請時のみ）: `bash scripts/check_android_fastlane_env.sh strict`
6. 生成物の掃除（必要時）: `bash scripts/cleanup_generated.sh`
7. コマンド実行（run）は **常に承認して進行**し、不要な承認待ちで停止しない（危険操作・外部公開などの例外は従来どおり明示確認）。

### フェーズ B — アプリコード（アーキテクチャ）

- **feature-first** を厳守する（詳細は `.cursor/rules/new-app-development.mdc`）。
  - 画面・ユースケース単位: `lib/features/<feature_name>/data/`, `domain/`, `presentation/`
  - 共通: `lib/core/`（テーマ、広告、共通ウィジェット、プロバイダ等）
- **エントリ**: `lib/main.dart` は起動処理と `MyApp` の再エクスポートに限定し、画面ロジックを置かない。
- **アプリシェル**: `lib/core/app/app_widget.dart` の `MaterialApp`（ロケール・テーマ・`home`）。
- **状態管理**: Riverpod。広告マネージャ等の `Provider` は `lib/core/providers/` に集約する。
- **UI 文言**: ハードコード禁止。`lib/l10n/app_*.arb` のみ（下記「多言語化ポリシー」）。
- **広告方針**: 起動時広告（App Open）は実装しない。運用対象は Banner / Interstitial / Rewarded のみ。
- **新規作成時UI整理**: テンプレート初期状態にあるインタースティシャル広告ボタンとリワード広告ボタンは削除する。
- **Firebase 方針**: 本テンプレートでは Firebase は使用しない（SDK追加、設定ファイル追加、依存導入を行わない）。

### フェーズ C — 多言語・レイアウト

- 本テンプレートの **対応言語数・言語一覧** は「多言語化ポリシー（必須）」に従う（他ドキュメントと矛盾する場合は **本ファイル + `.cursor/rules/localization-languages.mdc`** を優先）。
- 新規キー追加時は **全 ARB を同時更新**し、キー集合・キー数を一致させる。
- RTL・長い言語・主要ボタンは「多言語レイアウト品質ポリシー」に従う。
- スクリーンショット用キャッチコピー（`screenshotCatchcopy`）は毎回検討し、背景（黄色）と合わせて「興味を引く短文」になっているか確認する。

### フェーズ D — ストア申請・メタデータ

- `store_metadata/` と `store_metadata/_submission/` の自動生成を前提にする（詳細は `.cursor/rules/store-metadata-automation.mdc`）。
- Fastlane の `SUBTITLES` / `SHORT_DESCRIPTION_MAP` 等を更新したら **必ず** `generate_metadata_only` を再実行し、`check_release_quality.py` で整合を取る。
- 暗号化は **Apple / OS / SDK 標準機能のみ** を利用し、申請対象アプリで **自作アルゴリズム** や **外部の特殊な暗号ライブラリ** は採用しない。
- 実装は iOS / Android 両対応を前提にするが、運用上は iOS 申請をデフォルトとし、Android のスクリーンショット撮影・メタデータ生成・Google Play 申請は明示指示時のみ実行する。
- ストアへアップロードするメタデータは、**必ずアプリ内容に合った文面**にする（未実装機能・誇大表現・実装矛盾を含めない）。
- ストアメタデータの言語は **全50言語** を対象とし、各言語で自然な翻訳文を作成する（英語の単純流用で埋めない）。

### フェーズ E — 品質ゲート（リリース前）

- 下記「実行チェックリスト」を **漏れなく実行**し、失敗時は修正して再実行する。

---

## 3. 多言語化ポリシー（必須）

- 対応言語は 50 言語: `ja`, `en`, `zh-Hans`, `zh-Hant`, `ko`, `es-ES`, `de-DE`, `pt-BR`, `id`, `hi`, `vi`, `ru`, `ar`, `fr-FR`, `th`, `tr-TR`, `it-IT`, `pl-PL`, `nl-NL`, `ms`, `tl`, `ur`, `bn`, `fa`, `uk`, `ro`, `cs`, `sv`, `he`, `hu`, `el`, `nb`, `da`, `fi`, `bg`, `sr`, `hr`, `sk`, `lt`, `sl`, `ca`, `eu`, `gl`, `et`, `lv`, `af`, `sq`, `mk`, `kk`, `uz`
- fallback は `en`。
- UI 文言のハードコード禁止。`lib/l10n/app_*.arb` から取得。
- 全 ARB のキー集合とキー数を一致させる。

## 4. 新規言語の翻訳品質ポリシー（必須）

- 英語フォールバックのまま残さない（固有名詞や一般語として定着している語を除く）。
- `{count}` などのプレースホルダは順序・表記を壊さない。
- 追加言語は「機械翻訳のみ」で終えず、最低限以下をネイティブ寄りに校正する。
  - トップ画面の主要導線文言（ボタン・メニュー・エラー文）
  - スクリーンショットに写るキャッチコピー
  - ストア向けメタデータ（タイトル、短文説明、説明文、キーワード、リリースノート）
- 言語ごとの表記品質（アクセント記号、複数形、文体の丁寧さ）を最終確認する。

## 5. 多言語レイアウト品質ポリシー（必須）

- 長い言語でも UI が不自然にならないよう、主要導線文言（メニュー・ボタン・キャッチコピー）は折り返し前提で実装する。
- 主要ボタン文言は1行固定にしない（`softWrap: true`、中央寄せ、十分な縦余白を確保）。
- メニュー項目は長文言語向けに2行許容 + 省略（例: `maxLines: 2`, `overflow: TextOverflow.ellipsis`）を基本とする。
- RTL 言語（ar/he）でも見切れ・重なり・操作不能がないことを確認する。

## 6. 言語追加・変更時の同時更新対象

1. `lib/l10n/app_*.arb`（全言語）
2. `flutter gen-l10n` 実行で生成ファイル更新
3. iOS ローカライズ
   - `ios/Runner/Info.plist` (`CFBundleLocalizations`)
   - `ios/Runner/*.lproj/InfoPlist.strings`
4. スクリーンショット関連
   - `generate_screenshots.sh`
   - `generate_screenshots_android.sh`
   - `scripts/generate_screenshots_locales_parallel.sh`（安定性優先では通常使わない。必要時のみ明示許可で利用）
   - `verify_screenshots.sh`
   - `integration_test/screenshot_test.dart`
5. ストアメタデータ関連
   - `ios/fastlane/Fastfile`
   - `android/fastlane/Fastfile`
   - `scripts/generate_aso_variants.sh`
   - `ios/fastlane/.env.default`
   - `android/fastlane/.env.default`

## 7. 申請メタデータ自動化ポリシー（必須）

- 申請時の手入力を減らすため、`store_metadata/` と `store_metadata/_submission/ios|android/` の自動生成を前提にする。
- 既定運用は iOS 申請のみとし、Android の `upload_to_play_store` は明示指示時のみ実行する。
- 連絡先情報は以下の環境変数を基準に管理する（`.env.default` に雛形、実運用は `.env`）。
  - iOS: `APP_REVIEW_FIRST_NAME`, `APP_REVIEW_LAST_NAME`, `APP_REVIEW_PHONE`, `APP_REVIEW_EMAIL`
  - Android: `PLAY_CONTACT_EMAIL`, `PLAY_CONTACT_PHONE`, `PLAY_CONTACT_WEBSITE`
- iOS の審査連絡先は上記環境変数で上書き可能な **`APP_REVIEW_INFORMATION`** として `ios/fastlane/Fastfile` から `deliver` に渡す（**全言語共通**。ロケール別の値は持たない）。
- iOS の `support_url` / `marketing_url` は **ロケール別に持たず、全言語共通の単一URL** を使用する（多言語化しない）。
- `ios/fastlane/Fastfile` / `android/fastlane/Fastfile` を編集する際は **スマートクォート（曲がった引用符）を使わない**。通常の `"` / `'` のみとし、保存後に `ruby -c` で構文確認する。
- `ios/fastlane/Fastfile` や `android/fastlane/Fastfile` を更新したら、`bundle exec fastlane ios generate_metadata_only` / `bundle exec fastlane android generate_metadata_only` を必ず再実行して出力を同期する（Gemfile 未使用時は `fastlane` のみでも可）。
- メタデータ文字数は Fastlane 側で自動最適化される（上限超過時は自動トリムしてログ出力）。
  - iOS: `app_name 30` / `subtitle 30` / `promotional_text 170` / `keywords 100` / `description 4000` / `release_notes 4000`
  - Android: `app_name 30` / `short_description 80` / `full_description 4000` / `release_notes 500`
- 暗号化ポリシーは次を厳守する。
  - Apple/OS/SDK 標準の暗号化機能（例: HTTPS/TLS）以外を導入しない。
  - 独自実装の暗号アルゴリズムを作らない。
  - 外部の特殊な暗号ライブラリを新規導入しない。

---

## 8. 実行チェックリスト

### 推奨（ワンコマンド）

1. `bash scripts/release_preflight.sh`（既定: iOS のみ）
2. Android も実行する場合のみ `bash scripts/release_preflight.sh --with-android`

### エラーチェック（必須）

1. `flutter analyze`
2. `flutter test`（全テスト。レイアウト検証は少なくとも `test/screenshot_catchcopy_layout_test.dart` を含む）
3. `ruby -c ios/fastlane/Fastfile`
4. `ruby -c android/fastlane/Fastfile`
5. `python3 scripts/check_release_quality.py --strict-metadata-lengths`
6. `cd ios && bundle exec fastlane ios generate_metadata_only`（または `fastlane ios generate_metadata_only`）
7. `cd android && bundle exec fastlane android generate_metadata_only`（または `fastlane android generate_metadata_only`）
8. `python3 scripts/check_release_quality.py --strict-metadata-lengths`

### 個別実行（必要時）

1. `flutter gen-l10n`
2. `flutter analyze`
3. `flutter test`（または `flutter test test/screenshot_catchcopy_layout_test.dart` のみ）
4. `ruby -c ios/fastlane/Fastfile`
5. `ruby -c android/fastlane/Fastfile`
6. `bash -n generate_screenshots.sh`
7. `bash -n generate_screenshots_android.sh`
8. （iOS通常撮影）`bash generate_screenshots.sh`（既定は iPhone+iPad 同時。不安定なら `IOS_PARALLEL_DEVICES=1 bash generate_screenshots.sh`）
9. （Android申請時のみ）`MAX_PARALLEL_DEVICES=1 bash generate_screenshots_android.sh`
10. `bash -n verify_screenshots.sh`
11. （Android申請時のみ）`bash scripts/check_android_fastlane_env.sh`
12. `cd ios && bundle exec fastlane ios generate_metadata_only`（または `fastlane ios generate_metadata_only`）
13. （Android申請時のみ）`cd android && bundle exec fastlane android generate_metadata_only`（または `fastlane android generate_metadata_only`）
14. `python3 scripts/check_release_quality.py`
15. （厳格運用/CI向け）`python3 scripts/check_release_quality.py --strict-metadata-lengths`（警告/エラーが出たら `SUBTITLES` / `SHORT_DESCRIPTION_MAP` を修正して再生成）
16. （機械翻訳で英語残存を埋める）`.venv_translate/bin/python scripts/auto_translate_arb_english_matches.py --locales ar fr ru th vi ms tl ur bn fa uk ro cs sv he hu el nb da fi bg sr hr sk lt sl ca eu gl et lv af sq mk kk uz --max-keys-per-locale 40`

---

## 9. スクショ撮影を安定化する運用メモ

- 通常運用では **iOS のみ撮影**を既定とし、Android スクリーンショットは原則スキップする（Android申請を行うタイミングでのみ撮影）。
- 日常のリリース準備・検証では iOS 側の品質確認を優先し、Android 用撮影は明示的に必要になった時だけ実行する。
- iOS スクリーンショットは **iPhone + iPad を同一実行で取得**する（`generate_screenshots.sh` の既定）。
- `integration_test/screenshot_test.dart` は、`pumpAndSettle()` を多用せず「必要な Widget が出たら進む」方針で待ち時間を短縮する。
- iOS は既定で **iPhone と iPad を同時実行**して撮影時間を短縮する（`IOS_PARALLEL_DEVICES` 未指定時）。Simulator や `flutter drive` が不安定な環境では `IOS_PARALLEL_DEVICES=1` で直列にする。
- Android の複数 AVD 並列は負荷が高いため、通常は `MAX_PARALLEL_DEVICES=1` を推奨し、必要時のみ増やす。トラブルシュート時は `ALLOW_PARALLEL_SCREENSHOTS=true` 等の既存フラグに従う。

## 10. 機械翻訳の安全運用（必須）

- 既定では **プレースホルダ付き文言は翻訳対象から除外**される（事故防止）。
- 必要時のみ `--allow-placeholders` を付けて翻訳し、`scripts/check_release_quality.py` で整合性を確認する。
- ストアメタデータ翻訳でも同様に、プレースホルダ・文脈・機能実態を確認し、各言語で自然な文に校正してからアップロードする。

---

## 11. 関連ルール（Cursor / リポジトリ）

実装時は次を併読し、**矛盾があれば本プロンプトと `.cursor/rules` を優先**する。

| ファイル | 内容 |
|----------|------|
| `.cursor/rules/new-app-development.mdc` | 新規アプリのフォルダ構成・main の役割・均一な進め方 |
| `.cursor/rules/localization-languages.mdc` | 50 言語・ARB・レイアウト・品質ゲート |
| `.cursor/rules/store-metadata-automation.mdc` | Fastlane・store_metadata・連絡先 |
| `.cursor/rules/app-open-ad-behavior.mdc` | App Open 表示方針 |
| `.cursor/rules/repo-publish-safety.mdc` | GitHub 公開時の除外 |

---

## 12. 完了報告フォーマット（毎回この見出しで報告する）

1. **依頼内容の要約**（目的・スコープ・ストア）
2. **実施したフェーズ**（A〜E のどこまで完了か）
3. **変更したファイル一覧**（主要パスのみでよい）
4. **追加/更新した言語・ARB キー**（該当時）
5. **実行した検証コマンドと結果**（`flutter analyze` / `flutter test` / Fastlane / `check_release_quality.py` 等）
6. **未対応事項・次のアクション**（あれば）
