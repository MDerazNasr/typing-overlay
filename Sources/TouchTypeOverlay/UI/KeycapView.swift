import SwiftUI

struct KeycapView: View {
    let key: KeyboardKey
    let assignment: FingerAssignment
    let theme: OverlayTheme
    let palette: FingerColorPalette
    let width: CGFloat

    init(
        key: KeyboardKey,
        assignment: FingerAssignment,
        theme: OverlayTheme = .default,
        palette: FingerColorPalette = .standard,
        width: CGFloat? = nil
    ) {
        self.key = key
        self.assignment = assignment
        self.theme = theme
        self.palette = palette
        self.width = width ?? 34 * key.width
    }

    var body: some View {
        Text(key.displayText)
            .font(.custom(theme.keyFontName, size: theme.labelFontSize).weight(.semibold))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.7)
            .frame(width: width, height: theme.keyHeight)
            .background(
                RoundedRectangle(cornerRadius: theme.keyCornerRadius, style: .continuous)
                    .fill(palette.color(for: assignment.finger).opacity(theme.keyOpacity))
            )
            .overlay(
                RoundedRectangle(cornerRadius: theme.keyCornerRadius, style: .continuous)
                    .stroke(.white.opacity(0.18), lineWidth: 1)
            )
    }
}

struct KeycapView_Previews: PreviewProvider {
    static var previews: some View {
        KeycapView(
            key: KeyboardKey("T"),
            assignment: FingerAssignment(key: KeyIdentity("T"), finger: .leftIndex)
        )
        .padding()
    }
}
