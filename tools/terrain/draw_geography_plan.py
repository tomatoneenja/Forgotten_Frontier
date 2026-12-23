"""Draw a dimensioned top-down geography plan for Forgotten Frontier terrain production."""

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

OUT = Path(r"D:\Forgotten_Frontier\docs\terrain-screenshots\geography_plan_stage2.png")

# World window in studs
X0, X1 = -2100, 2100
Z0, Z1 = -800, 4300
SCALE = 0.22  # px per stud
PAD = 70

W = int((X1 - X0) * SCALE) + PAD * 2
H = int((Z1 - Z0) * SCALE) + PAD * 2 + 40


def xz(x: float, z: float) -> tuple[int, int]:
    px = PAD + int((x - X0) * SCALE)
    py = PAD + int((Z1 - z) * SCALE)  # +Z north is up
    return px, py


def poly(draw: ImageDraw.ImageDraw, pts: list[tuple[float, float]], fill, outline=None, width=2):
    draw.polygon([xz(x, z) for x, z in pts], fill=fill, outline=outline)
    if outline:
        draw.line([xz(x, z) for x, z in pts] + [xz(*pts[0])], fill=outline, width=width)


def label(draw: ImageDraw.ImageDraw, x: float, z: float, text: str, fill=(20, 20, 20)):
    px, py = xz(x, z)
    draw.text((px, py), text, fill=fill)


def main() -> None:
    img = Image.new("RGB", (W, H), (236, 232, 220))
    draw = ImageDraw.Draw(img)

    # Irregular landmass
    land = [
        (-420, -640),
        (-980, -520),
        (-1560, -180),
        (-1780, 280),
        (-1680, 820),
        (-1320, 1180),
        (-980, 1420),
        (-620, 1760),
        (-540, 2140),
        (-500, 2680),
        (-460, 3180),
        (-380, 3680),
        (-220, 4040),
        (40, 4160),
        (280, 4020),
        (460, 3620),
        (520, 3120),
        (560, 2620),
        (620, 2140),
        (780, 1680),
        (1180, 1280),
        (1580, 860),
        (1760, 380),
        (1680, -80),
        (1220, -360),
        (620, -520),
        (80, -600),
    ]
    poly(draw, land, fill=(168, 176, 142), outline=(70, 78, 62), width=3)

    # Water
    waters = [
        ([(-90, -560), (70, -545), (120, -470), (40, -410), (-80, -430), (-130, -500)], (70, 120, 150)),
        ([(-980, -40), (-860, -160), (-700, -190), (-560, -90), (-590, 40), (-760, 90), (-940, 40)], (70, 120, 150)),
        ([(620, -40), (700, 40), (640, 140), (560, 250), (520, 340)], (70, 130, 160)),
        ([(-160, 3480), (40, 3460), (150, 3560), (90, 3700), (-80, 3720), (-190, 3600)], (60, 90, 110)),
        ([(150, 2500), (210, 2490), (230, 2540), (180, 2570)], (80, 130, 145)),
    ]
    for pts, color in waters:
        poly(draw, pts, fill=color, outline=(30, 60, 80), width=1)

    # Region labels / centres
    regions = [
        (0, -20, "FRONTIER HAVEN"),
        (-900, 220, "GREENVEIL WOODS"),
        (900, 260, "IRONRIDGE PASS"),
        (20, 1220, "WAYFARER'S REST"),
        (0, 2500, "FORGOTTEN RUINS"),
        (0, 3450, "ASHENWILDS"),
        (0, 4020, "DUNGEON GATE"),
        (-760, -80, "Silvermere"),
        (-900, 520, "Ancient Grove"),
        (920, 520, "Upper Ridge"),
        (-180, 2500, "Sunken Temple"),
        (180, 2520, "Library"),
    ]
    for x, z, name in regions:
        px, py = xz(x, z)
        draw.ellipse((px - 4, py - 4, px + 4, py + 4), fill=(40, 40, 40))
        draw.text((px + 8, py - 8), name, fill=(20, 20, 20))

    # Routes
    routes = [
        [(0, 0), (-280, 70), (-520, 200), (-500, 520), (-160, 1100), (20, 1220)],
        [(0, 0), (280, 40), (470, 100), (460, 400), (180, 1020), (20, 1220)],
        [(20, 1220), (0, 1800), (0, 2140), (0, 2500), (0, 3000), (0, 3600), (0, 4020)],
        [(-900, 520), (-820, 900), (-500, 1600), (-180, 2300)],
        [(920, 520), (700, 1400), (200, 2200)],
    ]
    for route in routes:
        draw.line([xz(x, z) for x, z in route], fill=(120, 70, 30), width=2)

    # Scale bar 500 studs
    sx, sy = xz(-1900, -720)
    draw.line([(sx, sy), (sx + int(500 * SCALE), sy)], fill=(0, 0, 0), width=3)
    draw.text((sx, sy + 6), "500 studs", fill=(0, 0, 0))

    # North arrow
    nx, ny = xz(1900, 4000)
    draw.polygon([(nx, ny - 18), (nx - 8, ny + 10), (nx + 8, ny + 10)], fill=(0, 0, 0))
    draw.text((nx - 6, ny + 14), "N", fill=(0, 0, 0))

    draw.text((PAD, 16), "Forgotten Frontier — Stage 2 geography plan  |  +X east  +Z north  |  Wayfarer z=1220", fill=(0, 0, 0))
    draw.text((PAD, H - 28), "Planning diagram, not a Studio capture. Irregular landmass inside ~4000 x 4800 because live north-south route Z is preserved.", fill=(40, 40, 40))

    OUT.parent.mkdir(parents=True, exist_ok=True)
    img.save(OUT)
    print(f"wrote {OUT}")


if __name__ == "__main__":
    main()
