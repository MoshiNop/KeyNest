"""Draws the KeyNest logo and writes it in every size the platforms need.

Run from the `keynest` folder (needs Pillow):  python tool/generate_brand_assets.py
"""
import glob
import math
import os
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

INDIGO, TONE = (58, 73, 232), (72, 88, 243)
WHITE, LEAF, LEAF_BACK = (255, 255, 255), (222, 225, 255), (150, 163, 255)
N = 2048  # Working size. The logo is laid out on a grid of 100 x 100.


def _mask(draw):
    m = Image.new('L', (N, N), 0)
    draw(ImageDraw.Draw(m), N / 100)
    return m


def _circle(x, y, r):
    return _mask(lambda d, u: d.ellipse([(x - r) * u, (y - r) * u, (x + r) * u, (y + r) * u], fill=255))


def _soften(m, r=0.9):
    """Rounds corners by [r] grid units."""
    m = m.filter(ImageFilter.GaussianBlur(r * N / 100))
    return m.point(lambda v: max(0, min(255, (v - 128) * 24 + 128)))


def _house():
    pts = [(50, 15), (78, 35.5), (78, 74), (22, 74), (22, 35.5), (50, 15)]

    def draw(d, u):
        w = 8.6
        for a, b in zip(pts, pts[1:]):
            d.line([(a[0] * u, a[1] * u), (b[0] * u, b[1] * u)], fill=255, width=int(w * u))
        for x, y in pts:
            d.ellipse([(x - w / 2) * u, (y - w / 2) * u, (x + w / 2) * u, (y + w / 2) * u], fill=255)

    return _mask(draw)


def _strand(outer, inner):
    return _soften(ImageChops.subtract(_circle(50, *outer), _circle(50, *inner)))


def _keyhole():
    stem = _mask(lambda d, u: d.polygon([(47.2 * u, 45 * u), (52.8 * u, 45 * u), (55.2 * u, 60 * u), (44.8 * u, 60 * u)], fill=255))
    return _soften(ImageChops.lighter(_circle(50, 42.5, 7.6), stem), 0.7)


def _parts():
    nest, under = _strand((36, 44), (20, 51)), _strand((47.5, 42), (37, 46.5))
    house = ImageChops.multiply(_house(), _circle(50, 20, 48.4))
    return [(house, WHITE), (_keyhole(), WHITE), (nest, LEAF), (under, LEAF_BACK)]


PARTS = _parts()


