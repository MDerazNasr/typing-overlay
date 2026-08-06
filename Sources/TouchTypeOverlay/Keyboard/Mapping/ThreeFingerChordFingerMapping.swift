struct ThreeFingerChordFingerMapping: FingerMappingProviding {
    private let baseMapping = ThreeFingerFingerMapping()
    private let modifiers: Set<KeyboardModifier>
    private let heldModifierKeys: Set<KeyIdentity>

    init(modifiers: Set<KeyboardModifier>) {
        self.modifiers = modifiers
        self.heldModifierKeys = []
    }

    init(heldModifierKeys: Set<KeyIdentity>) {
        self.heldModifierKeys = heldModifierKeys
        self.modifiers = Set(heldModifierKeys.compactMap(KeyboardModifier.init(key:)))
    }

    func assignment(for key: KeyIdentity) -> FingerAssignment {
        if let finger = modifierFinger(for: key) {
            return FingerAssignment(key: key, finger: finger)
        }

        if let finger = shortcutFinger(for: key) {
            return FingerAssignment(key: key, finger: finger)
        }

        return baseMapping.assignment(for: key)
    }

    func keys(for finger: Finger) -> [KeyIdentity] {
        QwertyCompactLayout()
            .rows
            .flatMap(\.keys)
            .map(\.identity)
            .filter { assignment(for: $0).finger == finger }
            .sorted { $0.value < $1.value }
    }

    private func modifierFinger(for key: KeyIdentity) -> Finger? {
        switch key.value {
        case "LeftCommand", "RightCommand", "LeftAlt", "RightAlt", "Space":
            return .thumb
        case "LeftShift", "LeftControl":
            return .leftRing
        case "RightShift", "RightControl":
            return .rightRing
        default:
            return nil
        }
    }

    private func shortcutFinger(for key: KeyIdentity) -> Finger? {
        if modifiers.contains(.command), modifiers.contains(.option), modifiers.contains(.shift) {
            switch key.value {
            case "V":
                return .rightIndex
            default:
                return commandShiftFinger(for: key) ?? commandFinger(for: key)
            }
        }

        if modifiers.contains(.command), modifiers.contains(.shift) {
            return commandShiftFinger(for: key) ?? commandFinger(for: key)
        }

        if modifiers.contains(.command), modifiers.contains(.option) {
            return commandFinger(for: key)
        }

        if modifiers.contains(.command) {
            return commandFinger(for: key)
        }

        return nil
    }

    private func commandFinger(for key: KeyIdentity) -> Finger? {
        switch key.value {
        case "C", "V":
            return .leftIndex
        case "Z", "Tab":
            return .leftRing
        default:
            return nil
        }
    }

    private func commandShiftFinger(for key: KeyIdentity) -> Finger? {
        switch key.value {
        case "4", "Z":
            return .leftMiddle
        default:
            return nil
        }
    }
}
