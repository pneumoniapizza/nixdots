#!/usr/bin/env python3
"""Render the Gotham wallpapers into assets/wallpapers/.

    python3 gen.py [WIDTH HEIGHT] [OUTDIR]     # default 2560 1440 ../../../assets/wallpapers
    nix shell nixpkgs#python3Packages.pillow nixpkgs#python3Packages.numpy -c python3 gen.py 1920 1080

Everything is drawn from the palette in home/theme/palette.nix.
"""
import sys, os, random
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

W = int(sys.argv[1]) if len(sys.argv) > 2 else 2560
H = int(sys.argv[2]) if len(sys.argv) > 2 else 1440
OUT = sys.argv[3] if len(sys.argv) > 3 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../assets/wallpapers")
os.makedirs(OUT, exist_ok=True)

def hx(s): s = s.lstrip("#"); return np.array([int(s[i:i+2], 16) for i in (0, 2, 4)], float)
def mix(a, b, t): return a + (b - a) * t

BG, DIM, ALT, SURF, BORDER = hx("0a0f14"), hx("070b0f"), hx("11151c"), hx("091f2e"), hx("0a3749")
MUTED, OUTLINE, FGDIM, FG = hx("245361"), hx("3e7786"), hx("599cab"), hx("99d1ce")
YELLOW, ORANGE, GREEN, CYAN, BLUE = hx("edb443"), hx("d26937"), hx("26a98b"), hx("33859e"), hx("3b8eab")

def save(arr, name, grain=1.6, seed=1):
    rng = np.random.default_rng(seed)
    arr = arr + rng.normal(0, grain, arr.shape[:2])[..., None]   # dither: no banding
    img = Image.fromarray(np.clip(arr, 0, 255).astype(np.uint8))
    img.save(os.path.join(OUT, name), quality=95, subsampling=0)
    print("wrote", name, img.size)

def vignette(arr, strength=0.35):
    y, x = np.mgrid[0:arr.shape[0], 0:arr.shape[1]]
    d = np.hypot((x - arr.shape[1] / 2) / (arr.shape[1] / 2), (y - arr.shape[0] / 2) / (arr.shape[0] / 2))
    return arr * (1 - strength * np.clip(d - 0.35, 0, 1) ** 1.5)[..., None]

