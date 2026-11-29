"""Builds the surface-and-colour matrix: every item colour on every surface, plus small items and
frame-filling close-ups on each surface, so a weak combination (black on black velvet, pink on pink
carpet, white on a white sheet, anything on a busy pattern) shows up before a customer finds it.

Surfaces are CC0 Poly Haven scans, recoloured where needed (pink carpet, black velvet). Items are
drawn garments in real fabric scans, a bag with a thin strap and gap, and a real jacket (its
reference cutout from QA/realset), all recoloured. Each scene is "photographed" with a contact
shadow, lens softness, noise and JPEG, like QA/make_testset.py, so the exact answer is known.

Scene names: M_<surface>__<item>_<colour>_<size>. Deterministic.

  python3 QA/make_matrix.py OUTDIR
  python3 QA/make_matrix.py OUTDIR --closeups N [SURFACE ...]   (close-ups only, quick)
"""
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

sys.path.insert(0, os.path.dirname(__file__))
from make_testset import texture, tile, tint, mask_from_drawing, shading, photograph, save_case, shirt  # noqa: E402

W, H = 1800, 2400  # portrait, like most phone flat-lays; the app works at 1536 on the long side
REAL = os.path.join(os.path.dirname(__file__), "realset")

# name: (Poly Haven id, tile scale, recolour to, recolour amount)
SURFACES = {
    "white_sheet": ("rough_linen", 1.4, (0.93, 0.93, 0.91), 0.9),
    "black_velvet": ("velour_velvet", 1.4, (0.05, 0.05, 0.06), 0.95),
    "pink_carpet": ("dirty_carpet", 1.2, (0.93, 0.55, 0.68), 0.9),
    "beige_carpet": ("wool_boucle", 1.2, (0.78, 0.70, 0.58), 0.85),
    "grey_concrete": ("concrete_floor_02", 1.2, None, 0),
    "light_wood": ("fine_grained_wood", 1.3, None, 0),
    "dark_wood": ("dark_wooden_planks", 1.3, None, 0),
    "white_plaster": ("white_stucco", 2.0, None, 0),
    "marble": ("marble_01", 1.6, None, 0),
    "gingham": ("gingham_check", 1.0, None, 0),
    "floral_pattern": ("floral_jacquard", 1.0, None, 0),
    "denim": ("denim_fabric", 1.2, None, 0),
    "grey_towel": ("terry_cloth", 1.2, (0.58, 0.58, 0.58), 0.9),
    "red_blanket": ("knitted_fleece", 1.2, (0.70, 0.12, 0.12), 0.9),
    "navy_bedding": ("stretch_poplin", 1.2, (0.12, 0.16, 0.32), 0.9),
}

COLOURS = {
    "black": (0.06, 0.06, 0.06), "white": (0.92, 0.92, 0.90), "grey": (0.50, 0.50, 0.50),
    "navy": (0.10, 0.14, 0.30), "red": (0.75, 0.12, 0.12), "pink": (0.93, 0.55, 0.68),
    "beige": (0.78, 0.70, 0.58), "yellow": (0.92, 0.78, 0.15), "patterned": None,
}

ITEMS = ["tee", "trousers", "jacket", "bag"]
FABRIC = {"tee": "cotton_jersey", "trousers": "denim_fabric", "bag": "fabric_leather_02"}


