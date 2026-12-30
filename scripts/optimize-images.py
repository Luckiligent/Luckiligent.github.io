"""Refresh the site's WebP previews from the original PNGs (requires Pillow)."""
from pathlib import Path

from PIL import Image, ImageOps

root = Path(__file__).resolve().parents[1] / "assets" / "img"
for source in sorted(root.glob("*.png")):
    if source.name.startswith("favicon"):
        continue
    portrait = source.stem == "clx"
    with Image.open(source) as original:
        image = ImageOps.exif_transpose(original)
        image.thumbnail((420, 560) if portrait else (520, 390), Image.Resampling.LANCZOS)
        output = source.with_suffix(".webp")
        image.save(output, quality=87 if portrait else 90, method=6)
        print(f"{source.name}: {source.stat().st_size // 1024} KiB → {output.stat().st_size // 1024} KiB")
