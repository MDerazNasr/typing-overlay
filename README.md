# TouchType Overlay

A native macOS SwiftUI app for learning touch typing with a compact finger guide.

This repository is currently in Phase 1: project bootstrap. Runtime keyboard
input, overlay windows, mapping, sounds, and settings are intentionally not
implemented yet.

## Build

```sh
swift build
```

## Run from source

```sh
swift run TouchTypeOverlay
```

Future phases that observe global keypresses will require Accessibility
permission:

1. Open System Settings.
2. Go to Privacy & Security > Accessibility.
3. Enable Typing Overlay, or the terminal app you used to run it.

## Build a menu-bar app bundle

```sh
scripts/package_app.sh
open "dist/TouchType Overlay.app"
```

The bundle script packages the current Swift executable into a macOS app bundle.
