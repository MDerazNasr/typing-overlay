import SwiftUI

struct FingerColorPalette {
    static let standard = FingerColorPalette()

    func color(for finger: Finger) -> Color {
        switch finger {
        case .leftPinky:
            return Color(red: 0.98, green: 0.15, blue: 0.24)
        case .leftRing:
            return Color(red: 1.00, green: 0.44, blue: 0.08)
        case .leftMiddle:
            return Color(red: 0.96, green: 0.74, blue: 0.04)
        case .leftIndex:
            return Color(red: 0.14, green: 0.78, blue: 0.30)
        case .rightIndex:
            return Color(red: 0.00, green: 0.78, blue: 0.80)
        case .rightMiddle:
            return Color(red: 0.18, green: 0.42, blue: 1.00)
        case .rightRing:
            return Color(red: 0.62, green: 0.28, blue: 1.00)
        case .rightPinky:
            return Color(red: 1.00, green: 0.22, blue: 0.70)
        case .thumb:
            return Color(red: 0.16, green: 0.46, blue: 0.98)
        case .unknown:
            return Color.gray
        }
    }
}
