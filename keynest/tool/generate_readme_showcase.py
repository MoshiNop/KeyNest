"""Puts the pictures of the app together for the README, once per theme.

Run from the `keynest` folder (needs Pillow, and Edge or Chrome):
    flutter test tool/readme_screenshots.dart
    python tool/generate_readme_showcase.py
"""
import os
import pathlib
import shutil
import subprocess
import tempfile

from PIL import Image

SIZE = (2400, 1500)
OUT = '../docs/assets/screenshots'
THEMES = {
    'light': ('Your keys, on every screen', 'One vault for your computer and your phone', 'android-vault'),
    'dark': ('Just as clear in the dark', 'A dark theme on your computer and your phone', 'android-2fa'),
}


def browser():
    places = [os.environ.get(k, '') + p for k in ('ProgramFiles', 'ProgramFiles(x86)')
              for p in (r'\Microsoft\Edge\Application\msedge.exe', r'\Google\Chrome\Application\chrome.exe')]
    names = ('msedge', 'microsoft-edge', 'google-chrome', 'chromium')
    found = [p for p in places if os.path.exists(p)] + [p for p in map(shutil.which, names) if p]
    if not found:
        raise SystemExit('Edge or Chrome is needed to draw the pictures.')
    return found[0]


template = pathlib.Path('tool/readme_showcase.html').read_text(encoding='utf8')
os.makedirs(OUT, exist_ok=True)
for theme, (title, line, phone) in THEMES.items():
    # Next to the template, so that its relative paths work.
    page = pathlib.Path(f'tool/.showcase-{theme}.html').resolve()
    page.write_text(template.replace('class="light"', f'class="{theme}"').replace('{{title}}', title)
                    .replace('{{line}}', line).replace('{{theme}}', theme).replace('{{phone}}', phone), encoding='utf8')
    out = pathlib.Path(OUT, f'showcase-{theme}.png').resolve()
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as profile:
        subprocess.run([browser(), '--headless=new', '--disable-gpu', '--hide-scrollbars', f'--user-data-dir={profile}',
                        '--allow-file-access-from-files', '--virtual-time-budget=4000',
                        f'--window-size={SIZE[0]},{SIZE[1]}', f'--screenshot={out}', page.as_uri()],
                       check=True, capture_output=True, timeout=60)
    page.unlink()
    Image.open(out).convert('RGB').save(out, optimize=True)
    print(out, out.stat().st_size)
