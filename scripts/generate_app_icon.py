#!/usr/bin/env python3
"""Generate simple app icon candidates with Pillow.

Theme: "small daily wins" app
- white-based background
- centered medal ring
- star + checkmark to express achievement
- text-free design for store review safety
"""

from __future__ import annotations

import argparse
import math
import random
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter


ICON_SIZE = 1024
PREVIEW_CELL_SIZE = 256


def clamp_channel(value: int) -> int:
    return max(0, min(255, value))


def zoom_overlay(overlay: Image.Image, scale: float) -> Image.Image:
    """Scale up an RGBA layer and center-crop back to ICON_SIZE."""
    new_size = int(ICON_SIZE * scale)
    resized = overlay.resize((new_size, new_size), Image.Resampling.LANCZOS)
    left = (new_size - ICON_SIZE) // 2
    upper = (new_size - ICON_SIZE) // 2
    return resized.crop((left, upper, left + ICON_SIZE, upper + ICON_SIZE))


def draw_layout(variant_index: int, fg_layer: Image.Image, color_set: dict[str, tuple[int, int, int, int]]) -> None:
    draw = ImageDraw.Draw(fg_layer)
    rng = random.Random(variant_index)
    template_id = variant_index % 20
    arrangement_id = (variant_index // 20) % 5

    # content-driven icon templates (habit/small-win tracker)
    if template_id == 0:  # checklist card
        draw.rounded_rectangle((130, 130, 894, 894), radius=140, fill=color_set["fill_1"])
        for i in range(4):
            y = 220 + i * 150
            draw.rounded_rectangle((210, y, 300, y + 90), radius=24, fill=color_set["fill_3"])
            draw.line([(340, y + 45), (790, y + 45)], fill=color_set["line_1"], width=24)
    elif template_id == 1:  # calendar grid
        draw.rounded_rectangle((130, 130, 894, 894), radius=120, fill=color_set["fill_1"])
        draw.rounded_rectangle((130, 130, 894, 300), radius=120, fill=color_set["fill_2"])
        for r in range(4):
            for c in range(4):
                x0 = 210 + c * 155
                y0 = 360 + r * 120
                draw.rounded_rectangle((x0, y0, x0 + 95, y0 + 78), radius=18, fill=color_set["fill_3"])
    elif template_id == 2:  # progress bars
        draw.rounded_rectangle((130, 130, 894, 894), radius=130, fill=color_set["fill_1"])
        for i in range(5):
            y = 220 + i * 125
            draw.rounded_rectangle((200, y, 820, y + 72), radius=36, fill=color_set["fill_2"])
            fill_w = 220 + int((i + 1 + arrangement_id) / 6 * 560)
            draw.rounded_rectangle((200, y, fill_w, y + 72), radius=36, fill=color_set["fill_3"])
    elif template_id == 3:  # streak flame-like layers
        draw.rounded_rectangle((130, 130, 894, 894), radius=170, fill=color_set["fill_1"])
        draw.polygon([(512, 210), (760, 520), (512, 860), (264, 520)], fill=color_set["fill_2"])
        draw.polygon([(512, 320), (660, 520), (512, 740), (364, 520)], fill=color_set["fill_3"])
    elif template_id == 4:  # trophy cup silhouette
        draw.rounded_rectangle((130, 130, 894, 894), radius=150, fill=color_set["fill_1"])
        draw.rounded_rectangle((280, 220, 744, 520), radius=90, fill=color_set["fill_2"])
        draw.rounded_rectangle((460, 520, 564, 700), radius=40, fill=color_set["fill_2"])
        draw.rounded_rectangle((340, 700, 684, 790), radius=40, fill=color_set["fill_3"])
    elif template_id == 5:  # dashboard cards
        draw.rounded_rectangle((130, 130, 894, 894), radius=120, fill=color_set["fill_1"])
        draw.rounded_rectangle((180, 200, 844, 430), radius=60, fill=color_set["fill_2"])
        draw.rounded_rectangle((180, 480, 500, 844), radius=60, fill=color_set["fill_3"])
        draw.rounded_rectangle((530, 480, 844, 844), radius=60, fill=color_set["fill_2"])
    elif template_id == 6:  # habit streak timeline
        draw.rounded_rectangle((130, 130, 894, 894), radius=130, fill=color_set["fill_1"])
        draw.line([(240, 512), (784, 512)], fill=color_set["line_1"], width=28)
        for i in range(5):
            cx2 = 250 + i * 135
            draw.ellipse((cx2 - 42, 470, cx2 + 42, 554), fill=color_set["fill_2"] if i < 3 + arrangement_id % 2 else color_set["fill_3"])
    elif template_id == 7:  # pie + legend
        draw.rounded_rectangle((130, 130, 894, 894), radius=130, fill=color_set["fill_1"])
        draw.pieslice((180, 220, 660, 700), 0, 120, fill=color_set["fill_2"])
        draw.pieslice((180, 220, 660, 700), 120, 250, fill=color_set["fill_3"])
        draw.pieslice((180, 220, 660, 700), 250, 360, fill=color_set["fill_2"])
        for i in range(3):
            y = 300 + i * 130
            draw.rounded_rectangle((700, y, 820, y + 60), radius=20, fill=color_set["fill_2"] if i % 2 == 0 else color_set["fill_3"])
    elif template_id == 8:  # target rings
        draw.rounded_rectangle((130, 130, 894, 894), radius=170, fill=color_set["fill_1"])
        for r, col in [(300, color_set["fill_2"]), (220, color_set["fill_3"]), (140, color_set["fill_2"]), (70, color_set["fill_3"])]:
            draw.ellipse((512 - r, 512 - r, 512 + r, 512 + r), fill=col)
    elif template_id == 9:  # uptrend chart
        draw.rounded_rectangle((130, 130, 894, 894), radius=130, fill=color_set["fill_1"])
        draw.line([(230, 760), (230, 260), (800, 260)], fill=color_set["line_1"], width=22)
        path = [(250, 700), (380, 620), (500, 640), (640, 500), (760, 360)]
        draw.line(path, fill=color_set["line_2"], width=30, joint="curve")
        draw.polygon([(740, 360), (800, 340), (770, 400)], fill=color_set["line_2"])
    elif template_id == 10:  # badge row
        draw.rounded_rectangle((130, 130, 894, 894), radius=120, fill=color_set["fill_1"])
        for i in range(3):
            x = 200 + i * 210
            draw.ellipse((x, 260, x + 180, 440), fill=color_set["fill_2"])
            draw.rounded_rectangle((x + 20, 470, x + 160, 780), radius=40, fill=color_set["fill_3"])
    elif template_id == 11:  # clipboard
        draw.rounded_rectangle((180, 150, 844, 894), radius=90, fill=color_set["fill_1"])
        draw.rounded_rectangle((360, 130, 664, 240), radius=50, fill=color_set["fill_2"])
        for i in range(4):
            y = 300 + i * 130
            draw.line([(260, y), (760, y)], fill=color_set["line_1"], width=20)
            draw.ellipse((210, y - 30, 250, y + 30), fill=color_set["fill_3"])
    elif template_id == 12:  # medal rack
        draw.rounded_rectangle((130, 130, 894, 894), radius=150, fill=color_set["fill_1"])
        for i in range(3):
            x = 220 + i * 200
            draw.rounded_rectangle((x + 40, 210, x + 120, 380), radius=30, fill=color_set["fill_2"])
            draw.ellipse((x, 360, x + 160, 520), fill=color_set["fill_3"])
    elif template_id == 13:  # kanban board
        draw.rounded_rectangle((130, 130, 894, 894), radius=120, fill=color_set["fill_1"])
        for i in range(3):
            x = 190 + i * 230
            draw.rounded_rectangle((x, 220, x + 180, 820), radius=36, fill=color_set["fill_2"])
            for j in range(3):
                y = 270 + j * 165
                draw.rounded_rectangle((x + 20, y, x + 160, y + 90), radius=20, fill=color_set["fill_3"])
    elif template_id == 14:  # concentric progress arcs
        draw.rounded_rectangle((130, 130, 894, 894), radius=170, fill=color_set["fill_1"])
        draw.arc((220, 220, 804, 804), start=30, end=290, fill=color_set["line_1"], width=60)
        draw.arc((300, 300, 724, 724), start=140, end=420, fill=color_set["line_2"], width=52)
    elif template_id == 15:  # weekly columns
        draw.rounded_rectangle((130, 130, 894, 894), radius=130, fill=color_set["fill_1"])
        for i in range(7):
            x = 190 + i * 90
            h = 180 + ((i + arrangement_id * 2) % 5) * 90
            draw.rounded_rectangle((x, 820 - h, x + 64, 820), radius=20, fill=color_set["fill_2"] if i % 2 == 0 else color_set["fill_3"])
    elif template_id == 16:  # day/night routine split
        draw.rounded_rectangle((130, 130, 894, 894), radius=150, fill=color_set["fill_1"])
        draw.rounded_rectangle((130, 130, 894, 512), radius=150, fill=color_set["fill_2"])
        draw.rounded_rectangle((130, 512, 894, 894), radius=150, fill=color_set["fill_3"])
        draw.line([(220, 512), (804, 512)], fill=color_set["line_1"], width=18)
    elif template_id == 17:  # milestone road
        draw.rounded_rectangle((130, 130, 894, 894), radius=150, fill=color_set["fill_1"])
        road = [(200, 760), (320, 640), (460, 620), (620, 470), (804, 300)]
        draw.line(road, fill=color_set["line_2"], width=46, joint="curve")
        for px, py in road[1:]:
            draw.ellipse((px - 28, py - 28, px + 28, py + 28), fill=color_set["fill_3"])
    elif template_id == 18:  # stacked achievement cards
        draw.rounded_rectangle((160, 190, 820, 850), radius=90, fill=color_set["fill_2"])
        draw.rounded_rectangle((210, 140, 870, 800), radius=90, fill=color_set["fill_1"])
        draw.rounded_rectangle((260, 240, 760, 700), radius=70, fill=color_set["fill_3"])
    else:  # focus timer dial
        draw.rounded_rectangle((130, 130, 894, 894), radius=170, fill=color_set["fill_1"])
        draw.ellipse((250, 250, 774, 774), fill=color_set["fill_2"])
        draw.arc((250, 250, 774, 774), start=270, end=270 + 36 * (6 + arrangement_id), fill=color_set["line_2"], width=74)
        draw.ellipse((420, 420, 604, 604), fill=color_set["fill_3"])

    # Keep motif centered for all variants.


def generate_icon(output_path: Path, variant_index: int = 0) -> None:
    # Store guideline note:
    # Keep this icon text-free. Do not add any letters/words using draw.text.
    # 1) White background (keep surrounding area white, no transparency)
    style_group = (variant_index // 20) % 10

    # Colorful palette (still no flashy gradient background)
    tone_shift = style_group + (variant_index % 3)
    ring_offset = (variant_index // 5) % 4

    palette = [
        ((255, 214, 214), (255, 230, 230), (255, 242, 242), (214, 154, 154), (232, 170, 170)),
        ((210, 232, 255), (225, 240, 255), (239, 247, 255), (137, 170, 205), (158, 187, 219)),
        ((214, 242, 221), (228, 247, 234), (240, 252, 244), (139, 183, 152), (160, 199, 171)),
        ((232, 219, 250), (241, 232, 255), (248, 242, 255), (170, 145, 201), (186, 162, 214)),
        ((255, 229, 212), (255, 238, 224), (255, 246, 238), (207, 167, 139), (223, 183, 154)),
        ((214, 244, 240), (228, 249, 245), (240, 252, 250), (132, 181, 174), (150, 197, 190)),
        ((255, 225, 239), (255, 236, 245), (255, 245, 250), (209, 151, 180), (224, 169, 196)),
        ((224, 233, 255), (236, 242, 255), (245, 248, 255), (151, 167, 206), (170, 184, 220)),
        ((236, 243, 214), (244, 248, 228), (250, 252, 240), (176, 188, 136), (191, 201, 154)),
        ((255, 236, 214), (255, 243, 226), (255, 248, 240), (206, 173, 137), (220, 188, 154)),
    ]
    palette_base = palette[style_group % len(palette)]
    base = Image.new("RGB", (ICON_SIZE, ICON_SIZE), (255, 255, 255))

    def adj(rgb: tuple[int, int, int], delta: int) -> tuple[int, int, int]:
        return (
            clamp_channel(rgb[0] + delta),
            clamp_channel(rgb[1] + delta),
            clamp_channel(rgb[2] + delta),
        )

    fill_1_rgb = adj(palette_base[0], -tone_shift * 2)
    fill_2_rgb = adj(palette_base[1], -tone_shift * 2)
    fill_3_rgb = adj(palette_base[2], -tone_shift)
    line_1_rgb = adj(palette_base[3], tone_shift)
    line_2_rgb = adj(palette_base[4], tone_shift)

    color_set = {
        "fill_1": (*fill_1_rgb, 224),
        "fill_2": (*fill_2_rgb, 206),
        "fill_3": (*fill_3_rgb, 188),
        "line_1": (*line_1_rgb, 212),
        "line_2": (*line_2_rgb, 196),
    }

    # 2) Geometric foreground (shapes enabled again)
    fg = Image.new("RGBA", (ICON_SIZE, ICON_SIZE), (0, 0, 0, 0))
    draw_layout(variant_index, fg, color_set)
    fg = fg.filter(ImageFilter.GaussianBlur(0.8 + ring_offset * 0.3))
    fg = zoom_overlay(fg, 1.08)

    composed = Image.alpha_composite(base.convert("RGBA"), fg)

    output_path.parent.mkdir(parents=True, exist_ok=True)
    composed.convert("RGB").save(output_path, format="PNG")


def generate_preview_sheet(candidate_paths: list[Path], output_path: Path) -> None:
    cols = 10 if len(candidate_paths) >= 40 else 5
    rows = math.ceil(len(candidate_paths) / cols)
    padding = 20
    width = cols * PREVIEW_CELL_SIZE + (cols + 1) * padding
    height = rows * PREVIEW_CELL_SIZE + (rows + 1) * padding
    sheet = Image.new("RGB", (width, height), (245, 245, 245))

    for idx, candidate_path in enumerate(candidate_paths):
        row = idx // cols
        col = idx % cols
        x = padding + col * (PREVIEW_CELL_SIZE + padding)
        y = padding + row * (PREVIEW_CELL_SIZE + padding)
        img = Image.open(candidate_path).convert("RGB")
        thumb = img.resize((PREVIEW_CELL_SIZE, PREVIEW_CELL_SIZE), Image.Resampling.LANCZOS)
        sheet.paste(thumb, (x, y))

    output_path.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(output_path, format="PNG")


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate app icon candidates for store submission.")
    parser.add_argument(
        "--output-dir",
        default="assets/app_icon/candidates",
        help="Output directory for icon candidates (default: assets/app_icon/candidates)",
    )
    parser.add_argument(
        "--count",
        type=int,
        default=100,
        help="Number of icon candidates to generate (default: 100)",
    )
    parser.add_argument(
        "--single-output",
        default="assets/app_icon/app_icon_1024.png",
        help="Primary icon output path (first candidate copy)",
    )
    parser.add_argument(
        "--sheet-output",
        default="assets/app_icon/candidates_preview.png",
        help="Preview sheet output path",
    )
    args = parser.parse_args()
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    candidate_paths: list[Path] = []
    for idx in range(args.count):
        candidate_path = output_dir / f"app_icon_{idx + 1:02d}.png"
        generate_icon(candidate_path, variant_index=idx)
        candidate_paths.append(candidate_path)

    primary_output = Path(args.single_output)
    generate_icon(primary_output, variant_index=0)

    sheet_output = Path(args.sheet_output)
    generate_preview_sheet(candidate_paths, sheet_output)

    print(f"Generated {len(candidate_paths)} icon candidates in: {output_dir}")
    print(f"Generated primary icon: {primary_output}")
    print(f"Generated preview sheet: {sheet_output}")


if __name__ == "__main__":
    main()
