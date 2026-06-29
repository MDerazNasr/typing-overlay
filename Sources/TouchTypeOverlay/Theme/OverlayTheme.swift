import SwiftUI

struct OverlayTheme {
    static let `default` = OverlayTheme()

    let keyFontName = "JetBrains Mono"
    let overlayWidth: CGFloat = 318
    let overlayPadding: CGFloat = 4
    let keyHeight: CGFloat = 15
    let keySpacing: CGFloat = 1
    let rowSpacing: CGFloat = 1
    let keyCornerRadius: CGFloat = 2
    let overlayCornerRadius: CGFloat = 6
    let keyOpacity: Double = 0.84
    let activeKeyOpacity: Double = 1.0
    let fingerZoneOpacity: Double = 0.93
    let overlayOpacity: Double = 0.74
    let inactiveOverlayOpacity: Double = 0.0
    let fadeInDuration: Double = 0.14
    let fadeOutDuration: Double = 0.32
    let labelFontSize: CGFloat = 6
    let fingerLabelFontSize: CGFloat = 7
    let activeKeyScale: CGFloat = 1.02
}
