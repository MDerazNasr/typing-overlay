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
        if let displayText, let assignment {
            Text("\(displayText) -> \(assignment.finger.displayName)")
                .font(.custom(theme.keyFontName, size: theme.fingerLabelFontSize).weight(.semibold))
                .foregroundStyle(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(
                    Capsule()
                        .fill(palette.color(for: assignment.finger).opacity(0.95))
                )
        }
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
