struct QwertyCompactLayout: KeyboardLayoutProviding {
    let rows: [KeyboardRow] = [
        KeyboardRow(id: 0, keys: [
            KeyboardKey("`", displayText: "`\n~"),
            KeyboardKey("1", displayText: "1\n!"),
            KeyboardKey("2", displayText: "2\n@"),
            KeyboardKey("3", displayText: "3\n#"),
            KeyboardKey("4", displayText: "4\n$"),
            KeyboardKey("5", displayText: "5\n%"),
            KeyboardKey("6", displayText: "6\n^"),
            KeyboardKey("7", displayText: "7\n&"),
            KeyboardKey("8", displayText: "8\n*"),
            KeyboardKey("9", displayText: "9\n("),
            KeyboardKey("0", displayText: "0\n)"),
            KeyboardKey("-", displayText: "-\n_"),
            KeyboardKey("=", displayText: "=\n+"),
            KeyboardKey("Delete", width: 1.45)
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
            KeyboardKey("[", displayText: "[\n{"),
            KeyboardKey("]", displayText: "]\n}"),
            KeyboardKey("\\", displayText: "\\\n|")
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
            KeyboardKey(";", displayText: ";\n:"),
            KeyboardKey("'", displayText: "'\n\""),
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
            KeyboardKey(",", displayText: ",\n<"),
            KeyboardKey(".", displayText: ".\n>"),
            KeyboardKey("/", displayText: "/\n?"),
            KeyboardKey("RightShift", displayText: "Shift", width: 1.9)
        ]),
        KeyboardRow(id: 4, keys: [
            KeyboardKey("LeftControl", displayText: "Ctrl", width: 1.25),
            KeyboardKey("LeftAlt", displayText: "Alt", width: 1.25),
            KeyboardKey("Space", width: 7.6),
            KeyboardKey("RightAlt", displayText: "Alt", width: 1.25),
            KeyboardKey("RightControl", displayText: "Ctrl", width: 1.25)
        ])
    ]
}
