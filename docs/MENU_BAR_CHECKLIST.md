# Menu Bar Manual Checklist

Use this checklist for Phase 10 menu-bar behavior.

1. Launch `dist/TouchType Overlay.app`.
2. Confirm a single TouchType item appears in the macOS menu bar.
3. Confirm there is no Dock icon.
4. Type a visible key and confirm the overlay appears.
5. Choose Disable Overlay from the menu-bar menu.
6. Type visible keys and confirm the overlay does not appear.
7. Choose Enable Overlay from the menu-bar menu.
8. Type visible keys and confirm the overlay appears again.
9. Choose each Position submenu item and confirm the overlay moves to that screen location.
10. Choose Open Permission Settings and confirm macOS opens Privacy & Security.
11. Choose Quit TouchType Overlay and confirm the app exits.
12. Relaunch the app and confirm normal overlay behavior returns.

Expected behavior: disabling stops keyboard monitoring and clears the current
highlight. Quitting stops keyboard monitoring before the process exits. The
default position for the MVP is Bottom Center.
