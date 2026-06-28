enum Finger: Equatable, Hashable, CaseIterable {
    case leftPinky
    case leftRing
    case leftMiddle
    case leftIndex
    case rightIndex
    case rightMiddle
    case rightRing
    case rightPinky
    case thumb
    case unknown

    var hand: Hand {
        switch self {
        case .leftPinky, .leftRing, .leftMiddle, .leftIndex:
            return .left
        case .rightIndex, .rightMiddle, .rightRing, .rightPinky:
            return .right
        case .thumb:
            return .none
        case .unknown:
            return .unknown
        }
    }

    var displayName: String {
        switch self {
        case .leftPinky:
            return "Left Pinky"
        case .leftRing:
            return "Left Ring"
        case .leftMiddle:
            return "Left Middle"
        case .leftIndex:
            return "Left Index"
        case .rightIndex:
            return "Right Index"
        case .rightMiddle:
            return "Right Middle"
        case .rightRing:
            return "Right Ring"
        case .rightPinky:
            return "Right Pinky"
        case .thumb:
            return "Thumb"
        case .unknown:
            return "Unknown"
        }
    }
}
