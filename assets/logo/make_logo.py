# Builds the Tawa logo files from Codex concept-a (forward-leaning T).
# Usage (from the repo root): python3 assets/logo/make_logo.py assets/logo/source-concept.png assets/logo pitch/fonts/Geist-Bold.otf
import sys
from PIL import Image, ImageFilter, ImageDraw, ImageFont
src, out, font = sys.argv[1], sys.argv[2], sys.argv[3]
INK = (17, 17, 17)

a = Image.open(src).convert("RGBA").getchannel("A")
a = a.crop(a.point(lambda v: 255 if v > 127 else 0).getbbox())
# smooth jagged edges: upscale, blur, re-threshold, downscale
big = a.resize((a.width * 4, a.height * 4), Image.LANCZOS).filter(ImageFilter.GaussianBlur(6))
big = big.point(lambda v: 255 if v > 127 else 0)

def mark(size, colour, margin=0.12):
    side = int(size * (1 - 2 * margin))
    s = side / max(big.size)
    m = big.resize((round(big.width * s), round(big.height * s)), Image.LANCZOS)
    img = Image.new("RGBA", (size, size), colour + (0,))
    solid = Image.new("RGBA", m.size, colour + (255,))
    img.paste(solid, ((size - m.width) // 2, (size - m.height) // 2), m)
    return img

mark(1024, INK).save(f"{out}/tawa-mark.png")
mark(1024, (255, 255, 255)).save(f"{out}/tawa-mark-white.png")

# app icon: white mark on ink rounded square
icon = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
ImageDraw.Draw(icon).rounded_rectangle((0, 0, 1023, 1023), radius=225, fill=INK + (255,))
icon.alpha_composite(mark(1024, (255, 255, 255), margin=0.22))
icon.save(f"{out}/tawa-app-icon.png")

# wordmark: the mark stands in for the "T", followed by "awa" in Geist Bold
f = ImageFont.truetype(font, 400)
tb = f.getbbox("T")
cap = tb[3] - tb[1]
s = cap / big.height
m = big.resize((round(big.width * s), cap), Image.LANCZOS)
ab = f.getbbox("awa")
gap = -int(m.width * 0.30)
W = m.width + gap + (ab[2] - ab[0]) + 80
H = cap + 200
wm = Image.new("RGBA", (W, H), INK + (0,))
top = 100
wm.paste(Image.new("RGBA", m.size, INK + (255,)), (20, top), m)
d = ImageDraw.Draw(wm)
# baseline of "awa" = bottom of the mark; f.getbbox is relative to the text origin
d.text((20 + m.width + gap - ab[0], top - tb[1]), "awa", font=f, fill=INK + (255,))
wm = wm.crop(wm.getchannel("A").getbbox())
pad = 24
canvas = Image.new("RGBA", (wm.width + 2 * pad, wm.height + 2 * pad), INK + (0,))
canvas.alpha_composite(wm, (pad, pad))
canvas.save(f"{out}/tawa-wordmark.png")
print("ok", canvas.size)
