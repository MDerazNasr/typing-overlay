# Phase 7: Typing Activity and Fade Behavior Notes

## Scope

Added typing activity state, an inactivity timer, controller-driven timer reset behavior, active-key clearing on inactivity, and overlay fade behavior based on `AppState.isTypingActive`.

## Decisions

- `InactivityTimer` is hidden behind `InactivityTiming` so timer behavior can be tested without waiting for real time.
- `AppState` owns the integration between key assignment and typing activity so UI views only render active state.
- Unknown keys cancel typing activity and clear finger assignment paths to prevent stale highlights.
- App startup injects a simulated `T` event so the overlay is visible before real keyboard input exists.
- The temporary inactivity delay is 6 seconds so the overlay remains inspectable before real keyboard input exists.
- The overlay background is fully opaque because the HUD should not show desktop content through it.

## Test Result

`swift test` passed with typing activity transition coverage, AppState timeout coverage, and existing mapping, layout, and overlay tests.

## Out of Scope

No CGEventTap, global keyboard input, keyboard sounds, settings, menu bar controls, or typed text logging were added.
