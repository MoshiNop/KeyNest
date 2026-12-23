"""Draws the icons of the native Android autofill list like those of the app.

    python tool/generate_android_icons.py

Takes the outlines from the app's icon font. Needs fontTools. For a new icon
see generate_symbols.py first.
"""

from fontTools.misc.transform import Transform
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

FONT = "assets/fonts/material_symbols/KeyNestSymbols.ttf"
OUT = "../deps/autofill_service/android/src/main/res/drawable/%s.xml"
ICONS = {
    "ic_lock_black_24dp": 0xE899,
    "ic_person_black_24dp": 0xF0D3,
    "ic_search_black_24dp": 0xEF7A,
    "ic_totp_24dp": 0xE9E0,
}
XML = """<!-- Material Symbols Rounded, Apache License 2.0.
     Made by keynest/tool/generate_android_icons.py -->
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="%(size)d"
    android:viewportHeight="%(size)d"
    android:tint="?android:attr/colorControlNormal">
    <path
        android:fillColor="@android:color/white"
        android:pathData="%(path)s" />
</vector>
"""

font = TTFont(FONT)
glyphs = font.getGlyphSet()
size = font["head"].unitsPerEm
for name, code in ICONS.items():
    pen = SVGPathPen(glyphs, ntos=lambda n: "%d" % round(n))
    glyphs[font.getBestCmap()[code]].draw(
        TransformPen(pen, Transform(1, 0, 0, -1, 0, size))
    )
    with open(OUT % name, "w", encoding="utf8", newline="\n") as file:
        file.write(XML % {"size": size, "path": pen.getCommands()})
