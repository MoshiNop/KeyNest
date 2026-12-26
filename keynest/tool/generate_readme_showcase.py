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


def render(html, out, size):
    """Draws [html] as a picture of [size] pixels. Its paths start at `tool`."""
    page = pathlib.Path(f'tool/.{pathlib.Path(out).stem}.html').resolve()
    page.write_text(html, encoding='utf8')
    out = pathlib.Path(out).resolve()
    try:
        with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as profile:
            subprocess.run([browser(), '--headless=new', '--disable-gpu', '--hide-scrollbars',
                            f'--user-data-dir={profile}', '--allow-file-access-from-files',
                            '--default-background-color=00000000', '--virtual-time-budget=4000',
                            f'--window-size={size[0]},{size[1]}', f'--screenshot={out}', page.as_uri()],
                           check=True, capture_output=True, timeout=60)
    finally:
        page.unlink()
    return out


def main():
    template = pathlib.Path('tool/readme_showcase.html').read_text(encoding='utf8')
    os.makedirs(OUT, exist_ok=True)
    for theme, (title, line, phone) in THEMES.items():
        html = (template.replace('class="light"', f'class="{theme}"').replace('{{title}}', title)
                .replace('{{line}}', line).replace('{{theme}}', theme).replace('{{phone}}', phone))
        out = render(html, f'{OUT}/showcase-{theme}.png', SIZE)
        Image.open(out).convert('RGB').save(out, optimize=True)
        print(out, out.stat().st_size)


if __name__ == '__main__':
    main()
