struct CustomFingerMapping: FingerMappingProviding {
    private let assignments: [KeyIdentity: Finger]

    init(assignments: [KeyIdentity: Finger]) {
        self.assignments = assignments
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
