struct KeyIdentity: Equatable, Hashable {
    let value: String

    init(_ value: String) {
        self.value = value
    }

    static let unknown = KeyIdentity("Unknown")
}
