protocol FingerMappingProviding {
    func assignment(for key: KeyIdentity) -> FingerAssignment
    func keys(for finger: Finger) -> [KeyIdentity]
}
