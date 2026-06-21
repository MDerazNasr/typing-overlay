struct FingerAssignment: Equatable {
    let key: KeyIdentity
    let finger: Finger

    static func unknown(for key: KeyIdentity) -> FingerAssignment {
        FingerAssignment(key: key, finger: .unknown)
    }
}
