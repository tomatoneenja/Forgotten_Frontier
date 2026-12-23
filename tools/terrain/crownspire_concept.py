"""Offline Crownspire concept heightfield. Does not touch Studio."""
import math
import numpy as np
from PIL import Image, ImageDraw, ImageFont

RES = 4.0
X0, X1 = -520.0, 520.0
Z0, Z1 = 140.0, 1600.0

xs = np.arange(X0, X1 + RES, RES)
zs = np.arange(Z0, Z1 + RES, RES)
X, Z = np.meshgrid(xs, zs)


def smooth(a, b, t):
    t = np.clip((t - a) / (b - a), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)


def hash2(ix, iz, seed):
    n = np.sin(ix * 127.1 + iz * 311.7 + seed * 74.7) * 43758.5453
    return n - np.floor(n)


def vnoise(x, z, seed):
    ix, iz = np.floor(x), np.floor(z)
    fx, fz = x - ix, z - iz
    ux = fx * fx * (3 - 2 * fx)
    uz = fz * fz * (3 - 2 * fz)
    a = hash2(ix, iz, seed)
    b = hash2(ix + 1, iz, seed)
    c = hash2(ix, iz + 1, seed)
    d = hash2(ix + 1, iz + 1, seed)
    return a + (b - a) * ux + (c - a) * uz + (a - b - c + d) * ux * uz


def fbm(x, z, seed, octaves=4):
    s = 0.0
    amp = 0.5
    norm = 0.0
    for i in range(octaves):
        s = s + amp * vnoise(x, z, seed + i * 1.7)
        norm += amp
        x, z = x * 2.03 + 1.3, z * 2.03 - 0.7
        amp *= 0.5
    return s / norm


def ridged(x, z, seed):
    n = fbm(x, z, seed)
    return 1.0 - np.abs(n * 2.0 - 1.0)


# Empty corridor between the Greenveil road and the Ironridge road.
FOOT = [
    (-340, 230), (-180, 205), (80, 215), (270, 255), (400, 360),
    (440, 560), (380, 760), (300, 980), (210, 1180), (120, 1400),
    (30, 1520), (-90, 1480), (-210, 1320), (-320, 1120), (-410, 900),
    (-440, 640), (-420, 420), (-370, 300),
]


def poly_sdf(x, z, poly):
    inside = np.zeros(x.shape, dtype=bool)
    best = np.full(x.shape, 1e9)
    j = len(poly) - 1
    for i in range(len(poly)):
        ax, az = poly[i]
        bx, bz = poly[j]
        cond = ((az > z) != (bz > z)) & (x < (bx - ax) * (z - az) / (bz - az + 1e-9) + ax)
        inside ^= cond
        abx, abz = bx - ax, bz - az
        t = np.clip(((x - ax) * abx + (z - az) * abz) / (abx * abx + abz * abz), 0, 1)
        d = np.hypot(ax + abx * t - x, az + abz * t - z)
        best = np.minimum(best, d)
        j = i
    return np.where(inside, best, -best)


def seg_dist(x, z, ax, az, bx, bz):
    abx, abz = bx - ax, bz - az
    t = np.clip(((x - ax) * abx + (z - az) * abz) / (abx * abx + abz * abz), 0, 1)
    return np.hypot(ax + abx * t - x, az + abz * t - z), t


def poly_dist(x, z, pts):
    best = np.full(x.shape, 1e9)
    for a, b in zip(pts, pts[1:]):
        d, _ = seg_dist(x, z, a[0], a[1], b[0], b[1])
        best = np.minimum(best, d)
    return best


WEST = [(-460, 140), (-590, 228), (-700, 310), (-780, 420), (-640, 620), (-560, 760), (-430, 940), (-320, 1120), (-220, 1280), (-120, 1420), (-20, 1560), (60, 1680)]
EAST = [(460, 100), (580, 150), (700, 220), (620, 360), (540, 520), (430, 720), (340, 920), (250, 1120), (180, 1320), (110, 1500), (60, 1680)]
HAVEN_WEST = [(0, -30), (-160, 20), (-320, 80), (-460, 140)]

