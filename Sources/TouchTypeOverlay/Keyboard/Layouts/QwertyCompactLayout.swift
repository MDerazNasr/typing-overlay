struct QwertyCompactLayout: KeyboardLayoutProviding {
    let rows: [KeyboardRow] = [
        KeyboardRow(id: 0, keys: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"].map { KeyboardKey($0) }),
        KeyboardRow(id: 1, keys: ["A", "S", "D", "F", "G", "H", "J", "K", "L", ";"].map { KeyboardKey($0) }),
        KeyboardRow(id: 2, keys: ["Z", "X", "C", "V", "B", "N", "M", ",", ".", "/"].map { KeyboardKey($0) }),
        KeyboardRow(id: 3, keys: [KeyboardKey("Space", width: 5.0)])
    ]
}
