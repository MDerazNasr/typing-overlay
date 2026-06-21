struct QwertyCompactLayout: KeyboardLayoutProviding {
    let rows: [KeyboardRow] = [
        KeyboardRow(id: 0, keys: [
            KeyboardKey("`", displayText: "~"),
            KeyboardKey("1"),
            KeyboardKey("2"),
            KeyboardKey("3"),
            KeyboardKey("4"),
            KeyboardKey("5"),
            KeyboardKey("6"),
            KeyboardKey("7"),
            KeyboardKey("8"),
            KeyboardKey("9"),
            KeyboardKey("0"),
            KeyboardKey("-"),
            KeyboardKey("=", displayText: "+"),
            KeyboardKey("Delete", displayText: "Backspace", width: 2.05)
        ]),
        KeyboardRow(id: 1, keys: [
            KeyboardKey("Tab", width: 1.35),
            KeyboardKey("Q"),
            KeyboardKey("W"),
            KeyboardKey("E"),
            KeyboardKey("R"),
            KeyboardKey("T"),
            KeyboardKey("Y"),
            KeyboardKey("U"),
            KeyboardKey("I"),
            KeyboardKey("O"),
            KeyboardKey("P"),
            KeyboardKey("[", displayText: "{"),
            KeyboardKey("]", displayText: "}"),
            KeyboardKey("\\", displayText: "|", width: 1.35)
        ]),
        KeyboardRow(id: 2, keys: [
            KeyboardKey("CapsLock", displayText: "Caps", width: 1.55),
            KeyboardKey("A"),
            KeyboardKey("S"),
            KeyboardKey("D"),
            KeyboardKey("F"),
            KeyboardKey("G"),
            KeyboardKey("H"),
            KeyboardKey("J"),
            KeyboardKey("K"),
            KeyboardKey("L"),
            KeyboardKey(";"),
            KeyboardKey("'"),
            KeyboardKey("Return", displayText: "Enter", width: 1.65)
        ]),
        KeyboardRow(id: 3, keys: [
            KeyboardKey("LeftShift", displayText: "Shift", width: 1.9),
            KeyboardKey("Z"),
            KeyboardKey("X"),
            KeyboardKey("C"),
            KeyboardKey("V"),
            KeyboardKey("B"),
            KeyboardKey("N"),
            KeyboardKey("M"),
            KeyboardKey(","),
            KeyboardKey("."),
            KeyboardKey("/"),
            KeyboardKey("RightShift", displayText: "Shift", width: 1.9)
        ]),
        KeyboardRow(id: 4, keys: [
            KeyboardKey("LeftControl", displayText: "Ctrl", width: 1.25),
            KeyboardKey("LeftCommand", displayText: "Cmd", width: 1.25),
            KeyboardKey("LeftAlt", displayText: "Alt", width: 1.25),
            KeyboardKey("Space", displayText: "Spacebar", width: 6.1),
            KeyboardKey("RightAlt", displayText: "Alt", width: 1.25),
            KeyboardKey("RightCommand", displayText: "Cmd", width: 1.25),
            KeyboardKey("Menu", width: 1.25),
            KeyboardKey("RightControl", displayText: "Ctrl", width: 1.25)
        ])
    ]
}
