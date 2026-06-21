import SwiftUI

struct FingerColorPalette {
    static let standard = FingerColorPalette()

    func color(for finger: Finger) -> Color {
        switch finger {
        case .leftPinky:
            return Color(red: 0.82, green: 0.23, blue: 0.31)
        case .leftRing:
            return Color(red: 0.88, green: 0.46, blue: 0.18)
        case .leftMiddle:
            return Color(red: 0.72, green: 0.58, blue: 0.14)
        case .leftIndex:
            return Color(red: 0.24, green: 0.62, blue: 0.35)
        case .rightIndex:
            return Color(red: 0.13, green: 0.60, blue: 0.62)
        case .rightMiddle:
            return Color(red: 0.28, green: 0.46, blue: 0.84)
        case .rightRing:
            return Color(red: 0.52, green: 0.36, blue: 0.80)
        case .rightPinky:
            return Color(red: 0.80, green: 0.30, blue: 0.62)
        case .thumb:
            return Color(red: 0.26, green: 0.48, blue: 0.78)
        case .unknown:
            return Color.gray
        }
    }
}
