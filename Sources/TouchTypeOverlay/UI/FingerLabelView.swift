import SwiftUI

struct FingerLabelView: View {
    let displayText: String?
    let assignment: FingerAssignment?
    let startingHandGuide: String?
    let theme: OverlayTheme
    let palette: FingerColorPalette

    init(
        displayText: String?,
        assignment: FingerAssignment?,
        startingHandGuide: String? = nil,
        theme: OverlayTheme = .default,
        palette: FingerColorPalette = .standard
    ) {
        self.displayText = displayText
        self.assignment = assignment
        self.startingHandGuide = startingHandGuide
        self.theme = theme
        self.palette = palette
    }

    var body: some View {
        Text(labelText)
            .font(.custom(theme.keyFontName, size: theme.fingerLabelFontSize).weight(.bold))
            .foregroundStyle(.white)
            .lineLimit(1)
            .minimumScaleFactor(0.65)
            .frame(maxWidth: .infinity, minHeight: theme.fingerLabelHeight)
            .background(
                RoundedRectangle(cornerRadius: theme.keyCornerRadius, style: .continuous)
                    .fill(labelColor)
            )
            .opacity(shouldShowLabel ? 1 : 0)
    }

    private var labelText: String {
        guard let displayText, let assignment else {
            return startingHandGuide ?? " "
        }

        return "\(displayText) -> \(assignment.finger.displayName)"
    }

    private var labelColor: Color {
        guard let assignment else {
            return .white.opacity(0.12)
        }

        return palette.color(for: assignment.finger).opacity(0.95)
    }

    private var shouldShowLabel: Bool {
        assignment != nil || startingHandGuide != nil
    }
}

struct FingerLabelView_Previews: PreviewProvider {
    static var previews: some View {
        FingerLabelView(
            displayText: "T",
            assignment: FingerAssignment(key: KeyIdentity("T"), finger: .leftIndex)
        )
        .padding()
    }
}
