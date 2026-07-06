protocol FingerMappingProviding {
    func assignment(for key: KeyIdentity) -> FingerAssignment
    func assignment(for key: KeyIdentity, previousKey: KeyIdentity?) -> FingerAssignment
    func keys(for finger: Finger) -> [KeyIdentity]
}

extension FingerMappingProviding {
    func assignment(for key: KeyIdentity, previousKey: KeyIdentity?) -> FingerAssignment {
        assignment(for: key)
    }
}
