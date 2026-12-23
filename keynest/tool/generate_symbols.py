"""Cuts the app's icon fonts out of Google's Material Symbols Rounded.

    python tool/generate_symbols.py <MaterialSymbolsRounded[...].ttf> <.codepoints>

Reads the icon names from lib/ui/design_system/symbols.dart, so to add an icon
add its line there and run this again. Needs fontTools. The source files are at
https://github.com/google/material-design-icons/tree/master/variablefont
"""

import re
import sys

from fontTools import subset
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

DART = "lib/ui/design_system/symbols.dart"
OUT = "assets/fonts/material_symbols/KeyNestSymbols%s.ttf"
WEIGHT = 350


def cut(source, codepoints, fill, name):
    font = TTFont(source)
    options = subset.Options(layout_features=[], name_IDs=[0, 1, 2, 13, 14])
    options.notdef_outline = True
    cutter = subset.Subsetter(options)
    cutter.populate(unicodes=codepoints)
    cutter.subset(font)
    axes = {"FILL": fill, "GRAD": 0, "opsz": 24, "wght": WEIGHT}
    instancer.instantiateVariableFont(font, axes, inplace=True)
    for name_id in (1, 4, 16):
        font["name"].setName(name, name_id, 3, 1, 0x409)
    font["OS/2"].usWeightClass = 400
    path = OUT % ("Filled" if fill else "")
    font.save(path)
    missing = set(codepoints) - set(font.getBestCmap())
    assert not missing, [hex(c) for c in missing]
    print(path, len(codepoints), "icons")


def main():
    source, names = sys.argv[1:]
    known = dict(line.split() for line in open(names) if line.strip())
    used = {0: set(), 1: set()}
    dart = open(DART, encoding="utf8").read()
    pattern = r"/// (\w+)\n  static const \w+ = IconData\(\n    (0x\w+),\n    fontFamily: _(\w+)"
    for symbol, code, style in re.findall(pattern, dart):
        assert int(known[symbol], 16) == int(code, 16), symbol
        used[style == "filled"].add(int(code, 16))
    cut(source, used[0], 0, "KeyNestSymbols")
    cut(source, used[1], 1, "KeyNestSymbolsFilled")


if __name__ == "__main__":
    main()