edge = poly_sdf(X, Z, FOOT)
mask = smooth(-10, 150, edge)
road = np.minimum(np.minimum(poly_dist(X, Z, WEST), poly_dist(X, Z, EAST)), poly_dist(X, Z, HAVEN_WEST))
keep = 1.0 - smooth(18, 56, road)
for kx, kz, r, fade in (
    (0, -20, 210, 90),
    (-460, 150, 120, 70),
    (-850, 400, 150, 70),
    (60, 1680, 110, 70),
    (480, 140, 90, 50),
    (40, 200, 18, 28),
    (0, 180, 16, 24),
):
    d = np.hypot(X - kx, Z - kz)
    keep = np.maximum(keep, 1.0 - smooth(r, r + fade, d))
mask = mask * (1.0 - keep)

# Domain warp so ridges wander.
wx = X + 28 * (fbm(X * 0.004, Z * 0.004, 1.1) - 0.5) * 2
wz = Z + 28 * (fbm(X * 0.004 + 4, Z * 0.004, 2.2) - 0.5) * 2

# Spine of the range. Peaks sit on this curved crest.
# (x, z, summit, half-width)
SPINE = [
    (-150, 340, 270, 230),
    (-90, 470, 340, 250),
    (-20, 620, 410, 270),
    (10, 760, 500, 280),
    (40, 900, 420, 260),
    (20, 1040, 370, 250),
    (-10, 1180, 330, 230),
    (20, 1320, 290, 210),
    (40, 1440, 240, 190),
]

# Secondary horns off the spine.
HORNS = [
    # x, z, top, rx, rz, angle
    (-230, 560, 350, 210, 170, 0.6),
    (180, 520, 360, 210, 170, -0.4),
    (-210, 820, 400, 220, 180, 0.8),
    (190, 860, 380, 210, 175, -0.7),
    (-150, 1080, 340, 200, 170, 0.3),
    (150, 1120, 330, 200, 165, -0.2),
    (-250, 400, 270, 180, 150, 0.4),
    (240, 380, 260, 180, 150, -0.5),
    (-120, 1280, 280, 180, 150, 0.2),
    (120, 1240, 270, 180, 150, -0.3),
]


def horn(x, z, px, pz, top, rx, rz, ang, lean=0.25):
    c, s = math.cos(ang), math.sin(ang)
    dx, dz = x - px, z - pz
    u = (dx * c + dz * s) / rx
    v = (-dx * s + dz * c) / rz
    # Asymmetric horn: one face is a cliff, the other a long shoulder.
    lean_u = u * (1.0 + lean * np.tanh(u * 1.4))
    d = np.sqrt(lean_u * lean_u + v * v)
    t = np.clip(1.0 - d, 0.0, 1.0)
    # Concave alpine profile.
    body = t ** 1.05
    crest = t ** 2.6
    return (top - 40.0) * (0.7 * body + 0.3 * crest)


def spine_field(x, z):
    h = np.zeros(x.shape)
    for a, b in zip(SPINE, SPINE[1:]):
        d, t = seg_dist(x, z, a[0], a[1], b[0], b[1])
        along = a[2] + (b[2] - a[2]) * t
        width = a[3] + (b[3] - a[3]) * t
        # Cols between summits.
        col = np.sin(t * math.pi)
        crest_h = along - 90.0 * col
        across = np.clip(1.0 - d / width, 0.0, 1.0)
        # Sharp crest, concave flanks.
        ridge = (crest_h - 40.0) * (across ** 1.25)
        h = np.maximum(h, ridge)
    for px, pz, top, rx, rz, ang in HORNS:
        h = np.maximum(h, horn(x, z, px, pz, top, rx, rz, ang))
    # Dominant crown horns on the spine.
    for px, pz, top, w in SPINE:
        h = np.maximum(h, horn(x, z, px, pz, top, w * 0.85, w * 0.7, 0.45, 0.35))
    return h


