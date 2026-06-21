# TouchType Overlay Test Plan

## Automated Tests

- Unit tests for domain models.
- Unit tests for keyboard layout.
- Unit tests for finger mapping.
- Unit tests for key code translation.
- Unit tests for typing activity state.

## Manual macOS Checks

- App launches as a native macOS app.
- Overlay is click through when implemented.
- Overlay appears above normal windows when implemented.
- Key observation does not consume typed input when implemented.
- Permission messaging is visible when required.

## Phase 1 Check

- Swift package builds.
- XCTest target runs.
- Skeleton app target contains no keyboard input, mapping, overlay window, sounds, or settings implementation.
