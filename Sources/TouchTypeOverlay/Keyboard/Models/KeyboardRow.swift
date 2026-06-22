struct KeyboardRow: Identifiable, Equatable {
    let id: Int
    let keys: [KeyboardKey]

    var totalKeyWidth: Double {
        keys.reduce(0) { $0 + $1.width }
    }
}
