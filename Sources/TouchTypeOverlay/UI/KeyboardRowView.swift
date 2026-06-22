import SwiftUI

struct KeyboardRowView: View {
    let row: KeyboardRow
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme

    var body: some View {
        GeometryReader { proxy in
            let availableWidth = proxy.size.width - theme.keySpacing * CGFloat(max(row.keys.count - 1, 0))
            let unitWidth = availableWidth / row.totalKeyWidth

            HStack(spacing: theme.keySpacing) {
                ForEach(row.keys) { key in
                    KeycapView(
                        key: key,
                        assignment: mapping.assignment(for: key.identity),
                        theme: theme,
                        width: unitWidth * key.width
                    )
                }
            }
        }
        .frame(height: theme.keyHeight)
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
