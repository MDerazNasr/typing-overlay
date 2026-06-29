# Phase 5: Simulated Active Key State Notes

## Scope

Added main-thread app state for simulated active keys and made the static visualizer react to active key and active finger state.

## Decisions

- `AppState` owns active key, active finger, active assignment, display text, and typing active state so SwiftUI does not duplicate state decisions.
- Unknown keys clear finger and assignment state instead of preserving stale highlights.
- `KeyboardRowView` receives active state as values and renders highlights without owning input or mapping state.
- `DebugSimulationView` lets the rendered visualizer keycaps inject simulated keys so Phase 5 behavior is visible before real input exists.

## Test Result

`swift test` passed with AppState transition coverage, finger display coverage, mapping tests, and static layout tests.

## Out of Scope

No CGEventTap, global keyboard input, real typing observation, timers, fade behavior, sounds, settings, or floating overlay window was added.
