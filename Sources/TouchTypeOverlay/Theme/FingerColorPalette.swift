import SwiftUI

struct FingerColorPalette {
    static let standard = FingerColorPalette()

    func color(for finger: Finger) -> Color {
        switch finger {
        case .leftPinky:
            return Color(red: 1.00, green: 0.05, blue: 0.12)
        case .leftRing:
            return Color(red: 1.00, green: 0.52, blue: 0.00)
        case .leftMiddle:
            return Color(red: 1.00, green: 0.88, blue: 0.00)
        case .leftIndex:
            return Color(red: 0.00, green: 0.90, blue: 0.22)
        case .rightIndex:
            return Color(red: 0.00, green: 0.92, blue: 0.95)
        case .rightMiddle:
            return Color(red: 0.04, green: 0.26, blue: 1.00)
        case .rightRing:
            return Color(red: 0.68, green: 0.12, blue: 1.00)
        case .rightPinky:
            return Color(red: 1.00, green: 0.00, blue: 0.78)
        case .thumb:
            return Color(red: 0.00, green: 0.52, blue: 1.00)
        case .unknown:
            return Color.gray
        }
    }
}
