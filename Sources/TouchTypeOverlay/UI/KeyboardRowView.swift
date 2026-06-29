import SwiftUI

struct KeyboardRowView: View {
    let row: KeyboardRow
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme
    let activeKey: KeyIdentity?
    let activeFinger: Finger?
    let onKeySelected: ((KeyboardKey) -> Void)?

    var body: some View {
        GeometryReader { proxy in
            let availableWidth = proxy.size.width - theme.keySpacing * CGFloat(max(row.keys.count - 1, 0))
            let unitWidth = availableWidth / row.totalKeyWidth

            HStack(spacing: theme.keySpacing) {
                ForEach(row.keys) { key in
                    let assignment = mapping.assignment(for: key.identity)

                    KeycapView(
                        key: key,
                        assignment: assignment,
                        theme: theme,
                        width: unitWidth * key.width,
                        isActive: activeKey == key.identity,
                        isInActiveFingerZone: activeFinger == assignment.finger,
                        onSelect: onKeySelected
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
            theme: .default,
            activeKey: KeyIdentity("T"),
            activeFinger: .leftIndex,
            onKeySelected: nil
        )
        .padding()
    }
}
