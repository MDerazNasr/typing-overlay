import SwiftUI

struct KeyboardVisualizerView: View {
    let layout: any KeyboardLayoutProviding
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme

    var body: some View {
        VStack(spacing: theme.rowSpacing) {
            ForEach(layout.rows) { row in
                KeyboardRowView(row: row, mapping: mapping, theme: theme)
            }
        }
    }
}

struct KeyboardVisualizerView_Previews: PreviewProvider {
    static var previews: some View {
        KeyboardVisualizerView(
            layout: QwertyCompactLayout(),
            mapping: StandardQwertyFingerMapping(),
            theme: .default
        )
        .padding()
    }
}
