"""Builds the surface-and-colour matrix: every item colour on every surface, plus small items and
frame-filling close-ups on each surface, so a weak combination (black on black velvet, pink on pink
carpet, white on a white sheet, anything on a busy pattern) shows up before a customer finds it.

Surfaces are CC0 Poly Haven scans, recoloured where needed (pink carpet, black velvet). Items are
drawn garments in real fabric scans, a bag with a thin strap and gap, and a real jacket (its
reference cutout from QA/realset), all recoloured. Each scene is "photographed" with a contact
shadow, lens softness, noise and JPEG, like QA/make_testset.py, so the exact answer is known.

Scene names: M_<surface>__<item>_<colour>_<size>. Deterministic.

  python3 QA/make_matrix.py OUTDIR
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


def item(kind, colour, seed, w, h):
    """Alpha and colours of an item filling about 80% of a w x h frame."""
    if kind == "jacket":
        a, f = real_jacket(w, h)
        rgb = COLOURS[colour]
        if rgb is None:
            pat = tile(texture("quatrefoil_jacquard_fabric"), w, h, 0.8)
            lum = f.mean(axis=2, keepdims=True) / max(1e-3, f[a > 0.5].mean())
            f = np.clip(pat * lum, 0, 1)
        else:
            f = tint(f, rgb)
        return a, np.clip(f * wrinkles(seed, h, w, 0.05), 0, 1)
    draw = {"tee": lambda d, s: shirt(d, s, w, h), "trousers": lambda d, s: trousers(d, s, w, h),
            "bag": lambda d, s: bag(d, s, w, h)}[kind]
    a = mask_from_drawing(w, h, draw)
    rgb = COLOURS[colour]
    tex = tile(texture(FABRIC[kind]), w, h, 0.6)
    f = tile(texture("quatrefoil_jacquard_fabric"), w, h, 0.8) if rgb is None else tint(tex, rgb)
    f = f * shading(a, 0.22) * wrinkles(seed, h, w)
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
    # close-up: scale up 2.2x and take a window whose top-left corner sits inside the item
    k = 2.2
    big_a = ndimage.zoom(a, k, order=1)
    big_f = np.stack([ndimage.zoom(f[..., c], k, order=1) for c in range(3)], axis=2)
    ys, xs = np.nonzero(big_a > 0.5)
    cy, cx = int(ys.mean()), int(xs.max() - 0.35 * W)  # surface shows along the right edge
    y0 = max(0, min(big_a.shape[0] - H, cy - H // 2))
    x0 = max(0, min(big_a.shape[1] - W, cx - W // 2))
    return big_a[y0:y0 + H, x0:x0 + W].copy(), big_f[y0:y0 + H, x0:x0 + W].copy()


def surface(name):
    pid, scale, rgb, amount = SURFACES[name]
    bg = tile(texture(pid), W, H, scale)
    return tint(bg, rgb, amount) if rgb is not None else bg


def closest_colour(bg):
    m = bg.reshape(-1, 3).mean(0)
    named = {k: v for k, v in COLOURS.items() if v is not None}
    return min(named, key=lambda k: float(np.sum((np.array(named[k]) - m) ** 2)))


def farthest_colour(bg):
    m = bg.reshape(-1, 3).mean(0)
    named = {k: v for k, v in COLOURS.items() if v is not None}
    return max(named, key=lambda k: float(np.sum((np.array(named[k]) - m) ** 2)))


def main(out):
    os.makedirs(out, exist_ok=True)
    only = set(sys.argv[2:])  # optional: limit to some surfaces, for a quick local look
    seed = 100
    for si, sname in enumerate(SURFACES):
        if only and sname not in only:
            continue
        bg = surface(sname)
        jobs = [(ITEMS[(si + ci) % len(ITEMS)], c, "normal") for ci, c in enumerate(COLOURS)]
        same, far = closest_colour(bg), farthest_colour(bg)
        jobs += [("bag", same, "small"), ("jacket", same, "closeup"), ("tee", far, "closeup")]
        for kind, colour, size in jobs:
            seed += 1
            a, f = item(kind, colour, seed, W, H)
            a, f = place(a, f, size, seed)
            if a.max() < 0.5:
                continue
            img, at = photograph(f, a, bg, seed)
            save_case(out, f"M_{sname}__{kind}_{colour}_{size}", img, at, f,
                      {"what": f"{colour} {kind}, {size}, on {sname.replace('_', ' ')}", "surface": sname,
                       "item": kind, "colour": colour, "size": size, "same_as_surface": colour == same})


if __name__ == "__main__":
    main(sys.argv[1])
