import json
from pathlib import Path

root = Path(__file__).resolve().parents[1]
ids = json.loads((root / "assets" / "icons" / "ICON_ASSET_IDS.json").read_text(encoding="utf-8"))
lines = [
    "--!strict",
    "--[[",
    "	Original 128px item icon family uploaded to the development universe on 2026-12-22.",
    "	Prompt 3 restyles inventory chrome around these iconKeys.",
    "]]",
    "",
    "local ItemIcons = {}",
    "",
    "ItemIcons.ByKey = {",
]
for key in sorted(ids):
    lines.append(f'\t{key} = "{ids[key]}",')
lines += [
    "} :: { [string]: string }",
    "",
    "function ItemIcons.get(iconKey: string): string?",
    "	return ItemIcons.ByKey[iconKey]",
    "end",
    "",
    "return ItemIcons",
    "",
]
(root / "src" / "shared" / "definitions" / "ItemIcons.luau").write_text("\n".join(lines), encoding="utf-8")
print("wrote", len(ids))
