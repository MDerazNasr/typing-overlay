import CoreGraphics
import Foundation

enum Hand: String {
    case left = "Left"
    case right = "Right"
}

enum Finger: String, CaseIterable {
    case leftPinky = "Left pinky"
    case leftRing = "Left ring"
    case leftMiddle = "Left middle"
    case leftIndex = "Left index"
    case thumbs = "Thumb"
    case rightIndex = "Right index"
    case rightMiddle = "Right middle"
    case rightRing = "Right ring"
    case rightPinky = "Right pinky"

    var hand: Hand? {
        switch self {
        case .leftPinky, .leftRing, .leftMiddle, .leftIndex:
            return .left
        case .rightIndex, .rightMiddle, .rightRing, .rightPinky:
            return .right
        case .thumbs:
            return nil
        }
    }

    var shortName: String {
        switch self {
        case .leftPinky: return "LP"
        case .leftRing: return "LR"
        case .leftMiddle: return "LM"
        case .leftIndex: return "LI"
        case .thumbs: return "TH"
        case .rightIndex: return "RI"
        case .rightMiddle: return "RM"
        case .rightRing: return "RR"
        case .rightPinky: return "RP"
        }
    }
}

struct KeyInfo: Equatable {
    let keyCode: CGKeyCode
    let label: String
    let finger: Finger
}

struct KeyDefinition: Identifiable, Equatable {
    let id: CGKeyCode
    let keyCode: CGKeyCode
    let label: String
    let finger: Finger
    let width: Double

    init(_ keyCode: CGKeyCode, _ label: String, _ finger: Finger, width: Double = 1.0) {
        self.id = keyCode
        self.keyCode = keyCode
        self.label = label
        self.finger = finger
        self.width = width
    }
}

enum KeyboardLayout {
    static let rows: [[KeyDefinition]] = [
        [
            KeyDefinition(50, "`", .leftPinky),
            KeyDefinition(18, "1", .leftPinky),
            KeyDefinition(19, "2", .leftRing),
            KeyDefinition(20, "3", .leftMiddle),
            KeyDefinition(21, "4", .leftIndex),
            KeyDefinition(23, "5", .leftIndex),
            KeyDefinition(22, "6", .rightIndex),
            KeyDefinition(26, "7", .rightIndex),
            KeyDefinition(28, "8", .rightMiddle),
            KeyDefinition(25, "9", .rightRing),
            KeyDefinition(29, "0", .rightPinky),
            KeyDefinition(27, "-", .rightPinky),
            KeyDefinition(24, "=", .rightPinky),
            KeyDefinition(51, "delete", .rightPinky, width: 1.7)
        ],
        [
            KeyDefinition(48, "tab", .leftPinky, width: 1.45),
            KeyDefinition(12, "Q", .leftPinky),
            KeyDefinition(13, "W", .leftRing),
            KeyDefinition(14, "E", .leftMiddle),
            KeyDefinition(15, "R", .leftIndex),
            KeyDefinition(17, "T", .leftIndex),
            KeyDefinition(16, "Y", .rightIndex),
            KeyDefinition(32, "U", .rightIndex),
            KeyDefinition(34, "I", .rightMiddle),
            KeyDefinition(31, "O", .rightRing),
            KeyDefinition(35, "P", .rightPinky),
            KeyDefinition(33, "[", .rightPinky),
            KeyDefinition(30, "]", .rightPinky),
            KeyDefinition(42, "\\", .rightPinky, width: 1.25)
        ],
        [
            KeyDefinition(57, "caps", .leftPinky, width: 1.65),
            KeyDefinition(0, "A", .leftPinky),
            KeyDefinition(1, "S", .leftRing),
            KeyDefinition(2, "D", .leftMiddle),
            KeyDefinition(3, "F", .leftIndex),
            KeyDefinition(5, "G", .leftIndex),
            KeyDefinition(4, "H", .rightIndex),
            KeyDefinition(38, "J", .rightIndex),
            KeyDefinition(40, "K", .rightMiddle),
            KeyDefinition(37, "L", .rightRing),
            KeyDefinition(41, ";", .rightPinky),
            KeyDefinition(39, "'", .rightPinky),
            KeyDefinition(36, "return", .rightPinky, width: 1.85)
        ],
        [
            KeyDefinition(56, "shift", .leftPinky, width: 2.15),
            KeyDefinition(6, "Z", .leftPinky),
            KeyDefinition(7, "X", .leftRing),
            KeyDefinition(8, "C", .leftMiddle),
            KeyDefinition(9, "V", .leftIndex),
            KeyDefinition(11, "B", .leftIndex),
            KeyDefinition(45, "N", .rightIndex),
            KeyDefinition(46, "M", .rightIndex),
            KeyDefinition(43, ",", .rightMiddle),
            KeyDefinition(47, ".", .rightRing),
            KeyDefinition(44, "/", .rightPinky),
            KeyDefinition(60, "shift", .rightPinky, width: 2.15)
        ],
        [
            KeyDefinition(59, "ctrl", .leftPinky, width: 1.2),
            KeyDefinition(58, "opt", .leftPinky, width: 1.2),
            KeyDefinition(55, "cmd", .leftPinky, width: 1.35),
            KeyDefinition(49, "space", .thumbs, width: 5.8),
            KeyDefinition(54, "cmd", .rightPinky, width: 1.35),
            KeyDefinition(61, "opt", .rightPinky, width: 1.2),
            KeyDefinition(62, "ctrl", .rightPinky, width: 1.2)
        ]
    ]

    static let definitionsByCode: [CGKeyCode: KeyDefinition] = {
        Dictionary(uniqueKeysWithValues: rows.flatMap { $0 }.map { ($0.keyCode, $0) })
    }()

    static func keyInfo(for keyCode: CGKeyCode) -> KeyInfo? {
        guard let definition = definitionsByCode[keyCode] else {
            return nil
        }

        return KeyInfo(keyCode: keyCode, label: definition.label, finger: definition.finger)
    }
}
