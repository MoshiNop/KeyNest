"""Draws the KeyNest logo and writes it in every size the platforms need.

Run from the `keynest` folder (needs Pillow):  python tool/generate_brand_assets.py
"""
import glob
import os
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

INDIGO = (58, 73, 232)
WHITE, LEAF, LEAF_BACK = (255, 255, 255), (222, 225, 255), (150, 163, 255)
PAPER, INK = (244, 244, 248), (17, 17, 20)  # Backgrounds of the app.
N = 2048  # Working size. The logo is laid out on a grid of 100 x 100.


def _mask(draw):
    m = Image.new('L', (N, N), 0)
    draw(ImageDraw.Draw(m), N / 100)
    return m


def _circle(x, y, r):
    return _mask(lambda d, u: d.ellipse([(x - r) * u, (y - r) * u, (x + r) * u, (y + r) * u], fill=255))


def _soften(m, r):
    """Rounds corners by about [r] grid units."""
    m = m.filter(ImageFilter.GaussianBlur(r * N / 100))
    return m.point(lambda v: max(0, min(255, (v - 128) * 24 + 128)))


def _house(width, apex, side, open_above):
    """Outline of a gabled house, cut off where the nest passes below it."""
    pts = [(50, apex), (100 - side, 37), (100 - side, 80), (side, 80), (side, 37), (50, apex)]

    def draw(d, u):
        w = width
        for a, b in zip(pts, pts[1:]):
            d.line([(a[0] * u, a[1] * u), (b[0] * u, b[1] * u)], fill=255, width=round(w * u))
        for x, y in pts:
            d.ellipse([(x - w / 2) * u, (y - w / 2) * u, (x + w / 2) * u, (y + w / 2) * u], fill=255)

    return ImageChops.multiply(_soften(_mask(draw), 1.8), _circle(50, *open_above))


def _strand(outer, inner):
    return _soften(ImageChops.subtract(_circle(50, *outer), _circle(50, *inner)), 1.1)


def _keyhole(radius, top, foot, bottom):
    stem = _mask(lambda d, u: d.polygon([((50 - top) * u, 45 * u), ((50 + top) * u, 45 * u),
                                         ((50 + foot) * u, bottom * u), ((50 - foot) * u, bottom * u)], fill=255))
    return _soften(ImageChops.lighter(_circle(50, 43.5, radius), stem), 1)


# The logo, and two simpler cuts of it: one strand and heavier forms for icons
# of up to 40 pixels, one strand and lighter lines to sit among interface icons.
FULL_CUT = [
    (_house(7.6, 16, 24, (22.4, 46.8)), WHITE),
    (_keyhole(7.2, 2.6, 4.9, 60), WHITE),
    (_strand((37, 43), (22.5, 49.6)), WHITE),
    (_strand((48, 41.5), (37, 46.2)), LEAF_BACK),
]
SMALL_CUT = [
    (_house(9.8, 15, 22, (18.4, 49.2)), WHITE),
    (_keyhole(8.8, 3.4, 5.6, 62), WHITE),
    (_strand((40, 43), (18, 53)), WHITE),
]
LINE_CUT = [
    (_house(7.6, 14, 20, (18.4, 50.6)), WHITE),
    (_keyhole(7.6, 2.8, 4.8, 60.5), WHITE),
    (_strand((41.5, 44), (22, 52.6)), WHITE),
]


