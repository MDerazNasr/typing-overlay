# Manual Overlay Checklist

Run this checklist before tagging an MVP release.

## Launch And Permissions

- Launch `dist/TouchType Overlay.app`.
- Confirm a single TouchType item appears in the menu bar.
- Confirm there is no Dock icon.
- Launch without keyboard permissions and confirm the warning explains what is needed.
- Grant Accessibility and Input Monitoring if required, then relaunch.

## App Behavior

- Type in TextEdit and confirm the overlay reacts.
- Type in VS Code and confirm focus is not stolen.
- Type in a browser and confirm the overlay reacts.
- Type in Terminal and confirm the overlay reacts.
- Hold A and confirm no crash or broken UI flood.
- Press semicolon, comma, period, slash, and Space.
- Confirm Space shows Thumb.

## Overlay Behavior

- Confirm the overlay is compact and bottom-center by default.
- Confirm the overlay is transparent, borderless, draggable, and non-activating.
- Drag the overlay, stop typing, then type again and confirm it reappears in the dragged location.
- Stop typing and confirm the overlay fades out after about four seconds.
- Use each Position menu item and confirm the overlay moves.
- Use each Typing Mode item and confirm the finger colors and top starting guide update.
- Move between Spaces or full-screen apps and record any inconsistent behavior.

## Menu Lifecycle

- Disable Overlay and confirm typing does not show the overlay.
- Enable Overlay and confirm normal behavior resumes.
- Quit from the menu bar and confirm the app exits.
- Relaunch and confirm normal behavior returns.
