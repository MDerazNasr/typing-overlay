import SwiftUI

struct KeycapView: View {
    let key: KeyboardKey
    let assignment: FingerAssignment
    let theme: OverlayTheme
    let palette: FingerColorPalette
    let width: CGFloat
    let isActive: Bool
    let isInActiveFingerZone: Bool
    let onSelect: ((KeyboardKey) -> Void)?

    init(
        key: KeyboardKey,
        assignment: FingerAssignment,
        theme: OverlayTheme = .default,
        palette: FingerColorPalette = .standard,
        width: CGFloat? = nil,
        isActive: Bool = false,
        isInActiveFingerZone: Bool = false,
        onSelect: ((KeyboardKey) -> Void)? = nil
    ) {
        self.key = key
        self.assignment = assignment
        self.theme = theme
        self.palette = palette
        self.width = width ?? 34 * key.width
        self.isActive = isActive
        self.isInActiveFingerZone = isInActiveFingerZone
        self.onSelect = onSelect
    }

    var body: some View {
        Button {
            onSelect?(key)
        } label: {
            Text(key.displayText)
                .font(.custom(theme.keyFontName, size: theme.labelFontSize).weight(.semibold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
                .frame(width: width, height: theme.keyHeight)
                .background(
                    RoundedRectangle(cornerRadius: theme.keyCornerRadius, style: .continuous)
                        .fill(palette.color(for: assignment.finger).opacity(keyOpacity))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: theme.keyCornerRadius, style: .continuous)
                        .stroke(.white.opacity(isActive ? 0.88 : 0.18), lineWidth: isActive ? 2 : 1)
                )
                .scaleEffect(isActive ? theme.activeKeyScale : 1)
                .shadow(color: .black.opacity(isActive ? 0.35 : 0), radius: 6, y: 2)
        }
        .buttonStyle(.plain)
        .disabled(onSelect == nil)
    }

    private var keyOpacity: Double {
        if isActive {
            return theme.activeKeyOpacity
        }

        if isInActiveFingerZone {
            return theme.fingerZoneOpacity
        }

        return theme.keyOpacity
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