def glyph(scale, color=None, cut=FULL_CUT):
    """The mark alone, on a transparent canvas."""
    out = Image.new('RGBA', (N, N), (0, 0, 0, 0))
    for m, c in cut:
        out.paste((color or c) + (255,), (0, 0), m)
    if color:  # Transparent pixels must not bring in another color.
        alpha = out.getchannel('A')
        out = Image.new('RGBA', (N, N), color + (0,))
        out.putalpha(alpha)
    s = int(N * scale)
    canvas = Image.new('RGBA', (N, N), (color or WHITE) + (0,))
    canvas.paste(out.resize((s, s), Image.LANCZOS), ((N - s) // 2,) * 2)
    return canvas


def background():
    return Image.new('RGBA', (N, N), INDIGO + (255,))


def rounded(size, radius):
    a = (100 - size) / 2
    return _mask(lambda d, u: d.rounded_rectangle([a * u, a * u, (100 - a) * u, (100 - a) * u], radius * u, fill=255))


def clip(image, mask):
    image = image.copy()
    image.putalpha(ImageChops.multiply(image.getchannel('A'), mask))
    return image


FULL = Image.alpha_composite(background(), glyph(0.76))
FULL_SMALL = Image.alpha_composite(background(), glyph(0.84, cut=SMALL_CUT))
FACES = [Image.alpha_composite(background(), glyph(k, cut=c)) for k, c in ((0.88, FULL_CUT), (0.94, SMALL_CUT))]


def tile(size, radius, small=False):
    """Rounded app tile that fills [size] percent of the canvas."""
    s = int(N * size / 100)
    canvas = Image.new('RGBA', (N, N), INDIGO + (0,))
    canvas.paste(FACES[small].resize((s, s), Image.LANCZOS), ((N - s) // 2,) * 2)
    return clip(canvas, rounded(size, radius))


BADGE = tile(100, 25)


def save(image, path, size=None, opaque=False):
    if size is None:
        size = Image.open(path).size[0]
    if opaque:
        image = image.convert('RGB')
    image.resize((size, size), Image.LANCZOS).save(path, optimize=True)
    print(f'{size:5} {path}')


def save_tile(path, size, radius):
    """Redraws the tile at [path] with the cut that suits its size."""
    save(tile(size, radius, Image.open(path).size[0] <= 40), path)


def save_ico(path, size, radius, sizes):
    images = [tile(100 if s <= 40 else size, radius, s <= 40).resize((s, s), Image.LANCZOS) for s in sorted(sizes, reverse=True)]
    images[0].save(path, sizes=[i.size for i in images], append_images=images[1:])
    print(f'  ico {path}')


# Rounded corners of the strands are a stroke of their own color around a
# slimmer shape.
SVG = """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="1024" height="1024">
  <title>KeyNest</title>
  <clipPath id="above"><circle cx="50" cy="22.4" r="46.8"/></clipPath>
  <rect width="100" height="100" rx="25" fill="#3a49e8"/>
  <g transform="translate(6 6) scale(.88)" fill="#fff" stroke-linejoin="round">
    <path d="M46.4 14Q50 11.1 53.6 14L76 32.1Q79.8 35.2 79.8 40.2V84H72.2V41.9Q72.2 38.8 69.8 36.8L52.4 22.8Q50 20.9 47.6 22.8L30.2 36.8Q27.8 38.8 27.8 41.9V84H20.2V40.2Q20.2 35.2 24 32.1z" clip-path="url(#above)"/>
    <path d="M54 49.5a7.2 7.2 0 1 0-8 0Q46.8 50.3 46.6 51.6L45.4 58.6Q45.2 60 46.6 60H53.4Q54.8 60 54.6 58.6L53.4 51.6Q53.2 50.3 54 49.5z"/>
    <path d="STRAND1" stroke="#fff" stroke-width="1.8"/>
    <path d="STRAND2" fill="#96a3ff" stroke="#96a3ff" stroke-width="1.8"/>
  </g>
</svg>
"""


def _strand_path(outer, inner, r=0.9):
    (yo, ro), (yi, ri) = (outer[0], outer[1] - r), (inner[0], inner[1] + r)
    y = (ro * ro - ri * ri + yi * yi - yo * yo) / (2 * (yi - yo))
    x = (ro * ro - (y - yo) ** 2) ** 0.5
    at = f'{y:.2f}'
    return f'M{50 - x:.2f} {at}A{ri:.1f} {ri:.1f} 0 0 0 {50 + x:.2f} {at}A{ro:.1f} {ro:.1f} 0 0 1 {50 - x:.2f} {at}z'


SVG = SVG.replace('STRAND1', _strand_path((37, 43), (22.5, 49.6))).replace(
    'STRAND2', _strand_path((48, 41.5), (37, 46.2)))


def banner(path):
    w, h = 2172, 724
    b = Image.new('RGB', (w, h), INDIGO)
    mark = glyph(1).resize((500, 500), Image.LANCZOS)
    b.paste(mark, (286, 112), mark)
    d = ImageDraw.Draw(b)
    f = 'assets/fonts/google_sans_flex/GoogleSansFlex%s.ttf'
    d.text((876, 338), 'KeyNest', font=ImageFont.truetype(f % 'Rounded-SemiBold', 190), fill=WHITE, anchor='lm')
    d.text((886, 482), 'Your keys. Your privacy. Your control.', font=ImageFont.truetype(f % '-Regular', 56), fill=LEAF, anchor='lm')
    b.save(path, optimize=True)


def main():
    a = 'assets/images/'
    save(FULL, a + 'app_icon_full_bleed.png', 1024, True)
    save(glyph(0.64), a + 'app_icon_foreground.png', 1024)
    save(Image.new('RGBA', (N, N), INDIGO + (255,)), a + 'app_icon_background.png')
    save(tile(82, 20), a + 'app_icon_squircle.png', 1024)
    save(tile(96, 23), a + 'app_icon_windows.png', 1024)
    mark = glyph(1.04, (0, 0, 0), LINE_CUT)
    for folder, k in (('', 1), ('2.0x/', 2), ('3.0x/', 3), ('4.0x/', 4)):
        os.makedirs(a + folder, exist_ok=True)
        save(BADGE, f'{a}{folder}logo_icon.png', 96 * k)
        save(mark, f'{a}{folder}logo_mark.png', 24 * k)

    r = 'android/app/src/main/'
    save(FULL, r + 'ic_launcher-playstore.png', opaque=True)
    save(FULL, r + 'ic_launcher-web.png', opaque=True)
    for p in glob.glob(r + 'res/drawable*/ic_launcher_foreground.png'):
        size = Image.open(p).size[0]
        save(glyph(0.64), p)
        save(glyph(0.64, WHITE), p.replace('foreground', 'monochrome'), size)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher.png'):
        save(tile(92, 22), p)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher_round.png'):
        save(clip(FACES[0], _circle(50, 50, 48)), p)
    for dpi, k in (('mdpi', 1), ('hdpi', 1.5), ('xhdpi', 2), ('xxhdpi', 3), ('xxxhdpi', 4)):
        save(BADGE, f'{r}res/drawable-{dpi}/launch_logo.png', int(96 * k))

    for p in glob.glob('ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
        save(FULL_SMALL if Image.open(p).size[0] <= 40 else FULL, p, opaque=True)
    for p in glob.glob('ios/Runner/Assets.xcassets/LaunchImage.imageset/*.png'):
        save(BADGE, p)
    page = Image.new('RGBA', (N, N), WHITE + (0,))
    sheet = _mask(lambda d, u: d.rounded_rectangle([15 * u, 2 * u, 85 * u, 98 * u], 9 * u, fill=255))
    page.paste(WHITE + (255,), (0, 0), sheet)
    small = BADGE.resize((N // 2, N // 2), Image.LANCZOS)
    page.paste(small, (N // 4, N // 4), small)
    save(page, 'ios/Runner/kdbx_doc_type.png')
    for p in glob.glob('macos/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
        save_tile(p, 82, 20)
    save_ico('windows/runner/resources/app_icon.ico', 96, 24, (16, 20, 24, 32, 40, 48, 64, 128, 256))

    for p in glob.glob('web/icons/*.png') + ['web/favicon.png']:
        if 'maskable' in p:
            save(FULL, p, opaque=True)
        else:
            save_tile(p, 100, 24)
    save_ico('web/favicon.ico', 100, 24, (16, 32, 48))
    save(tile(82, 20), '../docs/assets/logo/keynest-logo.png')
    banner('../docs/assets/banner.png')
    for p in ('ios/Runner/KeyNestLogo.svg', '../docs/assets/logo/keynest-logo.svg'):
        with open(p, 'w', encoding='utf8', newline='\n') as f:
            f.write(SVG)


if __name__ == '__main__':
    if len(sys.argv) > 1:  # Contact sheet only.
        s = Image.new('RGB', (1500, 640), PAPER)
        ImageDraw.Draw(s).rectangle([750, 0, 1500, 640], fill=INK)
        for i, im in enumerate((FULL, tile(82, 20), BADGE, glyph(1.04, WHITE, LINE_CUT), tile(96, 23), BADGE)):
            t = im.resize((240, 240), Image.LANCZOS)
            s.paste(t, (i * 250 + 5, 10), t)
        for x in (10, 760):
            for z in (16, 20, 24, 32, 40, 48, 64, 128):
                t = tile(100, 25, z <= 40).resize((z, z), Image.LANCZOS)
                s.paste(t, (x, 300), t)
                t = glyph(1.04, WHITE if x > 750 else INK, LINE_CUT).resize((z, z), Image.LANCZOS)
                s.paste(t, (x, 460), t)
                x += z + 14
        s.save(sys.argv[1])
    else:
        main()
