import SwiftUI

struct FingerLabelView: View {
    let displayText: String?
    let assignment: FingerAssignment?
    let theme: OverlayTheme
    let palette: FingerColorPalette

    init(
        displayText: String?,
        assignment: FingerAssignment?,
        theme: OverlayTheme = .default,
        palette: FingerColorPalette = .standard
    ) {
        self.displayText = displayText
        self.assignment = assignment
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
            .opacity(assignment == nil ? 0 : 1)
    }

    private var labelText: String {
        guard let displayText, let assignment else {
            return " "
        }

        return "\(displayText) -> \(assignment.finger.displayName)"
    }

    private var labelColor: Color {
        guard let assignment else {
            return .clear
        }

        return palette.color(for: assignment.finger).opacity(0.95)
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
