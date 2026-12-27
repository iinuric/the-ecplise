#!/usr/bin/env python3
"""Render the original THE ECLIPSE wallpapers (needs numpy and pillow; not needed to install)."""
import pathlib
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

W, H = 1920, 1080
OUT = pathlib.Path(__file__).resolve().parent.parent / "wallpapers"
PAL = dict(l.strip().split("=") for l in (OUT.parent / "colors/palette.conf").read_text().splitlines()
           if "=" in l and not l.startswith("#"))
col = lambda k: np.array([int(PAL[k][i:i + 2], 16) for i in (0, 2, 4)], float)
yy, xx = np.mgrid[0:H, 0:W].astype(float)


def noise(rng, cell):
    small = rng.random((H // cell + 2, W // cell + 2))
    img = Image.fromarray((small * 255).astype(np.uint8)).resize((W, H), Image.BICUBIC)
    return np.asarray(img, float) / 255


def mix(base, colour, alpha):
    a = np.clip(alpha, 0, 1)[..., None]
    return base * (1 - a) + colour * a


def sky(rng, horizon=0.0):
    img = np.zeros((H, W, 3)) + col("black")
    clouds = noise(rng, 320) * .6 + noise(rng, 110) * .3 + noise(rng, 40) * .1
    img = mix(img, col("crimson_dark"), np.clip(clouds - .45, 0, 1) * .9)
    if horizon:
        img = mix(img, col("blood"), np.exp(-((yy - H * .86) / (H * .2)) ** 2) * horizon * (.5 + clouds))
    return img


def eclipse(img, rng, cx, cy, r):
    d = np.hypot(xx - cx, yy - cy)
    ang = np.arctan2(yy - cy, xx - cx)
    rays = np.zeros_like(ang)
    for k, amp in ((7, .35), (13, .25), (29, .2), (61, .12)):
        rays += amp * np.sin(ang * k + rng.random() * 7)
    out = np.clip(d - r, 0, None)
    img = mix(img, col("blood"), np.exp(-out / (r * (.55 + .3 * rays))) * .85)
    img = mix(img, col("crimson"), np.exp(-out / (r * .09)))
    img = mix(img, col("ash"), np.exp(-((d - r - 2) / 2.2) ** 2) * (.35 + .45 * np.clip(np.cos(ang + .9), 0, 1)))
    return mix(img, col("black"), np.clip(r - d, 0, 1))


def silhouette(img, draw_fn):
    mask = Image.new("L", (W * 2, H * 2), 0)
    draw_fn(ImageDraw.Draw(mask))
    a = np.asarray(mask.resize((W, H), Image.LANCZOS), float) / 255
    return mix(img, col("black"), a)


def forest(rng):
    def draw(d):
        x = -40
        while x < W * 2:
            w = int(rng.integers(40, 130))
            edge = abs(x - W) / W
            h = int(rng.integers(90, 260) + 420 * edge ** 2)
            top = H * 2 - h
            d.rectangle([x, top, x + w, H * 2], fill=255)
            d.polygon([(x, top), (x + w / 2, top - w * rng.uniform(1.4, 2.8)), (x + w, top)], fill=255)
            x += w - int(rng.integers(0, 24))
    return draw


def ridge(rng):
    def draw(d):
        pts = [(0, H * 2)]
        for x in range(0, W * 2 + 40, 40):
            pts.append((x, H * 2 - 190 - 90 * np.sin(x / 610) - rng.integers(0, 34)))
        pts.append((W * 2, H * 2))
        d.polygon(pts, fill=255)
    return draw


def save(img, rng, name):
    vignette = 1 - .5 * np.clip(np.hypot((xx - W / 2) / W, (yy - H / 2) / H) * 1.5 - .2, 0, 1)
    img = img * vignette[..., None] + rng.normal(0, 1.1, (H, W, 1))
    Image.fromarray(np.clip(img, 0, 255).astype(np.uint8)).save(OUT / name, quality=92, subsampling=0)


OUT.mkdir(exist_ok=True)
rng = np.random.default_rng(1)
save(eclipse(sky(rng), rng, W * .5, H * .43, 190), rng, "black-sun.jpg")
rng = np.random.default_rng(2)
save(silhouette(eclipse(sky(rng, .75), rng, W * .5, H * .36, 150), forest(rng)), rng, "black-forest.jpg")
rng = np.random.default_rng(3)
save(silhouette(eclipse(sky(rng, .45), rng, W * .73, H * .34, 105), ridge(rng)), rng, "long-night.jpg")
