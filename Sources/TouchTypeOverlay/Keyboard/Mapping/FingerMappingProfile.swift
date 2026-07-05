enum FingerMappingProfile: CaseIterable, Equatable {
    case standard
    case arsenio

    var menuTitle: String {
        switch self {
        case .standard:
            return "Standard QWERTY"
        case .arsenio:
            return "Arsenio QWERTY"
        }
    }

    var startingHandGuide: String {
        switch self {
        case .standard:
            return "Start: ASDF / JKL; with thumbs on Space"
        case .arsenio:
            return "Start: A S E R / N I O with right thumb on Space"
        }
    }

    func makeMapping() -> any FingerMappingProviding {
        switch self {
        case .standard:
            return StandardQwertyFingerMapping()
        case .arsenio:
            return CustomFingerMapping(assignments: Self.arsenioAssignments)
        }
    }

    private static let arsenioAssignments: [String: Finger] = [
        "`": .leftPinky,
        "1": .leftPinky,
        "Q": .leftPinky,
        "A": .leftPinky,
        "Z": .leftPinky,
        "Tab": .leftPinky,
        "CapsLock": .leftPinky,
        "LeftShift": .leftPinky,
        "Fn": .leftPinky,
        "LeftControl": .leftPinky,
        "2": .leftRing,
        "W": .leftRing,
        "S": .leftRing,
        "X": .leftRing,
        "3": .leftMiddle,
        "E": .leftMiddle,
        "C": .leftMiddle,
        "4": .leftIndex,
        "5": .leftIndex,
        "R": .leftIndex,
        "T": .leftIndex,
        "D": .leftIndex,
        "F": .leftIndex,
        "G": .leftIndex,
        "V": .leftIndex,
        "B": .leftIndex,
        "6": .rightIndex,
        "7": .rightIndex,
        "Y": .rightIndex,
        "U": .rightIndex,
        "H": .rightIndex,
        "J": .rightIndex,
        "N": .rightIndex,
        "M": .rightIndex,
        "8": .rightMiddle,
        "I": .rightMiddle,
        "K": .rightMiddle,
        ",": .rightMiddle,
        "9": .rightRing,
        "O": .rightRing,
        "L": .rightRing,
        ".": .rightRing,
        "0": .rightPinky,
        "-": .rightPinky,
        "=": .rightPinky,
        "P": .rightPinky,
        "[": .rightPinky,
        "]": .rightPinky,
        ";": .rightPinky,
        "'": .rightPinky,
        "/": .rightPinky,
        "\\": .rightPinky,
        "RightShift": .rightPinky,
        "LeftArrow": .rightPinky,
        "DownArrow": .rightPinky,
        "UpArrow": .rightPinky,
        "RightArrow": .rightPinky,
        "Return": .rightPinky,
        "Delete": .rightPinky,
        "LeftAlt": .thumb,
        "LeftCommand": .thumb,
        "Space": .thumb,
        "RightCommand": .thumb,
        "RightAlt": .thumb
    ]
}
