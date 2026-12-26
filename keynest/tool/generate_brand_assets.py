"""Draws the KeyNest logo and writes it in every size the platforms need.

Run from the `keynest` folder (needs Pillow):  python tool/generate_brand_assets.py
"""
import glob
import os
import re
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

LAVENDER, KEY = (218, 215, 249), (52, 51, 106)
PEACH, PEACH_SHADE = (255, 191, 151), (243, 167, 143)
WHITE = (255, 255, 255)
PAPER, INK = (244, 244, 248), (17, 17, 20)  # Backgrounds of the app.
N = 2048  # Working size. The logo is laid out on a grid of 100 x 100.


def _mask(draw):
    m = Image.new('L', (2 * N, 2 * N), 0)  # Twice the size, for smooth edges.
    draw(ImageDraw.Draw(m), N / 50)
    return m.resize((N, N), Image.BOX)


def _circle(x, y, r):
    return _mask(lambda d, u: d.ellipse([(x - r) * u, (y - r) * u, (x + r) * u, (y + r) * u], fill=255))


def _outline(path):
    """The points along an SVG path made of absolute M, L, C and Z only."""
    points = []
    for op, args in re.findall(r'([MLC])([^A-Z]*)', path):
        v = [float(x) for x in re.findall(r'-?[\d.]+', args)]
        pairs = list(zip(v[::2], v[1::2]))
        if op != 'C':
            points += pairs
            continue
        for a, b, c in zip(pairs[::3], pairs[1::3], pairs[2::3]):
            start = points[-1]
            for i in range(1, 49):
                t = i / 48
                k = ((1 - t) ** 3, 3 * t * (1 - t) ** 2, 3 * t * t * (1 - t), t ** 3)
                points.append(tuple(sum(w * p[axis] for w, p in zip(k, (start, a, b, c))) for axis in (0, 1)))
    return points


def _shape(*paths):
    return _mask(lambda d, u: [d.polygon([(x * u, y * u) for x, y in _outline(p)], fill=255) for p in paths])


# The logo: a key with a woven nest for a head. The head is the same on the left
# and on the right. The small cut has one opening, one band and heavier forms for
# icons of up to 48 pixels.
FULL_CUT = {
    'key': [
        'M50.0 11.0C56.6 11 61 13.8 64.6 17.6C71.8 20.2 76 26.2 76 32.9C76 37 74.6 40.4 72 44'
        'C70.7 51 64 56 56 57.2C55.3 57.3 55 57.6 55 58.2L55 84C55 86.8 52.8 89 50 89'
        'C47.2 89 45 86.8 45 84L45 58.2C45 57.6 44.7 57.3 44 57.2C36 56 29.3 51 28 44'
        'C25.4 40.4 24 37 24 32.9C24 26.2 28.2 20.2 35.4 17.6C39 13.8 43.4 11 50 11Z',
        'M54 67.2L61.6 67.2C63.2 67.2 64 68 64 69.6L64 71.4C64 73 63.2 73.8 61.6 73.8L54 73.8Z'
        'M54 77.8L59.6 77.8C61.2 77.8 61.9 78.6 61.9 80.1L61.9 81.5C61.9 83 61.2 83.7 59.6 83.7'
        'L54 83.7Z',
    ],
    'openings': [
        'M50.0 15.4C54.2 15.4 57.8 16.9 60.6 19.7C57.2 18.9 53.4 18.7 50 19.4'
        'C46.6 18.7 42.8 18.9 39.4 19.7C42.2 16.9 45.8 15.4 50 15.4Z',
        'M55.4 23.2C62.6 20.8 70.4 23.4 70.4 31C70.4 31.9 70.2 32.7 69.9 33.5'
        'C66.8 28.3 61.8 24.8 55.4 23.2Z',
        'M44.6 23.2C37.4 20.8 29.6 23.4 29.6 31C29.6 31.9 29.8 32.7 30.1 33.5'
        'C33.2 28.3 38.2 24.8 44.6 23.2Z',
        'M50.0 24.6C57.4 24.6 62.4 30.2 62 37.3C58.6 39.6 54.4 41.5 50 42.7'
        'C45.6 41.5 41.4 39.6 38 37.3C37.6 30.2 42.6 24.6 50 24.6Z',
    ],
    'bands': [
        'M72.9 26.6C68.4 33.4 60.6 39.2 50 43.2C45.6 44.9 41.4 46.2 38.2 46.4'
        'C35.4 45 33.2 42.4 31.9 39.4C30.6 42.6 31.4 46 33.4 48.4C35.4 50.8 37.8 51.9 40.4 51.9'
        'C48 51.4 60 46.4 70.4 36.6C73.6 33.4 74 29.6 72.9 26.6Z',
        'M27.1 26.6C31.6 33.4 39.4 39.2 50 43.2C54.4 44.9 58.6 46.2 61.8 46.4'
        'C64.6 45 66.8 42.4 68.1 39.4C69.4 42.6 68.6 46 66.6 48.4C64.6 50.8 62.2 51.9 59.6 51.9'
        'C52 51.4 40 46.4 29.6 36.6C26.4 33.4 26 29.6 27.1 26.6Z',
    ],
    'shade': [
        'M50.0 52.4C52.4 51.8 54.6 51 56.6 50.2C58.2 51.4 59.6 52 61.4 52.2'
        'C58.6 53.8 54.6 54.6 50 54.6C45.4 54.6 41.4 53.8 38.6 52.2C40.4 52 41.8 51.4 43.4 50.2'
        'C45.4 51 47.6 51.8 50 52.4Z',
    ],
}
SMALL_CUT = {
    'key': [
        'M50 6C70 6 84 19 84 36C84 50 74 60 60 64L60 69L70 69C73 69 75 71 75 74L75 77'
        'C75 80 73 82 70 82L60 82L60 85C60 91 56 95 50 95C44 95 40 91 40 85L40 64C26 60 16 50 16 36'
        'C16 19 30 6 50 6Z',
    ],
    'openings': [
        'M50.0 17.0C62 17 71 24 71 33C65.6 36.8 58.4 39.6 50 41.6C41.6 39.6 34.4 36.8 29 33'
        'C29 24 38 17 50 17Z',
    ],
    'bands': [
        'M50.0 47.6C60 45 69.4 41 75.6 35.4C75.2 48.4 64 56.6 50 56.6C36 56.6 24.8 48.4 24.4 35.4'
        'C30.6 41 40 45 50 47.6Z',
    ],
    'shade': [],
}


