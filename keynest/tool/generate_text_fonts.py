"""Cuts the app's text fonts out of the variable Google Sans Flex.

    python tool/generate_text_fonts.py <GoogleSansFlex[...].ttf> [output folder]

The strokes are a little stronger and rounder than the named weights, because
small text looked thin. Needs fontTools. The source is at
https://github.com/google/fonts/tree/main/ofl/googlesansflex
"""

import os
import sys

from fontTools.otlLib.builder import buildStatTable
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

OUT = "assets/fonts/google_sans_flex"
WEIGHTS = {"Regular": 400, "Medium": 500, "SemiBold": 600, "Bold": 700}

# family: optical size, roundness, stroke weight for each style
FAMILIES = {
    "Google Sans Flex": (
        14,
        40,
        {"Regular": 470, "Medium": 570, "SemiBold": 655, "Bold": 725},
    ),
    "Google Sans Flex Rounded": (28, 100, {"SemiBold": 655, "Bold": 725}),
}


def cut(source, out, family, style, optical_size, roundness, stroke):
    axes = {
        "opsz": optical_size,
        "ROND": roundness,
        "wght": stroke,
        "wdth": 100,
        "slnt": 0,
    }
    font = instancer.instantiateVariableFont(TTFont(source), axes)
    names = {
        1: family,
        2: style,
        4: f"{family} {style}",
        6: f"{family}-{style}".replace(" ", ""),
        16: family,
        17: style,
    }
    for record in list(font["name"].names):
        if record.nameID in names:
            font["name"].setName(
                names[record.nameID],
                record.nameID,
                record.platformID,
                record.platEncID,
                record.langID,
            )
    weight = WEIGHTS[style]
    font["OS/2"].usWeightClass = weight
    # Windows picks the style by this table. The cutter leaves the weight out
    # of it for strokes between two named weights.
    value = {"value": weight, "name": style}
    buildStatTable(font, [{"tag": "wght", "name": "Weight", "values": [value]}])
    path = os.path.join(out, names[6] + ".ttf")
    font.save(path)
    print(path)


def main():
    source, out = (sys.argv[1:] + [OUT])[:2]
    for family, (optical_size, roundness, strokes) in FAMILIES.items():
        for style, stroke in strokes.items():
            cut(source, out, family, style, optical_size, roundness, stroke)


if __name__ == "__main__":
    main()
