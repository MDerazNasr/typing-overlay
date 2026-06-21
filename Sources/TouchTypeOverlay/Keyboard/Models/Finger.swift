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
}
