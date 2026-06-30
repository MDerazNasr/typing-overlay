struct StandardQwertyFingerMapping: FingerMappingProviding {
    private let assignments: [KeyIdentity: Finger]

    init() {
        assignments = Self.buildAssignments()
    }

    func assignment(for key: KeyIdentity) -> FingerAssignment {
        guard let finger = assignments[key] else {
            return .unknown(for: key)
        }

        return FingerAssignment(key: key, finger: finger)
    }

    func keys(for finger: Finger) -> [KeyIdentity] {
        assignments
            .filter { $0.value == finger }
            .map(\.key)
            .sorted { $0.value < $1.value }
    }

    private static func buildAssignments() -> [KeyIdentity: Finger] {
        var result: [KeyIdentity: Finger] = [:]

        add(["`", "1", "Q", "A", "Z", "Tab", "CapsLock", "LeftShift", "Fn", "LeftControl", "LeftCommand"], to: .leftPinky, in: &result)
        add(["2", "W", "S", "X"], to: .leftRing, in: &result)
        add(["3", "E", "D", "C"], to: .leftMiddle, in: &result)
        add(["4", "5", "R", "T", "F", "G", "V", "B"], to: .leftIndex, in: &result)
        add(["6", "7", "Y", "U", "H", "J", "N", "M"], to: .rightIndex, in: &result)
        add(["8", "I", "K", ","], to: .rightMiddle, in: &result)
        add(["9", "O", "L", "."], to: .rightRing, in: &result)
        add(["0", "-", "=", "P", "[", "]", ";", "'", "/", "\\", "RightShift", "RightCommand", "LeftArrow", "DownArrow", "UpArrow", "RightArrow", "Return", "Delete"], to: .rightPinky, in: &result)
        add(["LeftAlt", "Space", "RightAlt"], to: .thumb, in: &result)

        return result
    }

    private static func add(_ keys: [String], to finger: Finger, in assignments: inout [KeyIdentity: Finger]) {
        for key in keys {
            assignments[KeyIdentity(key)] = finger
        }
    }
}