# ───────────────────────── 1. skyline ─────────────────────────
def skyline():
    S = 2                                   # supersample for clean edges
    w, h = W * S, H * S
    horizon = 0.80
    yy = np.linspace(0, 1, h)[:, None, None]
    sky_top, sky_low = BG, mix(SURF, CYAN, 0.16)
    t = np.clip(yy / horizon, 0, 1) ** 1.6
    sky = (mix(sky_top, sky_low, t) * np.ones((1, w, 1))).astype(float)
    # moon glow
    mx, my, mr = int(w * 0.24), int(h * 0.20), int(h * 0.045)
    glow = Image.new("L", (w, h), 0)
    gd = ImageDraw.Draw(glow); gd.ellipse([mx - mr * 4, my - mr * 4, mx + mr * 4, my + mr * 4], fill=60)
    glow = np.asarray(glow.filter(ImageFilter.GaussianBlur(mr * 2.2)), float)[..., None] / 255
    sky = sky + glow * (FG - sky) * 0.35
    img = Image.fromarray(np.clip(sky, 0, 255).astype(np.uint8)).convert("RGBA")
    # crescent moon: disc minus an offset disc, painted through a mask (no fake "sky" fill)
    disc = Image.new("L", (w, h), 0); ImageDraw.Draw(disc).ellipse([mx - mr, my - mr, mx + mr, my + mr], fill=255)
    cut = Image.new("L", (w, h), 0)
    ImageDraw.Draw(cut).ellipse([mx - mr + mr * 0.5, my - mr - mr * 0.18, mx + mr + mr * 0.5, my + mr - mr * 0.18], fill=255)
    mask = np.clip(np.asarray(disc, float) - np.asarray(cut, float), 0, 255)
    mask = Image.fromarray(mask.astype(np.uint8)).filter(ImageFilter.GaussianBlur(S * 0.8))
    moon = Image.new("RGBA", (w, h), tuple(int(c) for c in mix(FGDIM, FG, 0.6)) + (255,))
    img.paste(moon, (0, 0), mask)
    d = ImageDraw.Draw(img)

    rnd = random.Random(7)
    layers = [  # (color, min/max width, min/max height frac, window prob, haze after, base y)
        dict(col=mix(SURF, CYAN, 0.10), bw=(70, 150), bh=(0.20, 0.42), lit=0.07, haze=0.40, wcol=[FGDIM], wa=70),
        dict(col=mix(BG, SURF, 0.55),  bw=(90, 200), bh=(0.16, 0.50), lit=0.13, haze=0.30, wcol=[FGDIM, YELLOW], wa=130),
        dict(col=DIM,                  bw=(120, 260), bh=(0.10, 0.36), lit=0.18, haze=0.0, wcol=[YELLOW, YELLOW, FGDIM, ORANGE], wa=215),
    ]
    for li, L in enumerate(layers):
        layer = Image.new("RGBA", (w, h), (0, 0, 0, 0)); ld = ImageDraw.Draw(layer)
        col = tuple(int(c) for c in L["col"]) + (255,)
        x = -rnd.randint(0, 80) * S
        base = int(h * (horizon + 0.05 + 0.02 * li))
        wc = 7 * S * (1 + li * 0.35); wh = 10 * S * (1 + li * 0.35)   # window cell size grows nearer
        while x < w:
            bw = rnd.randint(*L["bw"]) * S
            bh = int(h * rnd.uniform(*L["bh"]))
            top = base - bh
            ld.rectangle([x, top, x + bw, h], fill=col)
            r = rnd.random()
            if r < 0.30:      # stepped crown
                sw = int(bw * 0.6); sh = int(bh * rnd.uniform(0.08, 0.18))
                ld.rectangle([x + (bw - sw) // 2, top - sh, x + (bw + sw) // 2, top], fill=col)
            elif r < 0.55:    # antenna
                ax = x + bw // 2; ld.rectangle([ax - S, top - int(h * 0.05), ax + S, top], fill=col)
            elif r < 0.65:    # gabled roof
                ld.polygon([(x, top), (x + bw // 2, top - int(bw * 0.28)), (x + bw, top)], fill=col)
            # windows
            cols = max(1, int((bw - 2 * wc) // (wc * 1.8)))
            rows = max(1, int((base - top - 2 * wh) // (wh * 1.8)))
            for cx in range(cols):
                for cy in range(rows):
                    if rnd.random() < L["lit"]:
                        wcol = rnd.choice(L["wcol"])
                        px = x + wc + cx * wc * 1.8; py = top + wh + cy * wh * 1.8
                        ld.rectangle([px, py, px + wc * 0.8, py + wh * 0.8], fill=tuple(int(c) for c in wcol) + (L["wa"],))
            x += bw + rnd.randint(0, 10) * S
        img = Image.alpha_composite(img, layer)
        if L["haze"]:   # atmospheric haze between layers
            haze = np.asarray(img.convert("RGB"), float)
            fogc = mix(sky_low, SURF, 0.2)
            gy = np.clip((np.linspace(0, 1, h)[:, None, None] - 0.45) / 0.55, 0, 1)
            haze = haze + (fogc - haze) * (gy * L["haze"])
            img = Image.fromarray(np.clip(haze, 0, 255).astype(np.uint8)).convert("RGBA")
    arr = np.asarray(img.convert("RGB").resize((W, H), Image.LANCZOS), float)
    save(vignette(arr, 0.30), "gotham-skyline.jpg")

# ───────────────────────── 2. glow ─────────────────────────
def glow():
    y, x = np.mgrid[0:H, 0:W].astype(float)
    arr = np.ones((H, W, 3)) * BG
    def blob(cx, cy, r, col, a):
        nonlocal arr
        g = np.exp(-(((x - cx * W) ** 2 + (y - cy * H) ** 2) / (2 * (r * H) ** 2)))[..., None]
        arr = arr + (col - arr) * g * a
    blob(0.12, 0.92, 0.55, CYAN, 0.55)
    blob(0.30, 1.05, 0.40, BLUE, 0.30)
    blob(0.88, 0.05, 0.45, SURF, 0.9)
    blob(0.92, 0.12, 0.22, GREEN, 0.16)
    blob(0.50, 0.50, 0.70, SURF, 0.35)
    save(vignette(arr, 0.35), "gotham-glow.jpg", grain=2.0, seed=2)

# ───────────────────────── 3. contours ─────────────────────────
def contours():
    rng = np.random.default_rng(11)
    f = rng.normal(size=(H, W))
    fy = np.fft.fftfreq(H)[:, None]; fx = np.fft.fftfreq(W)[None, :]
    lp = np.exp(-(fx ** 2 + fy ** 2) / (2 * 0.0035 ** 2))                 # big smooth blobs
    f = np.real(np.fft.ifft2(np.fft.fft2(f) * lp))
    f = (f - f.min()) / (f.max() - f.min())
    levels = 28
    g = f * levels
    gy, gx = np.gradient(g)
    gm = np.hypot(gx, gy) + 1e-6
    idx = np.round(g)
    dist = np.abs(g - idx) / gm                                            # px to nearest isoline
    width = 1.4 * W / 2560
    a = np.clip(1 - (dist - width / 2), 0, 1)
    major = (idx % 5 == 0)
    arr = np.ones((H, W, 3)) * BG
    # faint depth tint: higher ground slightly lighter
    arr = arr + (SURF - arr) * (f ** 1.4)[..., None] * 0.55
    minor_c, major_c = mix(BG, BORDER, 1.0), mix(BORDER, CYAN, 0.55)
    lc = np.where(major[..., None], major_c, minor_c)
    la = (a * np.where(major, 0.85, 0.55))[..., None]
    arr = arr + (lc - arr) * la
    save(vignette(arr, 0.40), "gotham-contours.jpg", grain=1.2, seed=3)

if __name__ == "__main__":
    skyline(); glow(); contours()
