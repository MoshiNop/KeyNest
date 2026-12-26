# KeyNest Asset Repository

This directory contains visual brand assets and logos for the KeyNest project.

## Directory Structure

```text
docs/assets/
├── banner.png                  # Official wide KeyNest repository hero banner
├── social-preview.png          # Picture GitHub shows when the repository is shared
├── screenshots/            # Pictures of the app for the README
└── logo/
    ├── README.md               # Logo specifications, colors, and usage guidelines
    └── keynest-logo.png        # Official KeyNest squircle application icon
```

## Screenshots

The pictures in `screenshots/` show the real screens with a made-up vault. The layout around them is in `keynest/tool/readme_showcase.html`. After a change to the design, draw them again from the `keynest` folder (needs Python with Pillow, and Edge or Chrome):

```bash
flutter test tool/readme_screenshots.dart
python tool/generate_readme_showcase.py
```

## Guidelines

- All visual assets in this repository are subject to the project's [GPL-3.0 License](../../LICENSE).
- Keep raster assets compressed using tools such as `pngquant` or `oxipng` to minimize repository bloat.
- High-resolution SVG format is preferred for vector logos and diagrams.
