struct KeyCodeTranslator: KeyCodeTranslating {
    private let keyIdentitiesByCode: [UInt16: KeyIdentity]

    init() {
        keyIdentitiesByCode = Self.usQwertyKeyIdentitiesByCode
    }

    func keyIdentity(for keyCode: UInt16) -> KeyIdentity? {
        keyIdentitiesByCode[keyCode]
    }

    // macOS virtual key codes for a US QWERTY keyboard layout. Other layouts can
    // produce different physical-to-character expectations and need their own translator.
    private static let usQwertyKeyIdentitiesByCode: [UInt16: KeyIdentity] = [
        0: KeyIdentity("A"),
        1: KeyIdentity("S"),
        2: KeyIdentity("D"),
        3: KeyIdentity("F"),
        4: KeyIdentity("H"),
        5: KeyIdentity("G"),
        6: KeyIdentity("Z"),
        7: KeyIdentity("X"),
        8: KeyIdentity("C"),
        9: KeyIdentity("V"),
        11: KeyIdentity("B"),
        12: KeyIdentity("Q"),
        13: KeyIdentity("W"),
        14: KeyIdentity("E"),
        15: KeyIdentity("R"),
        16: KeyIdentity("Y"),
        17: KeyIdentity("T"),
        18: KeyIdentity("1"),
        19: KeyIdentity("2"),
        20: KeyIdentity("3"),
        21: KeyIdentity("4"),
        22: KeyIdentity("6"),
        23: KeyIdentity("5"),
        24: KeyIdentity("="),
        25: KeyIdentity("9"),
        26: KeyIdentity("7"),
        27: KeyIdentity("-"),
        28: KeyIdentity("8"),
        29: KeyIdentity("0"),
        30: KeyIdentity("]"),
        31: KeyIdentity("O"),
        32: KeyIdentity("U"),
        33: KeyIdentity("["),
        34: KeyIdentity("I"),
        35: KeyIdentity("P"),
        36: KeyIdentity("Return"),
        37: KeyIdentity("L"),
        38: KeyIdentity("J"),
        39: KeyIdentity("'"),
        40: KeyIdentity("K"),
        41: KeyIdentity(";"),
        42: KeyIdentity("\\"),
        43: KeyIdentity(","),
        44: KeyIdentity("/"),
        45: KeyIdentity("N"),
        46: KeyIdentity("M"),
        47: KeyIdentity("."),
        48: KeyIdentity("Tab"),
        49: KeyIdentity("Space"),
        50: KeyIdentity("`"),
        51: KeyIdentity("Delete"),
        54: KeyIdentity("RightCommand"),
        55: KeyIdentity("LeftCommand"),
        56: KeyIdentity("LeftShift"),
        57: KeyIdentity("CapsLock"),
        58: KeyIdentity("LeftAlt"),
        59: KeyIdentity("LeftControl"),
        60: KeyIdentity("RightShift"),
        61: KeyIdentity("RightAlt"),
        62: KeyIdentity("RightControl"),
        63: KeyIdentity("Fn"),
        123: KeyIdentity("LeftArrow"),
        124: KeyIdentity("RightArrow"),
        125: KeyIdentity("DownArrow"),
        126: KeyIdentity("UpArrow")
    ]
}
