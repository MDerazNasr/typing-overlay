# TouchType Overlay

TouchType Overlay is a native macOS menu-bar utility that shows a compact
touch-typing finger guide while you type in other apps.

The overlay appears while typing, highlights the physical key and assigned
finger, then fades out after inactivity. It is transparent, draggable, and
non-activating so it does not steal focus from the app you are using.

## MVP Features

- Menu-bar utility with Enable Overlay, Disable Overlay, Position, permission,
  Typing Mode, and Quit actions.
- Compact US QWERTY keyboard visualizer.
- Finger-zone colors for standard touch-typing assignments.
- Global key observation through a listen-only `CGEventTap`.
- Permission warning when macOS blocks keyboard monitoring.
- Bottom-center overlay position by default, with menu options for other
  corners.

## Build

```sh
swift test
scripts/package_app.sh
open "dist/TouchType Overlay.app"
```

## Permissions

TouchType Overlay needs keyboard monitoring permission to detect physical key
presses and show the matching touch-typing finger guide. It does not read,
store, or display the words you type.

Enable permissions in System Settings:

1. Open Privacy & Security > Accessibility.
2. Enable TouchType Overlay.
3. Open Privacy & Security > Input Monitoring.
4. Enable TouchType Overlay if it appears there.
5. Quit and relaunch TouchType Overlay.

The menu-bar item includes Open Permission Settings as a shortcut.

## Usage

Launch the app bundle from `dist`. A TouchType item appears in the macOS menu
bar. Type in TextEdit, VS Code, Terminal, a browser, or another app and the
overlay should appear while you type.

Use the Position submenu to move the visualizer to Top Left, Top Right, Bottom
Left, Bottom Center, or Bottom Right.

You can also drag the visualizer. The app remembers the dragged location while
it runs, including after the overlay fades out and reappears.

Use the Typing Mode submenu to switch finger mapping profiles:

- Standard QWERTY: start on `ASDF / JKL;` with thumbs on Space.
- Arsenio QWERTY: start on `A S E R / N I O` with right thumb on Space. This
  is a static approximation of the frequency-optimized advice from competitive
  typing strategy; the real method is more dynamic and depends on surrounding
  letters.

## Privacy

Allowed runtime data is limited to physical key identity, current active key,
current active finger, and inactivity timing. The app must not store typed
words, sentences, passwords, field contents, or persistent key logs.

## Known Limitations

- Key code translation assumes a US QWERTY keyboard layout.
- macOS may require relaunching after permission changes.
- System Settings deep links can vary by macOS version.