def wrinkles(seed, h, w, amount=0.12):
    rng = np.random.default_rng(seed)
    n = ndimage.gaussian_filter(rng.normal(0, 1, (h // 8, w // 8)), 6)
    n = n / max(1e-6, n.std())
    n = np.asarray(Image.fromarray(n.astype(np.float32)).resize((w, h), Image.BILINEAR))
    return (1 + amount * np.clip(n, -2.5, 2.5))[..., None]


def trousers(d, s, w, h):
    cx, top = w * 0.5, h * 0.12
    pts = [(cx - 0.20 * w, top), (cx + 0.20 * w, top), (cx + 0.25 * w, top + 0.76 * h), (cx + 0.04 * w, top + 0.76 * h),
           (cx, top + 0.22 * h), (cx - 0.04 * w, top + 0.76 * h), (cx - 0.25 * w, top + 0.76 * h)]
    d.polygon([(x * s, y * s) for x, y in pts], fill=255)


def bag(d, s, w, h):
    # A body and a thin strap loop: the surface shows through the loop.
    bx0, by0, bx1, by1 = 0.28 * w, 0.45 * h, 0.72 * w, 0.75 * h
    d.rounded_rectangle([bx0 * s, by0 * s, bx1 * s, by1 * s], radius=0.03 * w * s, fill=255)
    sw = max(3, int(0.012 * w * s))
    d.ellipse([0.34 * w * s, 0.22 * h * s, 0.66 * w * s, 0.62 * h * s], outline=255, width=sw)
    d.rectangle([bx0 * s, by0 * s, bx1 * s, by1 * s], fill=255)


def real_jacket(w, h):
    d = os.path.join(REAL, "michigan_jacket_back_concrete")
    a = np.asarray(Image.open(os.path.join(d, "alpha.png")).convert("L"), dtype=np.float32) / 255
    fg = np.asarray(Image.open(os.path.join(d, "fg.png")).convert("RGB"), dtype=np.float32) / 255
    ys, xs = np.nonzero(a > 0.02)
    a, fg = a[ys.min():ys.max() + 1, xs.min():xs.max() + 1], fg[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    # fit into 80% of the frame
    k = min(0.8 * w / a.shape[1], 0.8 * h / a.shape[0])
    nw, nh = int(a.shape[1] * k), int(a.shape[0] * k)
    a = np.asarray(Image.fromarray((a * 255).astype(np.uint8)).resize((nw, nh), Image.LANCZOS), dtype=np.float32) / 255
    fg = np.asarray(Image.fromarray((fg * 255).astype(np.uint8)).resize((nw, nh), Image.LANCZOS), dtype=np.float32) / 255
    A, F = np.zeros((h, w), np.float32), np.zeros((h, w, 3), np.float32)
    y0, x0 = (h - nh) // 2, (w - nw) // 2
    A[y0:y0 + nh, x0:x0 + nw], F[y0:y0 + nh, x0:x0 + nw] = a, fg
    return A, F


CLOSE = 2.2  # close-ups: the phone is 2.2x nearer, so item and surface look 2.2x bigger


def sharp_tile(pid, w, h, scale, zoom=1.0):
    """A texture tiled at `scale` (relative to the 1k scan), magnified by `zoom`. Magnified
    textures come from the 2k scan, so a close-up shows sharp weave as a real close-up does,
    not a blurry blow-up."""
    if zoom == 1.0:
        return tile(texture(pid), w, h, scale)
    return tile(texture(pid, "2k"), w, h, scale * zoom / 2)


def hem(a, px, seed):
    """Stitching a little inside the item's edge, the cue that tells a person (and a model) where
    a garment ends when the fabric and the surface look alike."""
    d = ndimage.distance_transform_edt(a > 0.5)
    yy, xx = np.mgrid[0:a.shape[0], 0:a.shape[1]]
    on = (np.abs(d - px) < max(1.5, px * 0.08)) & (((xx + yy) // max(4, int(px * 0.35))) % 2 == 0)
    fold = 1 - 0.10 * np.exp(-((d - px * 1.6) / (px * 0.5)) ** 2)  # the hem's turned-over edge
    return (np.where(on, 0.72, 1.0) * fold).astype(np.float32)[..., None]


def item(kind, colour, seed, w, h, rgb=None, pattern="quatrefoil_jacquard_fabric", zoom=1.0):
    """Alpha and colours of an item filling about 80% of a w x h frame, or of the frame magnified
    by `zoom` (a close-up crops a window from it). `colour` names an entry of COLOURS; or pass
    colour=None with `rgb` for any colour, or with rgb=None for `pattern`."""
    if colour is not None:
        rgb = COLOURS[colour]
    W2, H2 = int(w * zoom), int(h * zoom)
    if kind == "jacket":
        a, f = real_jacket(W2, H2)
        w, h = W2, H2
        if rgb is None:
            pat = sharp_tile(pattern, w, h, 0.8, zoom)
            lum = f.mean(axis=2, keepdims=True) / max(1e-3, f[a > 0.5].mean())
            f = np.clip(pat * lum, 0, 1)
        else:
            f = tint(f, rgb)
        return a, np.clip(f * wrinkles(seed, h, w, 0.05), 0, 1)
    draw = {"tee": lambda d, s: shirt(d, s, w, h), "trousers": lambda d, s: trousers(d, s, w, h),
            "bag": lambda d, s: bag(d, s, w, h)}[kind]
    a = mask_from_drawing(w, h, draw)
    if zoom != 1.0:  # the outline scales smoothly; texture and stitching are drawn at full size
        a = np.clip(ndimage.zoom(a, (H2 / h, W2 / w), order=1), 0, 1)
    w, h = a.shape[1], a.shape[0]
    tex = sharp_tile(FABRIC[kind], w, h, 0.6, zoom)
    f = sharp_tile(pattern, w, h, 0.8, zoom) if rgb is None else tint(tex, rgb)
    f = f * shading(a, 0.22) * wrinkles(seed, h, w)
    if zoom != 1.0:
        f = f * hem(a, 0.012 * w, seed)
    return a, np.clip(f, 0, 1)


def place(a, f, size, seed):
    """Puts the item in the frame: normal (about 80% of the frame), small (about a third), or
    a close-up that fills the frame and runs off two edges, with surface along the other two."""
    if size == "normal":
        return a, f
    if size == "small":
        k = 0.4
        sw, sh = int(W * k), int(H * k)
        a2 = np.asarray(Image.fromarray((a * 255).astype(np.uint8)).resize((sw, sh), Image.LANCZOS), dtype=np.float32) / 255
        f2 = np.asarray(Image.fromarray((f * 255).astype(np.uint8)).resize((sw, sh), Image.LANCZOS), dtype=np.float32) / 255
        A, F = np.zeros((H, W), np.float32), np.zeros((H, W, 3), np.float32)
        rng = np.random.default_rng(seed)
        y0, x0 = int(rng.uniform(0.1, 0.5) * H), int(rng.uniform(0.1, 0.5) * W)
        A[y0:y0 + sh, x0:x0 + sw], F[y0:y0 + sh, x0:x0 + sw] = a2, f2
        return A, F
    # close-up: a and f come from item(..., zoom=CLOSE). Take the window, level with the item's
    # middle, where the item covers about 60% of the frame and the surface shows down one side,
    # as in a real close-up of a cuff, hem or side seam.
    ys, xs = np.nonzero(a > 0.5)
    y0 = max(0, min(a.shape[0] - H, int(ys.mean()) - H // 2))
    band = a[y0:y0 + H] > 0.5
    cols = band.sum(0).astype(np.float64)
    best = None
    for x0 in range(0, a.shape[1] - W + 1, 20):
        cover = cols[x0:x0 + W].sum() / (W * H)
        if band[:, x0 + W - 40:x0 + W].mean() < 0.5 and (best is None or abs(cover - 0.6) < best[0]):
            best = (abs(cover - 0.6), x0)
    x0 = best[1] if best else max(0, a.shape[1] - W)
    return a[y0:y0 + H, x0:x0 + W].copy(), f[y0:y0 + H, x0:x0 + W].copy()


def surface(name, zoom=1.0):
    pid, scale, rgb, amount = SURFACES[name]
    bg = sharp_tile(pid, W, H, scale, zoom)
    return tint(bg, rgb, amount) if rgb is not None else bg


def closest_colour(bg):
    m = bg.reshape(-1, 3).mean(0)
    named = {k: v for k, v in COLOURS.items() if v is not None}
    return min(named, key=lambda k: float(np.sum((np.array(named[k]) - m) ** 2)))


def farthest_colour(bg):
    m = bg.reshape(-1, 3).mean(0)
    named = {k: v for k, v in COLOURS.items() if v is not None}
    return max(named, key=lambda k: float(np.sum((np.array(named[k]) - m) ** 2)))


# Random setups: any surface a customer might use, in any colour and light. A frozen list of
# Poly Haven scans (CC0) of indoor fabrics, rugs, floors, tables, tiles and stone, so runs compare.
ANY_SURFACE = """american_walnut_veneer ash_veneer bamboo_veneer bi_stretch black_oak_veneer
black_painted_planks book_pattern brown_floor_tiles brown_leather brushed_concrete caban
cherry_veneer concrete_floor_worn_001 cotton_jersey crepe_georgette crepe_satin curly_teddy_checkered
curly_teddy_natural dark_paneled_wood dark_wood dark_wooden_planks denim_fabric denim_fabric_04
diagonal_parquet dirty_carpet distressed_painted_planks fabric_leather_01 fabric_leather_02
fabric_pattern_05 fabric_pattern_07 faux_fur_geometric fine_grained_wood floor_tiles_06 floral_jacquard
gingham_check granite_tile granite_tile_02 grey_cartago_01 grey_oak_veneer_01 herringbone_parquet
hessian_230 hessian_380 interior_tiles jersey_melange jogging_melange kitchen_wood knitted_fleece
laminate_floor laminate_floor_02 laminate_floor_03 leather_red_02 leather_white linoleum_brown
long_white_tiles marble_01 marble_mosaic_tiles mixed_stone_tiles oak_veneer_01 old_linoleum_flooring_01
old_mosaic_floor old_wooden_floor_01 painted_concrete patterned_plaster_wall patterned_slate_tiles
patterned_terracotta_tiling plank_flooring plastered_wall plywood polar_fleece poly_wool_herringbone
quatrefoil_jacquard_fabric rectangular_parquet ribbed_corduroy rough_linen rubber_tiles scuba_suede
slate_floor smooth_concrete_floor square_tiles_02 stretch_poplin tatami_mat terlenka terracotta_floor_tiles
terrazzo_tiles terry_cloth velour_velvet waffle_pique_cotton white_planks_clean white_stucco wood_floor
wood_table_001 wool_boucle worn_tile_floor""".split()
PATTERNS = """book_pattern curly_teddy_checkered fabric_pattern_05 fabric_pattern_07 faux_fur_geometric
floral_jacquard gingham_check poly_wool_herringbone quatrefoil_jacquard_fabric denim_fabric jersey_melange""".split()


def hls_rgb(h, l, s):
    import colorsys
    return colorsys.hls_to_rgb(h, l, s)


def lighting(rng, h, w):
    """Uneven room light: brighter on one side, sometimes a warm or cool cast."""
    yy, xx = np.mgrid[0:h, 0:w].astype(np.float32)
    ang = rng.uniform(0, 2 * np.pi)
    g = (np.cos(ang) * (xx / w - 0.5) + np.sin(ang) * (yy / h - 0.5))
    k = 1 + rng.uniform(0, 0.8) * g
    cast = np.ones(3, np.float32)
    if rng.random() < 0.4:
        t = rng.uniform(-0.08, 0.08)
        cast = np.array([1 + t, 1, 1 - t], np.float32)
    return (k[..., None] * cast[None, None, :]) * rng.uniform(0.75, 1.1)


def random_scenes(out, n, first_seed=5000, force_size=None, prefix="X"):
    for k in range(n):
        seed = first_seed + k
        rng = np.random.default_rng(seed)
        sid = ANY_SURFACE[rng.integers(len(ANY_SURFACE))]
        bg_scale = rng.uniform(0.6, 2.0)
        bg = tile(texture(sid), W, H, bg_scale)
        recolour = rng.random() < 0.5
        if recolour:  # any shade: pale pink to near black
            shade = (hls_rgb(rng.random(), rng.uniform(0.05, 0.92), rng.uniform(0, 0.8)), rng.uniform(0.6, 0.95))
            bg = tint(bg, *shade)
        light = lighting(rng, H, W)
        mean = np.clip(bg * light, 0, 1).reshape(-1, 3).mean(0)
        kind = ITEMS[rng.integers(len(ITEMS))]
        r = rng.random()
        if r < 0.4:  # deliberately close to the surface colour
            rgb, how = tuple(np.clip(mean + rng.normal(0, 0.05, 3), 0.03, 0.97)), "close to the surface"
        elif r < 0.8:
            rgb, how = hls_rgb(rng.random(), rng.uniform(0.05, 0.93), rng.uniform(0, 1)), "any colour"
        else:
            rgb, how = None, "patterned"
        pattern = PATTERNS[rng.integers(len(PATTERNS))]
        size = ["normal", "normal", "normal", "small", "closeup"][rng.integers(5)]
        size = force_size or size
        zoom = CLOSE if size == "closeup" else 1.0
        if zoom != 1.0:  # nearer the surface too: its texture looks bigger
            bg = sharp_tile(sid, W, H, bg_scale, zoom)
            if recolour:
                bg = tint(bg, *shade)
        bg = np.clip(bg * light, 0, 1)
        a, f = item(kind, None, seed, W, H, rgb=rgb, pattern=pattern, zoom=zoom)
        if size == "normal" and rng.random() < 0.6:  # not always square to the frame
            ang = rng.uniform(-25, 25)
            a = np.clip(ndimage.rotate(a, ang, reshape=False, order=1), 0, 1)
            f = np.clip(np.stack([ndimage.rotate(f[..., c], ang, reshape=False, order=1) for c in range(3)], 2), 0, 1)
        a, f = place(a, f, size, seed)
        if a.max() < 0.5:
            continue
        f = np.clip(f * light, 0, 1)  # the same light falls on the item
        shadow = (rng.uniform(0.1, 0.6), rng.uniform(0.004, 0.02), rng.uniform(0.0, 0.008))
        img, at = photograph(f, a, bg, seed, shadow=shadow)
        colour = "patterned" if rgb is None else "#%02x%02x%02x" % tuple(int(255 * c) for c in rgb)
        save_case(out, f"{prefix}_{k:03d}__{kind}_{size}", img, at, f,
                  {"what": f"{kind} ({colour}, {how}), {size}, on {sid.replace('_', ' ')}"
                           + (" recoloured" if recolour else ""), "surface": sid, "item": kind, "size": size,
                   "colour": colour, "how": how})


def main(out):
    os.makedirs(out, exist_ok=True)
    if len(sys.argv) > 2 and sys.argv[2] == "--random":  # random setups only: --random N
        random_scenes(out, int(sys.argv[3]))
        return
    closeups = len(sys.argv) > 2 and sys.argv[2] == "--closeups"  # close-ups only: --closeups N [surfaces]
    only = set(sys.argv[4:] if closeups else sys.argv[2:])  # optional: limit to some surfaces
    seed = 100
    for si, sname in enumerate(SURFACES):
        if only and sname not in only:
            continue
        bg = surface(sname)
        jobs = [(ITEMS[(si + ci) % len(ITEMS)], c, "normal") for ci, c in enumerate(COLOURS)]
        same, far = closest_colour(bg), farthest_colour(bg)
        jobs += [("bag", same, "small"), ("jacket", same, "closeup"), ("tee", far, "closeup")]
        if closeups:  # and the tee in the surface's own colour, the hardest close-up
            jobs += [("tee", same, "closeup")]
        for kind, colour, size in jobs:
            seed += 1
            if closeups and size != "closeup":
                continue
            zoom = CLOSE if size == "closeup" else 1.0
            a, f = item(kind, colour, seed, W, H, zoom=zoom)
            a, f = place(a, f, size, seed)
            if a.max() < 0.5:
                continue
            img, at = photograph(f, a, surface(sname, zoom) if zoom != 1.0 else bg, seed)
            save_case(out, f"M_{sname}__{kind}_{colour}_{size}", img, at, f,
                      {"what": f"{colour} {kind}, {size}, on {sname.replace('_', ' ')}", "surface": sname,
                       "item": kind, "colour": colour, "size": size, "same_as_surface": colour == same})
    if closeups:
        random_scenes(out, int(sys.argv[3]), first_seed=7000, force_size="closeup", prefix="X")
    elif not only:
        random_scenes(out, int(os.environ.get("MATRIX_RANDOM", "160")))


if __name__ == "__main__":
    main(sys.argv[1])
