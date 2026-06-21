# Typing Overlay

A compact macOS menu-bar utility with a transparent, click-through overlay for
learning touch typing. It listens to global keypresses through a read-only
`CGEventTap` and highlights the recommended finger for each key in real time.

## Build

```sh
swift build
```

## Run from source

```sh
swift run TypingOverlay
```

The first launch needs Accessibility permission so macOS allows the app to
observe global keypresses:

1. Open System Settings.
2. Go to Privacy & Security > Accessibility.
3. Enable Typing Overlay, or the terminal app you used to run it.

## Build a menu-bar app bundle

```sh
scripts/package_app.sh
open "dist/Typing Overlay.app"
```

The bundle is configured as an accessory app, so it shows a menu-bar icon
without adding a Dock icon. The overlay ignores mouse events and stays near the
bottom of the screen.