base = 36.0 + 18.0 * (fbm(X * 0.003, Z * 0.003, 3.0) - 0.5)
relief = spine_field(wx, wz)

# Spurs and couloirs. Ridged noise aligned to the spine.
spur = ridged(wx * 0.012 + wz * 0.004, wz * 0.008 - wx * 0.006, 4.4)
couloir = ridged(wx * 0.02 - wz * 0.01, wz * 0.016 + wx * 0.008, 7.1)
lift = smooth(40, 220, relief)
relief = relief + (spur - 0.55) * 36.0 * lift
relief = relief - (1.0 - couloir) * 28.0 * lift

# Broad valleys between the ranks.
VALLEYS = [
    [(-40, 250), (40, 420), (70, 560)],
    [(-280, 620), (-140, 700), (-60, 760)],
    [(250, 700), (140, 760), (60, 800)],
    [(-200, 980), (-80, 960), (20, 980)],
    [(180, 980), (90, 1000), (30, 1040)],
    [(-80, 250), (-120, 380)],
    [(200, 250), (160, 400)],
]
for pts in VALLEYS:
    d = poly_dist(wx, wz, pts)
    cut = 1.0 - smooth(10, 70, d)
    relief = relief - 55.0 * cut * smooth(20, 120, relief)

relief = np.maximum(relief, 0.0)
H = base + relief * mask
# Soft crown cap so the summit stays a horn, not a needle.
over = np.maximum(H - 470.0, 0.0)
H = np.where(H > 470.0, 470.0 + over * 0.35, H)

# Slope
gz, gx = np.gradient(H, RES)
slope = np.hypot(gx, gz)

snowline = 165.0 + 18.0 * (fbm(X * 0.008, Z * 0.008, 8.0) - 0.5) * 2
# Snow holds on crests, shoulders and couloirs. The steepest faces shed it.
snow = (H > snowline) & (slope < 3.1)
snow = snow | ((H > snowline - 70) & (couloir > 0.58) & (slope < 2.2))
rock = (slope > 0.95) & ~snow
grass = ~snow & ~rock

np.save(r"C:\Users\Aaryan Singh\AppData\Local\Temp\crown_h.npy", H)
print("summit", float(H.max()), "at", float(X.flat[H.argmax()]), float(Z.flat[H.argmax()]))

# Shaded top-down plan
ny, nx = H.shape
shade = np.clip(0.55 + (-gx * 0.45 + gz * 0.35), 0.25, 1.15)
col = np.zeros((ny, nx, 3))
col[:] = (92, 128, 70)
col[grass & (H > 70)] = (78, 112, 64)
col[rock] = (92, 96, 104)
col[snow] = (232, 238, 246)
# strata
strata = rock & (np.sin(H * 0.08 + fbm(X * 0.02, Z * 0.02, 5.0) * 4) > 0.72)
col[strata] = (118, 114, 112)
img = np.clip(col * shade[..., None], 0, 255).astype(np.uint8)
# flip so north is up
img = img[::-1]
plan = Image.fromarray(img, "RGB").resize((nx * 3, ny * 3), Image.NEAREST)
plan.save(r"C:\Users\Aaryan Singh\AppData\Local\Temp\crown_plan_raw.png")
print(plan.size)


