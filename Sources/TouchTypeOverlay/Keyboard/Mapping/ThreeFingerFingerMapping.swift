struct ThreeFingerFingerMapping: FingerMappingProviding {
    private let baseMapping: CustomFingerMapping

    init() {
        baseMapping = CustomFingerMapping(assignments: Self.assignments)
    }

    func assignment(for key: KeyIdentity) -> FingerAssignment {
        baseMapping.assignment(for: key)
    }

    func keys(for finger: Finger) -> [KeyIdentity] {
        baseMapping.keys(for: finger)
    }

    private static let assignments: [KeyIdentity: Finger] = {
        var result: [KeyIdentity: Finger] = [:]

        add(["`", "1", "2", "Tab", "Q", "W", "A", "S", "Z", "X", "LeftShift", "CapsLock"], to: .leftRing, in: &result)
        add(["3", "4", "E", "R", "D", "F", "C", "V"], to: .leftMiddle, in: &result)
        add(["5", "6", "T", "Y", "G", "H", "B", "N"], to: .leftIndex, in: &result)

        add(["7", "8", "U", "I", "J", "K", "M", ","], to: .rightIndex, in: &result)
        add(["9", "0", "O", "P", "L", ";", ".", "/"], to: .rightMiddle, in: &result)
        add(["-", "=", "[", "]", "'", "\\", "Return", "Delete", "RightShift"], to: .rightRing, in: &result)

        add(["LeftAlt", "LeftCommand", "Space", "RightCommand", "RightAlt"], to: .thumb, in: &result)

        // Keep bottom-row utility and arrows visible in the overlay even though they
        // are outside the core three-finger typing zones.
        add(["Fn", "LeftControl"], to: .leftRing, in: &result)
        add(["LeftArrow", "DownArrow", "UpArrow", "RightArrow"], to: .rightRing, in: &result)

        return result
    }()

    private static func add(_ keys: [String], to finger: Finger, in assignments: inout [KeyIdentity: Finger]) {
        for key in keys {
            assignments[KeyIdentity(key)] = finger
        }
    }
}
