#!/usr/bin/env python3
"""
Builds the Android status bar icon of the notifications (ic_stat_econoris.png) from the yellow logo.

Android draws that icon in a single color, from the alpha channel only. The black lines of the logo
(veins, heart of the flower) must therefore become holes, or the flower turns into a plain blob.
At small sizes the thinnest veins fade out, but thickening them would eat the petals: they are kept as is.

Needs Pillow (pip install pillow). Run it from anywhere, after a change of the logo:

    python3 scripts/generate_notification_icon.py
"""
from pathlib import Path

from PIL import Image

APP_FOLDER = Path(__file__).resolve().parent.parent
LOGO_PATH = APP_FOLDER / 'assets' / 'icons' / 'icon-1024.png'
ANDROID_RESOURCES_FOLDER = APP_FOLDER / 'android' / 'app' / 'src' / 'main' / 'res'
ICON_FILE_NAME = 'ic_stat_econoris.png'

# Android canvas sizes of a 24 dp icon, per screen density
DENSITY_SIZES = {'mdpi': 24, 'hdpi': 36, 'xhdpi': 48, 'xxhdpi': 72, 'xxxhdpi': 96}

# Android asks for a 2 dp margin around the 20 dp drawing of a 24 dp icon
CONTENT_RATIO = 20 / 24

# The shapes are drawn this many times larger, then reduced: smooth edges without blur
SUPERSAMPLING = 8

# Pixels darker than this, inside the flower, are the black lines of the logo
DARK_LINE_LUMINANCE = 110


def flower_masks(logo: Image.Image) -> tuple[Image.Image, Image.Image]:
    """Returns the silhouette of the flower and its black lines, cropped to the flower."""
    rgba = logo.convert('RGBA')
    alpha = rgba.getchannel('A')
    luminance = rgba.convert('L')

    silhouette = alpha.point(lambda value: 255 if value >= 128 else 0)
    dark = Image.eval(luminance, lambda value: 255 if value < DARK_LINE_LUMINANCE else 0)
    lines = Image.composite(dark, Image.new('L', rgba.size, 0), silhouette)

    box = silhouette.getbbox()
    return silhouette.crop(box), lines.crop(box)


def fit_in_square(mask: Image.Image, side: int) -> Image.Image:
    """Scales the mask to fit a square of this side, centered, keeping its proportions."""
    scale = side / max(mask.size)
    resized = mask.resize((round(mask.width * scale), round(mask.height * scale)), Image.LANCZOS)
    resized = resized.point(lambda value: 255 if value >= 128 else 0)

    square = Image.new('L', (side, side), 0)
    square.paste(resized, ((side - resized.width) // 2, (side - resized.height) // 2))
    return square


def status_icon(silhouette: Image.Image, lines: Image.Image, canvas: int) -> Image.Image:
    """Draws the white icon on a transparent canvas of this size."""
    content = round(canvas * CONTENT_RATIO)
    big_content = content * SUPERSAMPLING
    big_canvas = canvas * SUPERSAMPLING

    big_silhouette = fit_in_square(silhouette, big_content)
    big_lines = fit_in_square(lines, big_content)

    # The black lines are cut out of the silhouette
    shape = Image.composite(Image.new('L', big_silhouette.size, 0), big_silhouette, big_lines)

    big_alpha = Image.new('L', (big_canvas, big_canvas), 0)
    margin = (big_canvas - big_content) // 2
    big_alpha.paste(shape, (margin, margin))

    alpha = big_alpha.resize((canvas, canvas), Image.BOX)
    icon = Image.new('RGBA', (canvas, canvas), (255, 255, 255, 0))
    icon.putalpha(alpha)
    return icon


def main() -> None:
    silhouette, lines = flower_masks(Image.open(LOGO_PATH))

    for density, canvas in DENSITY_SIZES.items():
        icon_path = ANDROID_RESOURCES_FOLDER / f'drawable-{density}' / ICON_FILE_NAME
        icon_path.parent.mkdir(parents=True, exist_ok=True)
        status_icon(silhouette, lines, canvas).save(icon_path, optimize=True)
        print(f'{density}: {canvas}x{canvas} -> {icon_path.relative_to(APP_FOLDER)}')


if __name__ == '__main__':
    main()
