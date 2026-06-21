# TouchType Overlay Architecture

## Dependency Direction

- Input -> State -> UI
- Mapping -> State -> UI
- Layout -> UI
- Settings -> State/UI
- Overlay Window -> Hosts UI

SwiftUI views must render observed state only. They must not start event taps, own timers, define finger mapping dictionaries, or own low level input logic.

## Module Ownership

### App

Owns startup, app state, menu bar status item, high level coordination, and lifecycle cleanup.

Must not own keyboard layouts, CGEventTap internals, key to finger dictionaries, or SwiftUI keycap rendering.

### Overlay

Owns transparent floating overlay window behavior, always on top behavior, click through behavior, bottom center positioning, and SwiftUI hosting.

Must not own mapping, event translation, typing activity logic, or settings logic.

### Keyboard Models

Owns core domain types.

Must not own colors, windows, CGEvents, timers, or global state.

### Keyboard Layout

Owns visible key rows and ordering.

Must not own finger logic, event listening, or SwiftUI rendering.

### Finger Mapping

Owns mapping from key identity to finger assignment.

Must not own UI colors, AppKit, CGEvent key codes, timers, or window behavior.

### Input

Owns global key down observation, key code translation, clean keyboard events, and safe state updates.

Must not own UI rendering, visual layout, or typed text storage.

### Typing Activity

Owns typing active state, timer reset, active key clearing, and overlay visibility state.

Must not own raw CGEvent handling, UI layout, or finger mapping dictionaries.

### UI

Owns overlay rendering, keyboard rows, keycaps, active key state, finger zone state, and permission warning.

Must not start event taps, own timers, or define mappings.

### Theme

Owns colors, sizing, opacity, and animation durations.

Must not own business logic, event logic, or lifecycle behavior.

### Settings

Owns future settings for size, opacity, fade delay, labels, sounds, layout, and launch at login.

Must not own MVP core event handling unless a future phase explicitly requires it.

## AppState Contract

```swift
@MainActor
final class AppState: ObservableObject {
    @Published var isOverlayEnabled: Bool
    @Published var isTypingActive: Bool
    @Published var activeKey: KeyIdentity?
    @Published var activeFinger: Finger?
    @Published var activeAssignment: FingerAssignment?
    @Published var lastDisplayText: String?
    @Published var permissionStatus: PermissionStatus
}
```