def glyph(scale, color=None):
    """The mark alone, on a transparent canvas."""
    out = Image.new('RGBA', (N, N), (0, 0, 0, 0))
    for m, c in PARTS:
        out.paste((color or c) + (255,), (0, 0), m)
    if color:  # Transparent pixels must not bring in another color.
        alpha = out.getchannel('A')
        out = Image.new('RGBA', (N, N), color + (0,))
        out.putalpha(alpha)
    s = int(N * scale)
    canvas = Image.new('RGBA', (N, N), (color or (0, 0, 0)) + (0,))
    canvas.paste(out.resize((s, s), Image.LANCZOS), ((N - s) // 2,) * 2)
    return canvas


def cookie(r, lobes=9, depth=0.05, turn=0.0):
    pts = []
    for i in range(720):
        a = i / 720 * 2 * math.pi
        q = r * (1 - depth + depth * math.cos(lobes * a))
        pts.append((50 + q * math.sin(a + turn), 50 - q * math.cos(a + turn)))
    return _mask(lambda d, u: d.polygon([(x * u, y * u) for x, y in pts], fill=255))


def background():
    b = Image.new('RGBA', (N, N), INDIGO + (255,))
    b.paste(TONE + (255,), (0, 0), cookie(44))
    return b


def rounded(size, radius):
    a = (100 - size) / 2
    return _mask(lambda d, u: d.rounded_rectangle([a * u, a * u, (100 - a) * u, (100 - a) * u], radius * u, fill=255))


def cut(image, mask):
    image = image.copy()
    image.putalpha(ImageChops.multiply(image.getchannel('A'), mask))
    return image


FULL = Image.alpha_composite(background(), glyph(0.74))
BIG = Image.alpha_composite(background(), glyph(0.88))


def tile(size, radius):
    """Rounded app tile that fills [size] percent of the canvas."""
    s = int(N * size / 100)
    canvas = Image.new('RGBA', (N, N), INDIGO + (0,))
    canvas.paste(BIG.resize((s, s), Image.LANCZOS), ((N - s) // 2,) * 2)
    return cut(canvas, rounded(size, radius))


BADGE = Image.new('RGBA', (N, N), INDIGO + (0,))
BADGE.paste(INDIGO + (255,), (0, 0), cookie(49.5))
BADGE = Image.alpha_composite(BADGE, glyph(0.8))


def save(image, path, size=None, opaque=False):
    if size is None:
        size = Image.open(path).size[0]
    if opaque:
        image = image.convert('RGB')
    image.resize((size, size), Image.LANCZOS).save(path, optimize=True)
    print(f'{size:5} {path}')


SVG = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="1024" height="1024">
  <title>KeyNest</title>
  <defs>
    <clipPath id="above"><circle cx="50" cy="20" r="48.4"/></clipPath>
    <mask id="nest"><circle cx="50" cy="36" r="44" fill="#fff"/><circle cx="50" cy="20" r="51"/></mask>
    <mask id="under"><circle cx="50" cy="47.5" r="42" fill="#fff"/><circle cx="50" cy="37" r="46.5"/></mask>
  </defs>
  <rect width="100" height="100" rx="24" fill="#3a49e8"/>
  <g transform="translate(6 6) scale(.88)">
    <path d="M50 15 78 35.5V74H22V35.5z" fill="none" stroke="#fff" stroke-width="8.6" stroke-linejoin="round" clip-path="url(#above)"/>
    <path d="M52.8 49.6a7.6 7.6 0 1 0-5.6 0L44.8 60h10.4z" fill="#fff"/>
    <path d="M0 0H100V100H0z" fill="#dee1ff" mask="url(#nest)"/>
    <path d="M0 0H100V100H0z" fill="#96a3ff" mask="url(#under)"/>
  </g>
</svg>
"""


def banner(path):
    w, h = 2172, 724
    b = Image.new('RGB', (w, h), INDIGO)
    art = cookie(49.5).resize((1500, 1500), Image.LANCZOS)
    b.paste(TONE, (-420, -390), art)
    b.paste((66, 81, 238), (1420, 90), art)
    mark = glyph(1).resize((520, 520), Image.LANCZOS)
    b.paste(mark, (190, 100), mark)
    d = ImageDraw.Draw(b)
    f = 'assets/fonts/google_sans_flex/GoogleSansFlex-%s.ttf'
    bold = 'Bold' if os.path.exists(f % 'Bold') else 'SemiBold'
    d.text((790, 200), 'KeyNest', font=ImageFont.truetype(f % bold, 200), fill=WHITE)
    d.text((800, 440), 'Your keys. Your privacy. Your control.', font=ImageFont.truetype(f % 'Medium', 58), fill=LEAF)
    b.save(path, optimize=True)


def main():
    a = 'assets/images/'
    save(FULL, a + 'app_icon_full_bleed.png', 1024, True)
    save(glyph(0.57), a + 'app_icon_foreground.png', 1024)
    save(Image.new('RGBA', (N, N), INDIGO + (255,)), a + 'app_icon_background.png')
    save(tile(82, 19), a + 'app_icon_squircle.png', 1024)
    save(tile(96, 21), a + 'app_icon_windows.png', 1024)
    mark = glyph(1, (0, 0, 0))
    for folder, k in (('', 1), ('2.0x/', 2), ('3.0x/', 3), ('4.0x/', 4)):
        os.makedirs(a + folder, exist_ok=True)
        save(BADGE, f'{a}{folder}logo_icon.png', 96 * k)
        save(mark, f'{a}{folder}logo_mark.png', 24 * k)

    r = 'android/app/src/main/'
    save(FULL, r + 'ic_launcher-playstore.png', opaque=True)
    save(FULL, r + 'ic_launcher-web.png', opaque=True)
    for p in glob.glob(r + 'res/drawable*/ic_launcher_foreground.png'):
        size = Image.open(p).size[0]
        save(glyph(0.57), p)
        save(glyph(0.57, WHITE), p.replace('foreground', 'monochrome'), size)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher.png'):
        save(tile(92, 20), p)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher_round.png'):
        save(cut(BIG, _circle(50, 50, 48)), p)

    for p in glob.glob('ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
        save(FULL, p, opaque=True)
    for p in glob.glob('ios/Runner/Assets.xcassets/LaunchImage.imageset/*.png'):
        save(BADGE, p)
    page = Image.new('RGBA', (N, N), WHITE + (0,))
    sheet = _mask(lambda d, u: d.rounded_rectangle([15 * u, 2 * u, 85 * u, 98 * u], 9 * u, fill=255))
    page.paste(WHITE + (255,), (0, 0), sheet)
    small = BADGE.resize((N // 2, N // 2), Image.LANCZOS)
    page.paste(small, (N // 4, N // 4), small)
    save(page, 'ios/Runner/kdbx_doc_type.png')
    for p in glob.glob('macos/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
        save(tile(82, 19), p)
    tile(96, 21).resize((256, 256), Image.LANCZOS).save(
        'windows/runner/resources/app_icon.ico',
        sizes=[(s, s) for s in (16, 20, 24, 32, 40, 48, 64, 128, 256)])

    for p in glob.glob('web/icons/*.png') + ['web/favicon.png']:
        save(FULL if 'maskable' in p else tile(98, 22), p, opaque='maskable' in p)
    tile(98, 22).resize((64, 64), Image.LANCZOS).save('web/favicon.ico', sizes=[(16, 16), (32, 32), (48, 48)])
    save(tile(82, 19), '../docs/assets/logo/keynest-logo.png')
    banner('../docs/assets/banner.png')
    for p in ('ios/Runner/KeyNestLogo.svg', '../docs/assets/logo/keynest-logo.svg'):
        with open(p, 'w', encoding='utf8', newline='\n') as f:
            f.write(SVG)


if __name__ == '__main__':
    if len(sys.argv) > 1:  # Contact sheet only.
        s = Image.new('RGB', (1500, 640), (244, 241, 251))
        ImageDraw.Draw(s).rectangle([750, 0, 1500, 640], fill=(21, 21, 27))
        for i, im in enumerate((FULL, tile(82, 19), BADGE, glyph(0.57, INDIGO), tile(96, 21), BADGE)):
            t = im.resize((240, 240), Image.LANCZOS)
            s.paste(t, (i * 250 + 5, 10), t)
        x = 10
        for im in (tile(96, 21), BADGE):
            for z in (16, 24, 32, 48, 64, 128):
                t = im.resize((z, z), Image.LANCZOS)
                s.paste(t, (x, 300), t)
                x += z + 14
            x = 760
        s.save(sys.argv[1])
    else:
        main()
