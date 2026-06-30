# Keyboard Monitoring

TouchType Overlay uses a listen-only `CGEventTap` to observe key down and
modifier flag-change events. The app returns every event unchanged and does not
log typed text.

## Permission Setup

macOS may require Accessibility and Input Monitoring permission before a global
keyboard event tap can observe physical key presses.

1. Open System Settings.
2. Go to Privacy & Security > Accessibility.
3. Enable TouchType Overlay.
4. Go to Privacy & Security > Input Monitoring.
5. Enable TouchType Overlay if macOS shows it there.
6. Quit and relaunch the app after changing permissions.

TouchType Overlay detects physical key identity so it can highlight the
keyboard guide. It does not read, store, or log typed words.

If permission is missing, the overlay shows a permission warning and no live
key highlighting appears. Use the menu-bar item named Open Permission Settings
to jump to System Settings.

macOS may not refresh permission state for a running app. Relaunch TouchType
Overlay after changing Accessibility or Input Monitoring.

## Layout Assumption

The current key code translator assumes a US QWERTY keyboard layout. Other
layouts may need their own translator before live highlighting is accurate.
