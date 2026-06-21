struct KeyboardKey: Identifiable, Equatable {
    let identity: KeyIdentity
    let displayText: String
    let width: Double

    var id: KeyIdentity {
        identity
    }

    init(_ value: String, displayText: String? = nil, width: Double = 1.0) {
        identity = KeyIdentity(value)
        self.displayText = displayText ?? value
        self.width = width
    }
}
