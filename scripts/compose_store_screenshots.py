#!/usr/bin/env python3
"""Compose screenshots for two purposes from captured app images.

Flow:
- input: screenshots/ios_capture/<locale>/*.png
- raw output (with device frame): screenshots/ios_raw/<locale>/*.png
- store output (scaled + catchcopy banner): screenshots/ios/<locale>/*.png
"""

from __future__ import annotations

import argparse
import json
import textwrap
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont


def map_locale_to_arb_suffix(locale: str) -> str:
    mapping = {
        "en-US": "en",
        "zh-Hans": "zh",
        "zh-Hant": "zh_TW",
        "de-DE": "de",
        "es-ES": "es",
        "pt-BR": "pt",
        "fr-FR": "fr",
        "tr-TR": "tr",
        "it-IT": "it",
        "pl-PL": "pl",
        "nl-NL": "nl",
    }
    return mapping.get(locale, locale)


def load_catchcopy(locale: str, l10n_dir: Path) -> str:
    arb_suffix = map_locale_to_arb_suffix(locale)
    arb_path = l10n_dir / f"app_{arb_suffix}.arb"
    fallback = l10n_dir / "app_en.arb"
    target_path = arb_path if arb_path.exists() else fallback
    data = json.loads(target_path.read_text(encoding="utf-8"))
    return data.get("screenshotCatchcopy", "Small daily wins.")


def load_font(size: int) -> ImageFont.ImageFont:
    font_candidates = [
        "/System/Library/Fonts/ヒラギノ角ゴシック W6.ttc",
        "/System/Library/Fonts/Hiragino Sans GB.ttc",
        "/System/Library/Fonts/Helvetica.ttc",
    ]
    for font_path in font_candidates:
        if Path(font_path).exists():
            try:
                return ImageFont.truetype(font_path, size=size)
            except OSError:
                continue
    return ImageFont.load_default()


def add_device_frame(base_image: Image.Image) -> Image.Image:
    w, h = base_image.size
    # Use a thicker bezel so the frame never looks clipped.
    frame_margin = max(30, int(w * 0.055))
    outer_margin = max(8, int(w * 0.012))
    corner_radius = max(42, int(w * 0.095))

    screen_w = w - (frame_margin + outer_margin) * 2
    screen_h = h - (frame_margin + outer_margin) * 2
    screen = base_image.resize((screen_w, screen_h), Image.Resampling.LANCZOS)

    canvas = Image.new("RGB", (w, h), (255, 255, 255))
    draw = ImageDraw.Draw(canvas)
    draw.rounded_rectangle(
        (outer_margin, outer_margin, w - outer_margin, h - outer_margin),
        radius=corner_radius,
        fill=(30, 30, 35),
    )
    # Add a subtle stroke to keep the bezel edge clearly visible.
    draw.rounded_rectangle(
        (outer_margin, outer_margin, w - outer_margin, h - outer_margin),
        radius=corner_radius,
        outline=(75, 75, 82),
        width=max(3, int(w * 0.0045)),
    )
    canvas.paste(screen, (frame_margin + outer_margin, frame_margin + outer_margin))
    return canvas


def compose_store_image(
    framed_raw: Image.Image,
    catchcopy: str,
    scale: float,
) -> Image.Image:
    w, h = framed_raw.size
    canvas = Image.new("RGB", (w, h), (255, 255, 255))

    target_w = int(w * scale)
    target_h = int(h * scale)
    resized = framed_raw.resize((target_w, target_h), Image.Resampling.LANCZOS)
    x = (w - target_w) // 2
    banner_h = int(h * 0.12)
    lower_area_h = h - banner_h
    # Place screenshot toward the lower side under catchcopy banner.
    y = banner_h + int((lower_area_h - target_h) * 0.75)
    y = max(banner_h, min(y, h - target_h))
    canvas.paste(resized, (x, y))

    draw = ImageDraw.Draw(canvas)
    draw.rectangle((0, 0, w, banner_h), fill=(255, 235, 59))

    font = load_font(max(26, int(w * 0.035)))
    text = catchcopy
    wrapped_lines = textwrap.wrap(text, width=22)
    if not wrapped_lines:
        wrapped_lines = [text]
    text_to_draw = "\n".join(wrapped_lines[:2])

    text_bbox = draw.multiline_textbbox((0, 0), text_to_draw, font=font, spacing=6, align="center")
    text_w = text_bbox[2] - text_bbox[0]
    text_h = text_bbox[3] - text_bbox[1]
    text_x = (w - text_w) // 2
    text_y = (banner_h - text_h) // 2
    draw.multiline_text(
        (text_x, text_y),
        text_to_draw,
        fill=(62, 39, 35),
        font=font,
        align="center",
        spacing=6,
    )
    return canvas


def compose_all(
    input_root: Path,
    raw_output_root: Path,
    store_output_root: Path,
    l10n_dir: Path,
    scale: float,
) -> int:
    count = 0
    for locale_dir in sorted(input_root.iterdir()):
        if not locale_dir.is_dir():
            continue
        catchcopy = load_catchcopy(locale_dir.name, l10n_dir)
        for raw_path in sorted(locale_dir.glob("*.png")):
            with Image.open(raw_path) as image:
                raw_frame = add_device_frame(image.convert("RGB"))
                raw_out = raw_output_root / locale_dir.name / raw_path.name
                raw_out.parent.mkdir(parents=True, exist_ok=True)
                raw_frame.save(raw_out, format="PNG")

                store_image = compose_store_image(raw_frame, catchcopy, scale)
                store_out = store_output_root / locale_dir.name / raw_path.name
                store_out.parent.mkdir(parents=True, exist_ok=True)
                store_image.save(store_out, format="PNG")
            count += 1
    return count


def main() -> None:
    parser = argparse.ArgumentParser(description="Compose App Store screenshots from raw captures.")
    parser.add_argument("--input-root", default="screenshots/ios_capture", help="Captured screenshot root directory.")
    parser.add_argument("--raw-output-root", default="screenshots/ios_raw", help="Raw output root (framed device screenshot).")
    parser.add_argument("--store-output-root", default="screenshots/ios", help="Composed store screenshot output root.")
    parser.add_argument("--l10n-dir", default="lib/l10n", help="Localization ARB directory for catchcopy text.")
    parser.add_argument(
        "--delete-input",
        action="store_true",
        help="Delete input-root directory after successful composition.",
    )
    parser.add_argument(
        "--scale",
        type=float,
        default=0.80,
        help="Scale ratio for framed raw screenshot before store composition (default: 0.80).",
    )
    args = parser.parse_args()

    input_root = Path(args.input_root)
    raw_output_root = Path(args.raw_output_root)
    store_output_root = Path(args.store_output_root)
    l10n_dir = Path(args.l10n_dir)

    if not input_root.exists():
        raise SystemExit(f"Input root does not exist: {input_root}")
    if not l10n_dir.exists():
        raise SystemExit(f"l10n directory does not exist: {l10n_dir}")

    count = compose_all(input_root, raw_output_root, store_output_root, l10n_dir, args.scale)
    print(f"Composed {count} raw screenshots with frame: {raw_output_root}")
    print(f"Composed {count} store screenshots with catchcopy: {store_output_root}")
    if args.delete_input:
        for child in input_root.iterdir():
            if child.is_dir():
                for file in child.glob("*"):
                    file.unlink(missing_ok=True)
                child.rmdir()
            else:
                child.unlink(missing_ok=True)
        input_root.rmdir()
        print(f"Deleted input screenshots: {input_root}")


if __name__ == "__main__":
    main()
