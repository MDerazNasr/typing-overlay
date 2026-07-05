struct CustomFingerMapping: FingerMappingProviding {
    private let assignments: [KeyIdentity: Finger]

    init(assignments: [String: Finger]) {
        var result: [KeyIdentity: Finger] = [:]

        for (key, finger) in assignments {
            result[KeyIdentity(key)] = finger
        }

        self.assignments = result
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
}