def _layers(cut):
    """Masks of the key, of the bands, and of the parts of them in the shade."""
    bands = [_shape(band) for band in cut['bands']]
    light = _shape(*cut['bands'])
    # A thin line of the key goes around the bands.
    line = light.filter(ImageFilter.MaxFilter(19))
    key = ImageChops.lighter(ImageChops.subtract(_shape(*cut['key']), _shape(*cut['openings'])), line)
    shade = ImageChops.subtract(_shape(*cut['shade']), line)
    if len(bands) == 2:
        shade = ImageChops.lighter(shade, ImageChops.multiply(*bands))
    return key, light, shade


LAYERS = {id(cut): _layers(cut) for cut in (FULL_CUT, SMALL_CUT)}


def glyph(scale, color=None, cut=FULL_CUT):
    """The mark alone, on a transparent canvas. In one [color] the bands are open."""
    key, *bands = LAYERS[id(cut)]
    if color:
        out = Image.new('RGBA', (N, N), color + (0,))
        for m in bands:
            key = ImageChops.subtract(key, m)
        out.putalpha(key)
    else:
        out = Image.new('RGBA', (N, N), KEY + (0,))
        out.putalpha(key)
        for m, c in zip(bands, (PEACH, PEACH_SHADE)):
            out.paste(c + (255,), (0, 0), m)
    s = int(N * scale)
    canvas = Image.new('RGBA', (N, N), (color or KEY) + (0,))
    canvas.paste(out.resize((s, s), Image.LANCZOS), ((N - s) // 2,) * 2)
    return canvas


def background():
    return Image.new('RGBA', (N, N), LAVENDER + (255,))


def rounded(size, radius):
    a = (100 - size) / 2
    return _mask(lambda d, u: d.rounded_rectangle([a * u, a * u, (100 - a) * u, (100 - a) * u], radius * u, fill=255))


def clip(image, mask):
    image = image.copy()
    image.putalpha(ImageChops.multiply(image.getchannel('A'), mask))
    return image


FULL = Image.alpha_composite(background(), glyph(0.9))
FULL_SMALL = Image.alpha_composite(background(), glyph(0.86, cut=SMALL_CUT))
FACES = [Image.alpha_composite(background(), glyph(k, cut=c)) for k, c in ((1.02, FULL_CUT), (0.94, SMALL_CUT))]


def tile(size, radius, small=False):
    """Rounded app tile that fills [size] percent of the canvas."""
    s = int(N * size / 100)
    canvas = Image.new('RGBA', (N, N), LAVENDER + (0,))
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
    save(tile(size, radius, Image.open(path).size[0] <= 48), path)


def save_ico(path, size, radius, sizes):
    images = [tile(100 if s <= 48 else size, radius, s <= 48).resize((s, s), Image.LANCZOS) for s in sorted(sizes, reverse=True)]
    images[0].save(path, sizes=[i.size for i in images], append_images=images[1:])
    print(f'  ico {path}')


def _hex(color):
    return '#%02x%02x%02x' % color


def svg():
    c = FULL_CUT
    left, right = c['bands']
    shapes = [
        (' '.join([c['key'][0], *c['openings']]), f'fill="{_hex(KEY)}" fill-rule="evenodd"'),
        (c['key'][1], f'fill="{_hex(KEY)}"'),
        (' '.join(c['shade']), f'fill="{_hex(PEACH_SHADE)}"'),
        (f'{left} {right}', f'fill="{_hex(PEACH)}" stroke="{_hex(KEY)}" stroke-width=".9" paint-order="stroke"'),
        (left, f'fill="{_hex(PEACH_SHADE)}" clip-path="url(#band)"'),
    ]
    body = f'    <clipPath id="band"><path d="{right}"/></clipPath>\n'
    body += ''.join(f'    <path d="{d}" {look}/>\n' for d, look in shapes)
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="1024" height="1024">\n'
            '  <title>KeyNest</title>\n'
            f'  <rect width="100" height="100" rx="25" fill="{_hex(LAVENDER)}"/>\n'
            f'  <g transform="translate(-1 -1) scale(1.02)">\n{body}  </g>\n</svg>\n')


def cover(path, w, h, mark, x, text, title, line):
    """The mark, the name and the motto, in front of a large, faint nest."""
    b = Image.new('RGB', (w, h), LAVENDER)
    big = int(h * 2.3)
    faint = glyph(1, (210, 207, 247)).resize((big, big), Image.LANCZOS)
    b.paste(faint, (int(w * 0.81 - big * 0.24), -int(big * 0.13)), faint)
    m = glyph(1).resize((mark, mark), Image.LANCZOS)
    b.paste(m, (x, (h - mark) // 2), m)
    d = ImageDraw.Draw(b)
    f = 'assets/fonts/google_sans_flex/GoogleSansFlex%s.ttf'
    d.text((text, h * 0.45), 'KeyNest', font=ImageFont.truetype(f % 'Rounded-SemiBold', title), fill=KEY, anchor='lm')
    d.text((text + title * 0.05, h * 0.45 + title * 0.78), 'Your keys. Your privacy. Your control.',
           font=ImageFont.truetype(f % '-Regular', line), fill=(84, 90, 146), anchor='lm')
    b.save(path, optimize=True)


def main():
    a = 'assets/images/'
    save(FULL, a + 'app_icon_full_bleed.png', 1024, True)
    save(glyph(0.7), a + 'app_icon_foreground.png', 1024)
    save(Image.new('RGBA', (N, N), LAVENDER + (255,)), a + 'app_icon_background.png')
    save(tile(82, 20), a + 'app_icon_squircle.png', 1024)
    save(tile(96, 23), a + 'app_icon_windows.png', 1024)
    mark = glyph(1.06, (0, 0, 0), SMALL_CUT)
    for folder, k in (('', 1), ('2.0x/', 2), ('3.0x/', 3), ('4.0x/', 4)):
        os.makedirs(a + folder, exist_ok=True)
        save(BADGE, f'{a}{folder}logo_icon.png', 96 * k)
        save(mark, f'{a}{folder}logo_mark.png', 24 * k)

    r = 'android/app/src/main/'
    save(FULL, r + 'ic_launcher-playstore.png', opaque=True)
    save(FULL, r + 'ic_launcher-web.png', opaque=True)
    for p in glob.glob(r + 'res/drawable*/ic_launcher_foreground.png'):
        size = Image.open(p).size[0]
        save(glyph(0.7), p)
        save(glyph(0.7, WHITE), p.replace('foreground', 'monochrome'), size)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher.png'):
        save_tile(p, 92, 22)
    for p in glob.glob(r + 'res/mipmap-*/ic_launcher_round.png'):
        save(clip(FACES[0], _circle(50, 50, 48)), p)
    for dpi, k in (('mdpi', 1), ('hdpi', 1.5), ('xhdpi', 2), ('xxhdpi', 3), ('xxxhdpi', 4)):
        save(BADGE, f'{r}res/drawable-{dpi}/launch_logo.png', int(96 * k))

    for p in glob.glob('ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png'):
        save(FULL_SMALL if Image.open(p).size[0] <= 48 else FULL, p, opaque=True)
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
    cover('../docs/assets/banner.png', 2172, 724, 640, 190, 800, 210, 60)
    cover('../docs/assets/social-preview.png', 1280, 640, 480, 40, 480, 140, 38)
    for p in ('ios/Runner/KeyNestLogo.svg', '../docs/assets/logo/keynest-logo.svg'):
        with open(p, 'w', encoding='utf8', newline='\n') as f:
            f.write(svg())


if __name__ == '__main__':
    if len(sys.argv) > 1:  # Contact sheet only.
        s = Image.new('RGB', (1500, 640), PAPER)
        ImageDraw.Draw(s).rectangle([750, 0, 1500, 640], fill=INK)
        for i, im in enumerate((FULL, tile(82, 20), BADGE, glyph(1.06, WHITE, SMALL_CUT), tile(96, 23), BADGE)):
            t = im.resize((240, 240), Image.LANCZOS)
            s.paste(t, (i * 250 + 5, 10), t)
        for x in (10, 760):
            for z in (16, 20, 24, 32, 40, 48, 64, 128):
                t = tile(100, 25, z <= 48).resize((z, z), Image.LANCZOS)
                s.paste(t, (x, 300), t)
                t = glyph(1.06, WHITE if x > 750 else INK, SMALL_CUT).resize((z, z), Image.LANCZOS)
                s.paste(t, (x, 460), t)
                x += z + 14
        s.save(sys.argv[1])
    else:
        main()
