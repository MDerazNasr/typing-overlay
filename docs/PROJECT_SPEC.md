# TouchType Overlay Project Spec

## Product Definition

TouchType Overlay is a native macOS Swift and SwiftUI app that shows a compact touch typing finger guide while the user types.

The app helps the user relearn proper touch typing while continuing normal work without using a full screen typing trainer.

## MVP Scope

- Native macOS app shell.
- Transparent floating overlay window.
- Compact QWERTY keyboard visualizer.
- Static finger zone coloring.
- Key to finger mapping.
- Global keypress detection.
- Pressed key highlight.
- Correct finger zone highlight.
- Finger label display.
- Fade in on typing and fade out after inactivity.
- Basic menu bar toggle.
- Permission handling message.
- Unit tests for mapping and state logic.
- Manual test checklist for overlay, window, and event behavior.

## Explicitly Not MVP

- Keyboard sounds.
- Typing speed analytics.
- Accuracy scoring.
- Practice lessons.
- User accounts.
- Cloud sync.
- Custom themes.
- Custom layouts.
- Numpad and function keys.
- Camera based finger detection.
- Claims that the app can detect the actual finger used.

## Privacy

The app observes physical key identity only. It must not log typed text.
