import SwiftUI

struct KeyboardRowView: View {
    let row: KeyboardRow
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme

    var body: some View {
        HStack(spacing: theme.keySpacing) {
            ForEach(row.keys) { key in
                KeycapView(
                    key: key,
                    assignment: mapping.assignment(for: key.identity),
                    theme: theme
                )
            }
        }
    }
}

struct KeyboardRowView_Previews: PreviewProvider {
    static var previews: some View {
        KeyboardRowView(
            row: QwertyCompactLayout().rows[1],
            mapping: StandardQwertyFingerMapping(),
            theme: .default
        )
        .padding()
    }
}
