import SwiftUI

struct OverlayTheme {
    static let `default` = OverlayTheme()

    let keyFontName = "JetBrains Mono"
    let overlayBaseSize = CGSize(width: 340, height: 124)
    let overlayWidth: CGFloat = 318
    let overlayPadding: CGFloat = 4
    let keyHeight: CGFloat = 15
    let keySpacing: CGFloat = 1
    let rowSpacing: CGFloat = 1
    let keyCornerRadius: CGFloat = 2
    let overlayCornerRadius: CGFloat = 6
    let keyOpacity: Double = 1.0
    let activeKeyOpacity: Double = 1.0
    let fingerZoneOpacity: Double = 1.0
    let overlayOpacity: Double = 1.0
    let inactiveOverlayOpacity: Double = 0.0
    let fadeInDuration: Double = 0.14
    let fadeOutDuration: Double = 0.32
    let labelFontSize: CGFloat = 6
    let fingerLabelFontSize: CGFloat = 15
    let fingerLabelHeight: CGFloat = 30
    let activeKeyScale: CGFloat = 1.02
}
