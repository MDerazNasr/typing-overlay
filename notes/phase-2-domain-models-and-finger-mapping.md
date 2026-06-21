# Phase 2: Domain Models and Finger Mapping Notes

## Scope

Added pure keyboard domain models and a standard QWERTY finger mapping provider.

## Decisions

- Unknown keys return a `FingerAssignment` with `.unknown` instead of optional nil so later controllers can update state without force unwrapping.
- `KeyIdentity` stores a normalized symbolic value and does not reference CGEvent key codes because input translation belongs to a later phase.

## Test Result

`swift test` passed with 12 tests and 0 failures.

## Out of Scope

No UI, AppKit, CGEventTap, sounds, settings, overlay window, or key code translator was added.
