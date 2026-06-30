# Keyboard Monitoring

TouchType Overlay uses a listen-only `CGEventTap` to observe key down and
modifier flag-change events. The app returns every event unchanged and does not
log typed text.

## Permission Setup

macOS requires Accessibility permission before a global keyboard event tap can
observe key presses.

1. Open System Settings.
2. Go to Privacy & Security > Accessibility.
3. Enable TouchType Overlay.
4. Restart the app after changing the permission.

If permission is missing, the overlay shows a short permission message and no
live key highlighting appears.

## Layout Assumption

The current key code translator assumes a US QWERTY keyboard layout. Other
layouts may need their own translator before live highlighting is accurate.
