import SwiftUI

struct KeycapView: View {
    let key: KeyboardKey
    let assignment: FingerAssignment
    let theme: OverlayTheme
    let palette: FingerColorPalette

    init(
        key: KeyboardKey,
        assignment: FingerAssignment,
        theme: OverlayTheme = .default,
        palette: FingerColorPalette = .standard
    ) {
        self.key = key
        self.assignment = assignment
        self.theme = theme
        self.palette = palette
    }

    var body: some View {
        Text(key.displayText)
            .font(.system(size: theme.labelFontSize, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.7)
            .frame(width: theme.keyBaseWidth * key.width, height: theme.keyHeight)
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
