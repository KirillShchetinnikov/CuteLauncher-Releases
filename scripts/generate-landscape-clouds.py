"""Rebuild the seamless, half-height cloud strips used by the photo landscape."""
from pathlib import Path

import numpy as np
from PIL import Image


width, height = 768, 216
output = Path(__file__).resolve().parents[1] / "assets/landscape_clouds"
output.mkdir(exist_ok=True)
x, y = np.meshgrid(np.arange(width) / width, np.arange(height) / (height * 2))


def texture(seed):
    rng = np.random.default_rng(seed)
    result = np.zeros_like(x)
    for cols, rows, weight in [(8, 13, .44), (17, 31, .31), (35, 65, .19),
                               (81, 137, .10), (174, 272, .055), (370, 560, .025)]:
        grid = rng.integers(0, 256, (rows, cols), dtype=np.uint8)
        tiled = Image.fromarray(np.tile(grid, (1, 3)))
        sample = tiled.resize((width * 3, height * 2), Image.Resampling.BICUBIC)
        result += (np.asarray(sample)[:height, width:2 * width] / 255 - .5) * weight
    return result


rough = texture(42) + texture(1234) * .21
banks = [(.02, .088, .22, .059), (.83, .075, .175, .057), (.215, .118, .145, .045),
         (.56, .195, .16, .038), (.97, .172, .12, .045), (.44, .028, .20, .051),
         (.24, .234, .135, .04)]


def write(name, count, spread, weight, shade, shadow, light, slant=0):
    density = np.zeros_like(x)
    for i, (cx, cy, sx, sy) in enumerate(banks[:count]):
        for repeat in (-1, 0, 1):
            dx = x - cx + repeat
            dy = y - cy + dx * (slant + .032 * np.sin(i * 2)) - .013 * np.sin(6 * np.pi * x + i)
            density += np.exp(-(dx / (sx * spread)) ** 2 - (dy / (sy * spread)) ** 2)
    alpha = np.clip((density + rough * 1.35 - .25) * weight, 0, .98) * np.clip(density * 4, 0, 1)
    above = density[np.maximum(np.arange(height) - 5, 0)]
    mix = np.clip(.46 + rough * 1.18 - (above - density) * .7 + (.14 - y) * .9, 0, 1)
    rgb = np.array(shadow) + (np.array(light) - shadow) * mix[:, :, None]
    veil = (1 - alpha) * shade
    rgb = (rgb * alpha[:, :, None] + np.array([88, 109, 137]) * veil[:, :, None]) / (alpha + veil)[:, :, None]
    rgba = np.dstack((rgb, 255 * (alpha + veil))).round().astype(np.uint8)
    Image.fromarray(rgba).save(output / f"{name}.webp", quality=90, method=6)


pearl = (155, 170, 187), (251, 251, 245)
write("few", 2, .81, .82, .055, *pearl)
write("scattered", 4, .93, .91, .10, *pearl)
write("broken", 6, 1.14, 1.02, .16, (143, 158, 178), (248, 249, 245))
write("overcast", 7, 1.64, 1.12, .34, (129, 146, 165), (239, 242, 243))
write("drizzle", 7, 1.43, .94, .33, (147, 159, 171), (234, 238, 237))
write("rain", 7, 1.52, 1.06, .38, (110, 127, 148), (218, 226, 233))
write("downpour", 7, 1.72, 1.10, .46, (79, 96, 118), (192, 206, 218), .08)
write("storm", 7, 1.82, 1.19, .55, (55, 70, 94), (167, 183, 203), .10)
write("light_snow", 6, 1.20, .94, .19, (162, 175, 189), (245, 248, 249))
write("snow", 7, 1.52, 1.05, .27, (149, 164, 179), (242, 246, 249))
write("sleet", 7, 1.53, 1.08, .32, (125, 142, 161), (228, 236, 241))
write("blizzard", 7, 1.82, 1.12, .36, (141, 159, 179), (239, 245, 249), .19)
