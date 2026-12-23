"""Generate original 128px item icon family for Forgotten Frontier Prompt 2."""
from __future__ import annotations

import hashlib
import os
import re
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
ITEMS = ROOT / "src" / "shared" / "definitions" / "Items.luau"
OUT = ROOT / "assets" / "icons"

PALETTE = {
    "bg": (28, 34, 44, 255),
    "slate": (58, 66, 78, 255),
    "gold": (212, 175, 55, 255),
    "teal": (64, 180, 170, 255),
    "ivory": (240, 236, 224, 255),
    "wood": (120, 86, 48, 255),
    "copper": (184, 115, 64, 255),
    "iron": (150, 154, 162, 255),
}


def item_records(text: str) -> list[tuple[str, str]]:
    ids = re.findall(r'\tid = "([^"]+)"', text)
    keys = re.findall(r'iconKey = "([^"]+)"', text)
    # Fallback: iconKey is always icon_ .. id for generated records, explicit otherwise.
    records = []
    if len(ids) == len(keys):
        return list(zip(ids, keys))
    for item_id in ids:
        records.append((item_id, "icon_" + item_id))
    # Prefer explicit keys when present by scanning nearby; keep id-based keys as family names.
    explicit = set(keys)
    out = []
    for item_id, fallback in records:
        key = "icon_" + item_id
        if key not in explicit and fallback:
            key = fallback
        out.append((item_id, key if key in explicit or True else fallback))
    return out


def category_for(item_id: str) -> str:
    if item_id.startswith("tool_"):
        return "tool"
    if item_id.startswith("weapon_"):
        return "weapon"
    if item_id.startswith("armour_"):
        return "armour"
    if item_id.startswith("equip_") or item_id.startswith("unique_"):
        return "equip"
    if item_id.startswith("ore_") or "crystal" in item_id or item_id.startswith("stone_"):
        return "ore"
    if item_id.startswith("ingot_") or item_id.startswith("bar_"):
        return "ingot"
    if item_id.startswith("log_") or item_id.startswith("wood_"):
        return "log"
    if item_id.startswith("fish_"):
        return "fish"
    if item_id.startswith("consumable_") or item_id.startswith("cons_") or "salve" in item_id or "potion" in item_id:
        return "consumable"
    if item_id.startswith("quest_"):
        return "quest"
    return "material"


def accent_for(item_id: str) -> tuple[int, int, int, int]:
    digest = hashlib.md5(item_id.encode("utf-8")).digest()
    return (80 + digest[0] % 140, 70 + digest[1] % 140, 60 + digest[2] % 140, 255)


def draw_icon(item_id: str) -> Image.Image:
    img = Image.new("RGBA", (128, 128), PALETTE["bg"])
    draw = ImageDraw.Draw(img)
    draw.rounded_rectangle((6, 6, 121, 121), radius=16, outline=PALETTE["gold"], width=3)
    draw.rounded_rectangle((12, 12, 115, 115), radius=12, fill=PALETTE["slate"])
    kind = category_for(item_id)
    accent = accent_for(item_id)
    if kind == "ore":
        draw.polygon([(64, 28), (98, 58), (84, 100), (40, 96), (30, 56)], fill=accent)
        draw.polygon([(64, 40), (86, 60), (76, 88), (48, 84), (42, 60)], fill=PALETTE["teal"])
    elif kind == "ingot":
        draw.polygon([(34, 78), (50, 46), (94, 46), (78, 78)], fill=accent)
        draw.rectangle((34, 78, 94, 96), fill=PALETTE["copper"] if "copper" in item_id else PALETTE["iron"])
    elif kind == "log":
        draw.rounded_rectangle((30, 50, 98, 82), radius=12, fill=PALETTE["wood"])
        draw.ellipse((86, 50, 106, 82), fill=accent)
    elif kind == "fish":
        draw.ellipse((28, 48, 92, 84), fill=accent)
        draw.polygon([(90, 66), (112, 48), (112, 84)], fill=PALETTE["teal"])
        draw.ellipse((44, 58, 52, 66), fill=PALETTE["ivory"])
    elif kind == "tool":
        draw.rectangle((60, 34, 70, 100), fill=PALETTE["wood"])
        draw.polygon([(42, 40), (88, 40), (80, 58), (50, 58)], fill=accent)
    elif kind == "weapon":
        draw.polygon([(64, 22), (74, 78), (54, 78)], fill=PALETTE["iron"])
        draw.rectangle((50, 78, 78, 88), fill=PALETTE["gold"])
        draw.rectangle((60, 88, 68, 108), fill=PALETTE["wood"])
    elif kind == "armour":
        draw.polygon([(40, 40), (88, 40), (96, 100), (32, 100)], fill=accent)
        draw.rectangle((54, 52, 74, 72), fill=PALETTE["teal"])
    elif kind == "equip":
        draw.ellipse((36, 36, 92, 92), outline=PALETTE["gold"], width=8)
        draw.ellipse((54, 54, 74, 74), fill=accent)
    elif kind == "consumable":
        draw.rounded_rectangle((48, 30, 80, 100), radius=10, fill=accent)
        draw.rectangle((56, 22, 72, 34), fill=PALETTE["gold"])
    elif kind == "quest":
        draw.regular_polygon((64, 64, 34), 6, fill=PALETTE["gold"])
        draw.regular_polygon((64, 64, 18), 6, fill=PALETTE["teal"])
    else:
        draw.rounded_rectangle((38, 38, 90, 90), radius=10, fill=accent)
        draw.rectangle((48, 48, 80, 80), outline=PALETTE["ivory"], width=2)
    return img


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    text = ITEMS.read_text(encoding="utf-8")
    ids = re.findall(r'\n\t([a-z0-9_]+) = \{', text)
    ids += re.findall(r'\n\t[a-z0-9_]+ = [A-Za-z]+\("([^"]+)"', text)
    ids += re.findall(r'id = "([^"]+)"', text)
    # unique preserve order
    seen = set()
    unique = []
    for item_id in ids:
        if item_id not in seen and item_id not in {"ById"}:
            seen.add(item_id)
            unique.append(item_id)
    ids = unique
    written = []
    for item_id in ids:
        icon = draw_icon(item_id)
        path = OUT / f"icon_{item_id}.png"
        icon.save(path)
        written.append(path.name)
    print(f"wrote {len(written)} icons to {OUT}")


if __name__ == "__main__":
    main()
