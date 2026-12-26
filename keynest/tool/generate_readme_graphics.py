"""Draws the feature icons, the download buttons and the overview of the README.

Run from the `keynest` folder (needs fontTools and Pillow, and Edge or Chrome):
    python tool/generate_readme_graphics.py
"""
import math
import os

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.ttLib import TTFont
from PIL import Image

from generate_readme_showcase import render

OUT = '../docs/assets/readme'
INDIGO, PRIMARY, LAVENDER, PEACH, WHITE = '#34336a', '#555a92', '#dad7f9', '#ffd2b5', '#ffffff'

# Icons of the app. The shape stands for the kind of feature.
FEATURES = {
    'format': (0xe873, 'square'),
    'items': (0xe9b0, 'square'),
    'generator': (0xf042, 'square'),
    'totp': (0xe425, 'cookie'),
    'autofill': (0xe745, 'cookie'),
    'protection': (0xe90d, 'cookie'),
    'cloud': (0xf15c, 'circle'),
    'health': (0xf013, 'circle'),
    'transfer': (0xea18, 'circle'),
}

ANDROID = ('<svg viewBox="0 0 24 24" fill="currentColor"><path fill-rule="evenodd" d="M6.2 4.1 8 7.2A11 11 0 0 0 1 17h22'
           'A11 11 0 0 0 16 7.2l1.8-3.1a.7.7 0 0 0-1.2-.7l-1.9 3.3a11.6 11.6 0 0 0-5.4 0L7.4 3.4a.7.7 0 0 0-1.2.7z'
           'M7 12.2a1.1 1.1 0 1 1 0 2.2 1.1 1.1 0 0 1 0-2.2zm10 0a1.1 1.1 0 1 1 0 2.2 1.1 1.1 0 0 1 0-2.2z"'
           ' transform="translate(0 1.6)"/></svg>')
WINDOWS = '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 3h8.5v8.5H3zM12.5 3H21v8.5h-8.5zM3 12.5h8.5V21H3zM12.5 12.5H21V21h-8.5z"/></svg>'

STYLE = '''<meta charset="utf8"><style>
@font-face { font-family: sans; font-weight: 500; src: url(../assets/fonts/google_sans_flex/GoogleSansFlex-Medium.ttf); }
@font-face { font-family: round; font-weight: 600; src: url(../assets/fonts/google_sans_flex/GoogleSansFlexRounded-SemiBold.ttf); }
* { box-sizing: border-box; margin: 0; }
body { font: 500 28px/1.4 sans; color: #54598f; background: transparent; }
b { font: 600 38px/1.2 round; color: #34336a; }
'''

symbols = TTFont('assets/fonts/material_symbols/KeyNestSymbols.ttf')


def icon(code, color, size, x=0, y=0):
    """The glyph [code] as an SVG path, in a box of [size] at [x], [y]."""
    glyphs = symbols.getGlyphSet()
    pen = SVGPathPen(glyphs, ntos=lambda v: f'{v:g}')
    glyphs[symbols.getBestCmap()[code]].draw(pen)
    k = size / 960
    return f'<path fill="{color}" transform="translate({x:g} {y + size:g}) scale({k:g} {-k:g})" d="{pen.getCommands()}"/>'


def cookie(size, waves=8, depth=0.045):
    """A circle with a soft wave."""
    points = []
    for i in range(180):
        a = math.tau * i / 180
        r = size / 2 * (1 - depth + depth * math.cos(waves * a))
        points.append(f'{size / 2 + r * math.sin(a):.2f} {size / 2 - r * math.cos(a):.2f}')
    return f'M{"L".join(points)}Z'


def tile(code, shape):
    base = {
        'square': f'<rect width="56" height="56" rx="16" fill="{LAVENDER}"/>',
        'cookie': f'<path fill="{PEACH}" d="{cookie(56)}"/>',
        'circle': f'<circle cx="28" cy="28" r="28" fill="{PRIMARY}"/>',
    }[shape]
    color = WHITE if shape == 'circle' else INDIGO
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 56 56" width="56" height="56">{base}{icon(code, color, 30, 13, 13)}</svg>\n'


def picture(name, html, size):
    out = render(STYLE + html, f'{OUT}/{name}.png', size)
    Image.open(out).save(out, optimize=True)
    print(out.name, out.stat().st_size)


def button(name, logo, platform):
    picture(name, f'''
.button {{ width: 480px; height: 128px; border-radius: 36px; background: {PRIMARY}; color: #fff;
  display: flex; align-items: center; justify-content: center; gap: 26px; }}
.button svg {{ width: 60px; height: 60px; }}
.button span {{ font-size: 25px; line-height: 30px; color: #dad7f9; }}
.button b {{ display: block; color: #fff; font-size: 42px; line-height: 46px; }}
</style><div class="button">{logo}<span>Download for<b>{platform}</b></span></div>''', (480, 128))


def overview():
    cards = (
        (tile(0xf2be, 'square'), 'Your devices', 'The vault is unlocked<br>only here'),
        ('<img src="../assets/images/4.0x/logo_icon.png">', 'One encrypted file', 'Open KDBX format, with<br>AES-256 or ChaCha20'),
        (tile(0xf15c, 'circle'), 'Your own storage', 'This device, Google Drive,<br>Dropbox or WebDAV'),
    )
    arrow = ('<svg class="arrow" viewBox="0 0 96 48" fill="none" stroke="#555a92" stroke-width="5" stroke-linecap="round" '
             'stroke-linejoin="round"><path d="M8 24h80M20 11 7 24l13 13M76 11l13 13-13 13"/></svg>')
    body = arrow.join(f'<div class="card">{image}<b>{title}</b><p>{text}</p></div>' for image, title, text in cards)
    picture('overview', f'''
.panel {{ width: 1920px; height: 540px; padding: 0 64px; display: flex; align-items: center;
  justify-content: space-between; background: linear-gradient(120deg, #eceafd, {LAVENDER} 60%, #f3dcdc); }}
.card {{ width: 504px; height: 420px; border-radius: 44px; background: #fff; text-align: center; padding-top: 64px;
  box-shadow: 0 16px 44px #34336a1f; }}
.card svg, .card img {{ width: 124px; height: 124px; display: block; margin: 0 auto 30px; }}
.card p {{ margin-top: 12px; }}
.arrow {{ width: 96px; }}
</style><div class="panel">{body}</div>''', (1920, 540))


def main():
    os.makedirs(OUT, exist_ok=True)
    for name, look in FEATURES.items():
        with open(f'{OUT}/{name}.svg', 'w', encoding='utf8', newline='\n') as f:
            f.write(tile(*look))
    button('download-android', ANDROID, 'Android')
    button('download-windows', WINDOWS, 'Windows')
    overview()


if __name__ == '__main__':
    main()