def render(cam, target, path, title):
    cam = np.array(cam, dtype=float)
    target = np.array(target, dtype=float)
    fwd = target - cam
    fwd /= np.linalg.norm(fwd)
    right = np.cross(fwd, np.array([0.0, 1.0, 0.0]))
    right /= np.linalg.norm(right)
    up = np.cross(right, fwd)
    W, Hh = 1100, 640
    fov = math.radians(48)
    f = (W * 0.5) / math.tan(fov * 0.5)
    canvas = np.zeros((Hh, W, 3), dtype=np.float32)
    sky_t = np.linspace(0, 1, Hh)[:, None]
    canvas[:] = np.array([92, 150, 214]) * (1 - sky_t[..., None]) + np.array([186, 214, 236]) * sky_t[..., None]
    depth = np.full((Hh, W), 1e9)
    light = np.array([-0.45, 0.75, -0.4])
    light /= np.linalg.norm(light)
    relx = X - cam[0]
    rely = H - cam[1]
    relz = Z - cam[2]
    cz = relx * fwd[0] + rely * fwd[1] + relz * fwd[2]
    sx = W * 0.5 + (relx * right[0] + rely * right[1] + relz * right[2]) / np.maximum(cz, 1) * f
    sy = Hh * 0.5 - (relx * up[0] + rely * up[1] + relz * up[2]) / np.maximum(cz, 1) * f

    def tri(a, b, c, color):
        pts = (a, b, c)
        if any(p[2] < 8 for p in pts):
            return
        minx = max(0, int(math.floor(min(p[0] for p in pts))))
        maxx = min(W - 1, int(math.ceil(max(p[0] for p in pts))))
        miny = max(0, int(math.floor(min(p[1] for p in pts))))
        maxy = min(Hh - 1, int(math.ceil(max(p[1] for p in pts))))
        if maxx < minx or maxy < miny:
            return
        px, py = np.meshgrid(np.arange(minx, maxx + 1) + 0.5, np.arange(miny, maxy + 1) + 0.5)
        (x0, y0, z0), (x1, y1, z1), (x2, y2, z2) = pts
        den = (y1 - y2) * (x0 - x2) + (x2 - x1) * (y0 - y2)
        if abs(den) < 1e-6:
            return
        w0 = ((y1 - y2) * (px - x2) + (x2 - x1) * (py - y2)) / den
        w1 = ((y2 - y0) * (px - x2) + (x0 - x2) * (py - y2)) / den
        w2 = 1 - w0 - w1
        inside = (w0 >= 0) & (w1 >= 0) & (w2 >= 0)
        zz = w0 * z0 + w1 * z1 + w2 * z2
        region_d = depth[miny:maxy + 1, minx:maxx + 1]
        closer = inside & (zz < region_d)
        if not closer.any():
            return
        fog = np.clip((zz - 500) / 2200, 0, 0.65)
        shade_c = color[None, None, :] * (1 - fog[..., None]) + np.array([170, 196, 220]) * fog[..., None]
        region = canvas[miny:maxy + 1, minx:maxx + 1]
        region[closer] = shade_c[closer]
        region_d[closer] = zz[closer]

    for iz in range(0, ny - 1):
        for ix in range(0, nx - 1):
            q = [(sx[iz, ix], sy[iz, ix], cz[iz, ix]),
                 (sx[iz, ix + 1], sy[iz, ix + 1], cz[iz, ix + 1]),
                 (sx[iz + 1, ix], sy[iz + 1, ix], cz[iz + 1, ix]),
                 (sx[iz + 1, ix + 1], sy[iz + 1, ix + 1], cz[iz + 1, ix + 1])]
            nrm = np.array([-gx[iz, ix], 1.0, -gz[iz, ix]])
            nrm /= np.linalg.norm(nrm)
            lit = 0.42 + 0.58 * max(0.0, float(nrm @ light))
            color = col[iz, ix] * lit
            tri(q[0], q[1], q[2], color)
            tri(q[1], q[3], q[2], color)
    out = Image.fromarray(np.clip(canvas, 0, 255).astype(np.uint8), "RGB")
    dr = ImageDraw.Draw(out)
    dr.rectangle([0, 0, W, 34], fill=(28, 44, 64))
    dr.text((12, 10), title, fill=(255, 255, 255))
    out.save(path)
    print(path)


render((40, 180, -520), (0, 180, 820), r"D:\Forgotten_Frontier\docs\crownspire\crownspire_concept_haven.png", "Crownspire concept from Haven")
render((1100, 520, 250), (0, 160, 820), r"D:\Forgotten_Frontier\docs\crownspire\crownspire_concept_east.png", "Crownspire concept from the east")
plan.save(r"D:\Forgotten_Frontier\docs\crownspire\crownspire_concept_plan.png")
