# Inter Font Setup

## Download Inter Font Files

Please download the Inter font from Google Fonts and place the following files in this directory:

1. Visit: https://fonts.google.com/specimen/Inter
2. Click "Download family"
3. Extract the downloaded ZIP file
4. Copy these files from the `static` folder to this directory:
   - `Inter-Regular.ttf` (Weight 400)
   - `Inter-Medium.ttf` (Weight 500)
   - `Inter-SemiBold.ttf` (Weight 600)
   - `Inter-Bold.ttf` (Weight 700)

## Required Files
```
assets/fonts/
├── Inter-Regular.ttf
├── Inter-Medium.ttf
├── Inter-SemiBold.ttf
└── Inter-Bold.ttf
```

After adding the font files, run:
```bash
flutter pub get
```

The fonts are already configured in `pubspec.yaml` and can be used via `AppTypography` class.
