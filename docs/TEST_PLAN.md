# TouchType Overlay Test Plan

## Automated Tests

- Finger mapping.
- Keyboard layout and visible key coverage.
- Key code translation.
- Typing activity state and inactivity delay.
- AppState active key and finger assignment updates.
- KeyboardInputController event handling and stop behavior.
- Overlay positioning.
- Permission warning copy.

Run:

```sh
swift test
```

## Manual MVP Checklist

Use the packaged app:

```sh
scripts/package_app.sh
open "dist/TouchType Overlay.app"
```

- Launch without keyboard permissions and confirm graceful warning.
- Open permission settings from the menu-bar item.
- Grant Accessibility and Input Monitoring if required.
- Relaunch after permission changes.
- Type in TextEdit and confirm overlay reacts.
- Type in VS Code and confirm overlay does not steal focus.
- Type in a browser and confirm overlay reacts.
- Type in Terminal and confirm overlay reacts.
- Hold A and confirm no crash or broken UI flood.
- Press punctuation keys: semicolon, comma, period, slash.
- Press Space and confirm Thumb label.
- Drag the overlay and confirm it remembers that location after fading out and reappearing.
- Stop typing and confirm fade-out after about four seconds.
- Toggle overlay off from the menu bar and confirm typing does not show overlay.
- Toggle overlay on and confirm normal behavior resumes.
- Change each Position menu item and confirm the overlay moves.
- Change each Typing Mode menu item and confirm the starting guide and colors update.
- Quit the app and confirm the listener stops.

## Regression Rule

Every bug fix should add either a unit test or a manual checklist item.
