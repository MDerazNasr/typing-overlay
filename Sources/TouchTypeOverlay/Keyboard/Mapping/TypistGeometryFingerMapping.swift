struct TypistGeometryFingerMapping: FingerMappingProviding {
    private let baseMapping: CustomFingerMapping

    init() {
        baseMapping = CustomFingerMapping(assignments: Self.assignments)
    }

    func assignment(for key: KeyIdentity) -> FingerAssignment {
        baseMapping.assignment(for: key)
    }

    func assignment(for key: KeyIdentity, previousKey: KeyIdentity?) -> FingerAssignment {
        if key == KeyIdentity("U"), previousKey == KeyIdentity("N") {
            return FingerAssignment(key: key, finger: .rightMiddle)
        }

        return assignment(for: key)
    }

    func keys(for finger: Finger) -> [KeyIdentity] {
        baseMapping.keys(for: finger)
    }

    private static let assignments: [KeyIdentity: Finger] = {
        var result: [KeyIdentity: Finger] = [:]

        add(["`", "1", "Q", "A", "Z", "Tab", "CapsLock", "LeftShift", "Fn", "LeftControl"], to: .leftPinky, in: &result)
        add(["2", "W", "S", "X"], to: .leftRing, in: &result)
        add(["3", "E", "C"], to: .leftMiddle, in: &result)
        add(["4", "5", "R", "T", "D", "F", "G", "V", "B"], to: .leftIndex, in: &result)
        add(["6", "7", "Y", "U", "H", "J", "N", "M"], to: .rightIndex, in: &result)
        add(["8", "I", "K", ","], to: .rightMiddle, in: &result)
        add(["9", "O", "L", "."], to: .rightRing, in: &result)
        add(["0", "-", "=", "P", "[", "]", ";", "'", "/", "\\", "RightShift", "LeftArrow", "DownArrow", "UpArrow", "RightArrow", "Return", "Delete"], to: .rightPinky, in: &result)
        add(["LeftAlt", "LeftCommand", "Space", "RightCommand", "RightAlt"], to: .thumb, in: &result)

        return result
    }()

    private static func add(_ keys: [String], to finger: Finger, in assignments: inout [KeyIdentity: Finger]) {
        for key in keys {
            assignments[KeyIdentity(key)] = finger
        }
    }
}
