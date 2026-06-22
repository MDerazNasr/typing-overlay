# Phase 4: Static Keyboard Visualizer UI Notes

## Scope

Rendered a static compact QWERTY keyboard in SwiftUI using centralized theme values, a finger color palette, the compact layout provider, and the standard QWERTY finger mapping.

## Decisions

- Added the compact layout provider in this phase because the branch did not contain the expected Phase 3 layout prerequisite.
- The app window now hosts `OverlayRootView` so the static visualizer can be inspected before floating overlay work begins.
- Key colors are resolved through `FingerColorPalette` so key views do not hardcode finger color decisions.
- Expanded the compact layout to a full keyboard style diagram after visual review of the reference image.
- Rows now scale from equal layout units so the keyboard forms a compact uniform rectangle.
- Key labels use JetBrains Mono to make the visualizer read more like a physical keyboard.

## Test Result

`swift test` passed with theme validity, visible layout mapping coverage, and existing mapping tests.

## Out of Scope

No global input, CGEventTap, floating overlay window, active key highlight, fade behavior, sounds, or settings were added.
