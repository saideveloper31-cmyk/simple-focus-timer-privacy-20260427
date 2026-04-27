#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
ARB の「en と完全一致」キーを自動翻訳して埋める。

- 翻訳対象: 値が en と完全一致、かつ空でない文字列
- プレースホルダ（{count} など）は壊さない（トークン置換で保護）
- 既に翻訳済みの値は変更しない

注意:
- 機械翻訳なので、最終的な訴求/自然さは別途校正推奨。
- ネットワーク環境により翻訳が失敗する場合がある（その場合は少量ずつ実行）。
"""

from __future__ import annotations

import argparse
import json
import random
import re
import time
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
L10N_DIR = ROOT / "lib" / "l10n"

PLACEHOLDER_RE = re.compile(r"\{([a-zA-Z0-9_]+)\}")


@dataclass(frozen=True)
class ProtectResult:
    text: str
    mapping: dict[str, str]  # token -> original


def protect_placeholders(text: str) -> ProtectResult:
    mapping: dict[str, str] = {}
    out = text
    # 同一プレースホルダが複数あっても token をユニークにする
    for idx, m in enumerate(PLACEHOLDER_RE.finditer(text)):
        original = m.group(0)  # "{count}"
        token = f"__PH_{idx}__"
        mapping[token] = original
        out = out.replace(original, token, 1)
    return ProtectResult(out, mapping)


def unprotect(text: str, mapping: dict[str, str]) -> str:
    out = text
    for token, original in mapping.items():
        out = out.replace(token, original)
    return out


def read_arb(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def write_arb(path: Path, data: dict) -> None:
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

def placeholder_names(text: str) -> set[str]:
    return set(PLACEHOLDER_RE.findall(text or ""))


def translate_text(translator, src: str, retries: int = 3) -> str:
    last_err: Exception | None = None
    # 連続呼び出しでも過負荷になりにくいよう、translator 側に last_call を持たせる
    if not hasattr(translator, "_last_call_monotonic"):
        setattr(translator, "_last_call_monotonic", 0.0)

    for attempt in range(retries):
        try:
            # 最低限の間隔を空ける
            last_call = float(getattr(translator, "_last_call_monotonic"))
            now = time.monotonic()
            wait = 0.2 - (now - last_call)
            if wait > 0:
                time.sleep(wait + random.random() * 0.05)

            return translator.translate(src)
        except Exception as e:  # noqa: BLE001
            last_err = e
            # TooManyRequests は長めに待つ（その間に他処理で進めるより確実性優先）
            msg = str(e)
            if "TooManyRequests" in msg or "too many requests" in msg.lower():
                time.sleep(18 + random.random() * 6)
            else:
                time.sleep(0.9 * (attempt + 1))
        finally:
            setattr(translator, "_last_call_monotonic", time.monotonic())
    raise RuntimeError(f"Translation failed after retries: {last_err}") from last_err


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--locales", nargs="*", default=["ar", "fr", "ru", "th", "vi", "ms"], help="対象ロケール（app_xx.arb の xx）")
    parser.add_argument("--max-keys-per-locale", type=int, default=9999, help="1ロケールあたりの最大翻訳キー数（暴走防止）")
    parser.add_argument(
        "--skip-keys",
        nargs="*",
        default=[],
        help="翻訳をスキップするキー（例: menu tooltipMenu）",
    )
    parser.add_argument(
        "--report",
        default="",
        help="失敗/スキップをJSONで出力（例: scripts/translate_report.json）",
    )
    parser.add_argument(
        "--allow-placeholders",
        action="store_true",
        help="プレースホルダ付き文言も翻訳対象に含める（既定は安全のため除外）",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="ファイルを書き換えず、対象件数とスキップ理由だけ出す",
    )
    args = parser.parse_args()

    en_path = L10N_DIR / "app_en.arb"
    en = read_arb(en_path)

    try:
        from deep_translator import GoogleTranslator  # type: ignore
    except Exception as e:  # noqa: BLE001
        raise SystemExit(f"deep-translator が見つかりません: {e}")

    # GoogleTranslator: "en" / "fr" のような短いコードでOK
    src_lang = "en"
    locale_to_lang = {
        "ar": "ar",
        "fr": "fr",
        "ru": "ru",
        "th": "th",
        "vi": "vi",
        "ms": "ms",
    }

    total_changed = 0
    skip_keys = set(args.skip_keys)
    report: dict[str, dict[str, list[dict[str, str]]]] = {}

    for locale in args.locales:
        lang = locale_to_lang.get(locale, locale)
        path = L10N_DIR / f"app_{locale}.arb"
        if not path.exists():
            print(f"[SKIP] {path.relative_to(ROOT)} not found")
            continue

        data = read_arb(path)
        translator = GoogleTranslator(source=src_lang, target=lang)

        # 翻訳対象を収集
        targets: list[tuple[str, str, ProtectResult]] = []
        for k in sorted(en.keys()):
            if k.startswith("@"):
                continue
            if k in skip_keys:
                continue
            ev = en.get(k, "")
            v = data.get(k, "")
            if not isinstance(v, str) or not isinstance(ev, str):
                continue
            if v == "" or ev == "":
                continue
            if v != ev:
                continue
            if not args.allow_placeholders and placeholder_names(ev):
                # 絶対にプレースホルダ事故を起こさないため、既定では除外する
                continue

            protected = protect_placeholders(ev)
            targets.append((k, ev, protected))

        changed = 0
        failed: list[dict[str, str]] = []
        skipped: list[dict[str, str]] = []
        if targets:
            targets = targets[: args.max_keys_per_locale]

            for (k, ev, protected) in targets:
                if not args.allow_placeholders and placeholder_names(ev):
                    skipped.append({"key": k, "reason": "contains_placeholders (default_skip)"})
                    continue
                try:
                    translated = translate_text(translator, protected.text)
                except Exception as e:  # noqa: BLE001
                    failed.append({"key": k, "reason": f"translate_failed: {e}"})
                    continue
                translated = unprotect((translated or "").strip(), protected.mapping)

                if translated == "":
                    skipped.append({"key": k, "reason": "translated_empty"})
                    continue

                expected_ph = placeholder_names(ev)
                got_ph = placeholder_names(translated)
                if expected_ph != got_ph:
                    skipped.append(
                        {
                            "key": k,
                            "reason": f"placeholder_mismatch expected={sorted(expected_ph)} got={sorted(got_ph)}",
                        }
                    )
                    continue
                # 念のため、置換トークン残骸が混入したら捨てる
                if "__PH_" in translated:
                    skipped.append({"key": k, "reason": "contains___PH__token"})
                    continue

                if not args.dry_run:
                    data[k] = translated
                changed += 1
                total_changed += 1

        if changed and not args.dry_run:
            write_arb(path, data)
        if failed or skipped:
            report[locale] = {"failed": failed, "skipped": skipped}
        msg = f"[OK] {locale}: changed={changed}"
        if failed:
            msg += f" failed={len(failed)}"
        if skipped:
            msg += f" skipped={len(skipped)}"
        print(msg)

    print(f"Done. total_changed={total_changed}")

    if args.report:
        report_path = (ROOT / args.report).resolve() if not Path(args.report).is_absolute() else Path(args.report)
        report_path.parent.mkdir(parents=True, exist_ok=True)
        report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(f"Report written: {report_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

