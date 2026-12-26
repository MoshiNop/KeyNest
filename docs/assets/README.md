# Brand Assets

| File | Use |
| :--- | :--- |
| [`logo/keynest-logo.svg`](logo/keynest-logo.svg) | Logo, vector |
| [`logo/keynest-logo.png`](logo/keynest-logo.png) | Logo, 1024 × 1024 px |
| [`banner.png`](banner.png) | Wide cover with name and slogan |
| [`social-preview.png`](social-preview.png) | Preview when the repository is shared |
| `screenshots/` | Pictures of the app, with a made-up vault |
| `readme/` | Icons, buttons and overview in the README |

## Logo

A key with a woven nest for a head. Sizes up to 48 px use a simpler version with one band.

| Part | Colour |
| :--- | :--- |
| Key | Indigo `#34336A` |
| Bands | Peach `#FFBF97`, shaded `#F3A78F` |
| Background | Lavender `#DAD7F9` |

## Regenerate

Do not edit the images by hand. Run in `keynest/`, with Python and Pillow installed; the README pictures also need fontTools and Edge or Chrome:

```bash
python tool/generate_brand_assets.py          # logo and app icons

flutter test tool/readme_screenshots.dart     # screenshots
python tool/generate_readme_showcase.py

python tool/generate_readme_graphics.py       # icons, buttons and overview of the README
```
