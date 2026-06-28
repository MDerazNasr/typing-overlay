import SwiftUI

struct OverlayTheme {
    static let `default` = OverlayTheme()

    let keyFontName = "JetBrains Mono"
    let overlayWidth: CGFloat = 620
    let overlayPadding: CGFloat = 8
    let keyHeight: CGFloat = 30
    let keySpacing: CGFloat = 2
    let rowSpacing: CGFloat = 2
    let keyCornerRadius: CGFloat = 4
    let overlayCornerRadius: CGFloat = 8
    let keyOpacity: Double = 0.84
    let activeKeyOpacity: Double = 1.0
    let fingerZoneOpacity: Double = 0.93
    let overlayOpacity: Double = 0.74
    let labelFontSize: CGFloat = 11
    let fingerLabelFontSize: CGFloat = 12
    let activeKeyScale: CGFloat = 1.05
}
