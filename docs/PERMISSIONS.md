# macOS Permissions

TouchType Overlay needs macOS permission to observe physical key presses while
other apps are active. It uses that key identity only to highlight the on-screen
typing guide.

TouchType Overlay does not read, store, or log typed words.

## Enable Permissions

1. Open System Settings.
2. Open Privacy & Security.
3. Open Accessibility and enable TouchType Overlay.
4. Open Input Monitoring and enable TouchType Overlay if it appears there.
5. Quit and relaunch TouchType Overlay.

## If Highlighting Still Does Not Work

macOS can delay permission refresh until the app restarts. Quit TouchType
Overlay from the menu-bar item, reopen it, and type a visible key.

If the app still shows the permission warning, remove TouchType Overlay from
Accessibility and Input Monitoring, add it again, and relaunch.
