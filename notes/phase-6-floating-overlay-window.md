# Phase 6: Floating Overlay Window Notes

## Scope

Moved the visualizer from a normal SwiftUI app window into a transparent, borderless, click-through, non-activating AppKit overlay panel positioned bottom center.

## Decisions

- `OverlayPanel` owns window behavior so SwiftUI views do not know about AppKit panel details.
- `OverlayPositioning` is a pure helper so bottom-center placement can be unit tested without opening a window.
- `AppDelegate` owns overlay lifecycle because app startup is an application coordination concern.

## Test Result

`swift test` passed with overlay positioning coverage and existing state, mapping, and UI tests.

## Manual Checklist

See `docs/MANUAL_OVERLAY_CHECKLIST.md`.

## Out of Scope

No CGEventTap, global keyboard input, keyboard sounds, fade behavior, settings, or menu bar controls were added.
