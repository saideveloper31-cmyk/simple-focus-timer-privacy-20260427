#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
リリース前の品質チェック（自動化）

- ARB（lib/l10n/app_*.arb）
  - 英語残存（en と完全一致）を検出（例外は allowlist で制御）
  - プレースホルダ（{foo}）の破損・不足・過剰を検出
  - __PH_ などの置換トークン残骸を検出
- iOS ローカライズ（ios/Runner/Info.plist / *.lproj）
  - CFBundleLocalizations と lproj の整合性を検出
- store_metadata（store_metadata/*/*.txt）
  - subtitle / short_description の推奨文字数（30-80）をチェック
"""

from __future__ import annotations

import argparse
import json
import re
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


PLACEHOLDER_RE = re.compile(r"\{([a-zA-Z0-9_]+)\}")


@dataclass(frozen=True)
class Issue:
    kind: str  # "ERROR" | "WARN"
    scope: str
    file: Path
    key: str | None
    message: str

    def format(self) -> str:
        loc = str(self.file.relative_to(ROOT)) if self.file.is_absolute() else str(self.file)
        if self.key:
            return f"[{self.kind}] {self.scope}: {loc} :: {self.key} :: {self.message}"
        return f"[{self.kind}] {self.scope}: {loc} :: {self.message}"


def read_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def arb_value_keys(data: dict) -> set[str]:
    return {k for k in data.keys() if not k.startswith("@")}


def placeholders_in_text(text: str) -> set[str]:
    return set(PLACEHOLDER_RE.findall(text or ""))


def locale_to_lproj(locale: str) -> str:
    # store / fastlane 側の locale と iOS lproj の差を吸収する
    # 例: fr-FR -> fr, pt-BR -> pt
    mapping = {
        "fr-FR": "fr",
        "es-ES": "es",
        "de-DE": "de",
        "pt-BR": "pt",
        "tr-TR": "tr",
        "it-IT": "it",
        "pl-PL": "pl",
        "nl-NL": "nl",
    }
    return mapping.get(locale, locale)


def parse_cf_bundle_localizations(info_plist_path: Path) -> list[str]:
    """
    Info.plist の CFBundleLocalizations を読む（xml plist 前提）
    """
    xml = info_plist_path.read_text(encoding="utf-8")
    root = ET.fromstring(xml)
    # <plist><dict> の中で key=CFBundleLocalizations の直後 array を探す
    dict_node = root.find("dict")
    if dict_node is None:
        return []
    children = list(dict_node)
    for i, node in enumerate(children):
        if node.tag == "key" and (node.text or "").strip() == "CFBundleLocalizations":
            if i + 1 < len(children) and children[i + 1].tag == "array":
                arr = children[i + 1]
                out = []
                for s in list(arr):
                    if s.tag == "string" and s.text:
                        out.append(s.text.strip())
                return out
            return []
    return []


def check_arb(strict: bool) -> list[Issue]:
    issues: list[Issue] = []

    l10n_dir = ROOT / "lib" / "l10n"
    en_path = l10n_dir / "app_en.arb"
    if not en_path.exists():
        issues.append(Issue("ERROR", "ARB", en_path, None, "app_en.arb が見つかりません"))
        return issues

    arb_files = sorted(l10n_dir.glob("app_*.arb"))
    if not arb_files:
        issues.append(Issue("ERROR", "ARB", l10n_dir, None, "ARB が見つかりません"))
        return issues

    en = read_json(en_path)
    en_keys = arb_value_keys(en)

    # 例外（英語と完全一致でも問題ない/許容するキー）
    # 例: 一般語としてそのまま使う、ブランド表記、技術用語など
    english_ok_allowlist: set[str] = {
        "tooltipMenu",
        "menuDashboard",
        "categoryHobby",
        "shelfGold",
        "shelfNeon",
        "shelfChocolate",
        "shelfCherry",
        "achievementDate",
    }

    # en と完全一致（英語残存の疑い）をファイル単位で集計
    english_match_by_file: dict[Path, list[str]] = {}

    for path in arb_files:
        data = read_json(path)
        keys = arb_value_keys(data)
        if keys != en_keys:
            missing = sorted(en_keys - keys)
            extra = sorted(keys - en_keys)
            issues.append(
                Issue(
                    "ERROR",
                    "ARB",
                    path,
                    None,
                    f"キー不整合: missing={missing[:10]} extra={extra[:10]}",
                )
            )
            # 以降の値チェックはノイズになるのでスキップ
            continue

        # en 自身は「英語残存」チェック不要
        is_en = path.name == "app_en.arb"

        for k in sorted(keys):
            v = data.get(k, "")
            ev = en.get(k, "")
            if not isinstance(v, str) or not isinstance(ev, str):
                issues.append(Issue("ERROR", "ARB", path, k, "値が文字列ではありません"))
                continue

            if "__PH_" in v:
                issues.append(Issue("ERROR", "ARB", path, k, "__PH_ が残っています（置換残骸の可能性）"))

            # プレースホルダ整合性
            p = placeholders_in_text(v)
            ep = placeholders_in_text(ev)
            if p != ep:
                issues.append(
                    Issue(
                        "ERROR",
                        "ARB",
                        path,
                        k,
                        f"プレースホルダ不一致: expected={sorted(ep)} actual={sorted(p)}",
                    )
                )

            # 英語残存（en と完全一致）
            if not is_en and k not in english_ok_allowlist:
                if v.strip() != "" and v == ev:
                    english_match_by_file.setdefault(path, []).append(k)

    # 集計結果を Issue 化（大量行を避ける）
    for path, keys in sorted(english_match_by_file.items(), key=lambda x: x[0].name):
        sample = ", ".join(keys[:12])
        more = "" if len(keys) <= 12 else f" ... (+{len(keys) - 12})"
        issues.append(
            Issue(
                "WARN" if not strict else "ERROR",
                "ARB",
                path,
                None,
                f"en と完全一致のキー: {len(keys)}件 例: {sample}{more}",
            )
        )

    return issues


def list_arb_english_matches() -> dict[str, list[str]]:
    """
    en と完全一致しているキー一覧を locale -> keys の形で返す（en自身は除外）
    """
    l10n_dir = ROOT / "lib" / "l10n"
    en_path = l10n_dir / "app_en.arb"
    if not en_path.exists():
        return {}
    en = read_json(en_path)
    en_keys = arb_value_keys(en)

    out: dict[str, list[str]] = {}
    for path in sorted(l10n_dir.glob("app_*.arb")):
        if path.name == "app_en.arb":
            continue
        data = read_json(path)
        keys = arb_value_keys(data)
        if keys != en_keys:
            continue
        locale = data.get("@@locale") or path.stem.replace("app_", "")
        matched: list[str] = []
        for k in sorted(keys):
            v = data.get(k, "")
            ev = en.get(k, "")
            if isinstance(v, str) and isinstance(ev, str) and v != "" and v == ev:
                matched.append(k)
        if matched:
            out[str(locale)] = matched
    return out


def check_ios_lproj() -> list[Issue]:
    issues: list[Issue] = []
    info_plist = ROOT / "ios" / "Runner" / "Info.plist"
    if not info_plist.exists():
        issues.append(Issue("ERROR", "iOS", info_plist, None, "Info.plist が見つかりません"))
        return issues

    locales = parse_cf_bundle_localizations(info_plist)
    if not locales:
        issues.append(Issue("WARN", "iOS", info_plist, None, "CFBundleLocalizations が見つからない/空です"))
        return issues

    expected_lprojs = {f"{locale_to_lproj(l)}.lproj" for l in locales}
    runner_dir = ROOT / "ios" / "Runner"
    actual_lprojs = {p.name for p in runner_dir.glob("*.lproj") if p.is_dir()}

    # Base.lproj は storyboards 用なので除外
    actual_lprojs_non_base = {x for x in actual_lprojs if x != "Base.lproj"}

    missing = sorted(expected_lprojs - actual_lprojs_non_base)
    extra = sorted(actual_lprojs_non_base - expected_lprojs)

    for d in missing:
        issues.append(Issue("ERROR", "iOS", runner_dir / d, None, "Info.plist にあるが .lproj がありません"))
    for d in extra:
        issues.append(Issue("WARN", "iOS", runner_dir / d, None, "Info.plist に無い .lproj が存在します（整理候補）"))

    # 各 lproj の InfoPlist.strings 存在チェック
    for d in sorted(expected_lprojs):
        p = runner_dir / d / "InfoPlist.strings"
        if not p.exists():
            issues.append(Issue("ERROR", "iOS", p, None, "InfoPlist.strings がありません"))

    return issues


def text_len(path: Path) -> int:
    # 改行は除外してカウント（ストア文言の体感に近い）
    s = path.read_text(encoding="utf-8").replace("\r", "").replace("\n", "")
    return len(s)


def check_store_metadata_lengths(strict: bool) -> list[Issue]:
    issues: list[Issue] = []
    md_root = ROOT / "store_metadata"
    if not md_root.exists():
        issues.append(Issue("WARN", "StoreMetadata", md_root, None, "store_metadata が見つかりません（未生成の可能性）"))
        return issues

    locale_dirs_all = [p for p in md_root.iterdir() if p.is_dir() and p.name != "_submission"]
    if not locale_dirs_all:
        issues.append(Issue("WARN", "StoreMetadata", md_root, None, "store_metadata のロケールディレクトリが空です"))
        return issues

    # `pl` と `pl-PL` のように重複している場合は、region付き（`xx-YY`）を正とし、
    # base言語（`xx`）は旧生成物としてスキップする。
    region_by_base: dict[str, set[str]] = {}
    for d in locale_dirs_all:
        parts = d.name.split("-")
        if len(parts) >= 2:
            region_by_base.setdefault(parts[0], set()).add(d.name)

    locale_dirs: list[Path] = []
    for d in locale_dirs_all:
        parts = d.name.split("-")
        if len(parts) == 1 and parts[0] in region_by_base:
            continue
        locale_dirs.append(d)

    # subtitle / short_description（推奨 30-80）
    # CJK などは「文字数=情報量」になりやすいので下限を緩める
    cjk_like_locales = {"ja", "zh-Hans", "zh-Hant", "ko", "th"}

    for d in sorted(locale_dirs, key=lambda p: p.name):
        min_len = 10 if d.name in cjk_like_locales else 30
        max_len = 80

        subtitle = d / "subtitle.txt"
        if subtitle.exists():
            n = text_len(subtitle)
            if n < min_len or n > max_len:
                issues.append(
                    Issue(
                        "ERROR" if strict else "WARN",
                        "StoreMetadata",
                        subtitle,
                        None,
                        f"subtitle 推奨({min_len}-{max_len})外: {n}",
                    )
                )

        short_desc = d / "short_description.txt"
        if short_desc.exists():
            n = text_len(short_desc)
            if n < min_len or n > max_len:
                issues.append(
                    Issue(
                        "ERROR" if strict else "WARN",
                        "StoreMetadata",
                        short_desc,
                        None,
                        f"short_description 推奨({min_len}-{max_len})外: {n}",
                    )
                )
    return issues


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--strict", action="store_true", help="WARN 相当も ERROR に寄せる（CI向け）")
    parser.add_argument("--strict-metadata-lengths", action="store_true", help="ストア文言の推奨文字数外を ERROR 扱いにする")
    parser.add_argument("--details-english-matches", action="store_true", help="ARB の en 完全一致キーを一覧で出力する")
    args = parser.parse_args()

    strict = bool(args.strict)
    strict_lengths = bool(args.strict_metadata_lengths)

    issues: list[Issue] = []
    issues += check_arb(strict=strict)
    issues += check_ios_lproj()
    issues += check_store_metadata_lengths(strict=strict_lengths)

    errors = [i for i in issues if i.kind == "ERROR"]
    warns = [i for i in issues if i.kind == "WARN"]

    if issues:
        print("=== Release quality check report ===")
        for i in issues:
            print(i.format())
        print("")
        print(f"Errors: {len(errors)}  Warnings: {len(warns)}")
    else:
        print("OK: release quality checks passed")

    if args.details_english_matches:
        print("")
        print("=== ARB en-exact matches (potential untranslated keys) ===")
        matches = list_arb_english_matches()
        for locale in sorted(matches.keys()):
            keys = matches[locale]
            sample = ", ".join(keys[:20])
            more = "" if len(keys) <= 20 else f" ... (+{len(keys) - 20})"
            print(f"- {locale}: {len(keys)} keys: {sample}{more}")

    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())

