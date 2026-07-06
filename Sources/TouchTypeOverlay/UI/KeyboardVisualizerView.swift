import SwiftUI

struct KeyboardVisualizerView: View {
    let layout: any KeyboardLayoutProviding
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme
    let activeKey: KeyIdentity?
    let activeFinger: Finger?
    let activeAssignment: FingerAssignment?
    let onKeySelected: ((KeyboardKey) -> Void)?

    var body: some View {
        VStack(spacing: theme.rowSpacing) {
            ForEach(layout.rows) { row in
                KeyboardRowView(
                    row: row,
                    mapping: mapping,
                    theme: theme,
                    activeKey: activeKey,
                    activeFinger: activeFinger,
                    activeAssignment: activeAssignment,
                    onKeySelected: onKeySelected
                )
            }
        }
    }
}

struct KeyboardVisualizerView_Previews: PreviewProvider {
    static var previews: some View {
        KeyboardVisualizerView(
            layout: QwertyCompactLayout(),
            mapping: StandardQwertyFingerMapping(),
            theme: .default,
            activeKey: KeyIdentity("K"),
            activeFinger: .rightMiddle,
            activeAssignment: FingerAssignment(key: KeyIdentity("K"), finger: .rightMiddle),
            onKeySelected: nil
        )
        .padding()
    }
}
