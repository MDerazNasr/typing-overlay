import SwiftUI

struct KeyboardRowView: View {
    let row: KeyboardRow
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme
    let activeKey: KeyIdentity?
    let activeFinger: Finger?
    let activeAssignment: FingerAssignment?
    let onKeySelected: ((KeyboardKey) -> Void)?

    var body: some View {
        GeometryReader { proxy in
            let availableWidth = proxy.size.width - theme.keySpacing * CGFloat(max(row.keys.count - 1, 0))
            let unitWidth = availableWidth / row.totalKeyWidth

            HStack(spacing: theme.keySpacing) {
                ForEach(displaySegments(for: row.keys)) { segment in
                    switch segment {
                    case .key(let key):
                        keycap(for: key, width: unitWidth * key.width, height: theme.keyHeight)
                    case .arrowCluster(let left, let down, let up, let right):
                        arrowCluster(
                            left: left,
                            down: down,
                            up: up,
                            right: right,
                            unitWidth: unitWidth
                        )
                    }
                }
            }
        }
        .frame(height: theme.keyHeight)
    }

    @ViewBuilder
    private func keycap(for key: KeyboardKey, width: CGFloat, height: CGFloat) -> some View {
        let mappedAssignment = mapping.assignment(for: key.identity)
        let assignment = activeKey == key.identity ? activeAssignment ?? mappedAssignment : mappedAssignment

        KeycapView(
            key: key,
            assignment: assignment,
            theme: theme,
            width: width,
            height: height,
            isActive: activeKey == key.identity,
            isInActiveFingerZone: activeFinger == assignment.finger,
            onSelect: onKeySelected
        )
    }

    private func arrowCluster(
        left: KeyboardKey,
        down: KeyboardKey,
        up: KeyboardKey,
        right: KeyboardKey,
        unitWidth: CGFloat
    ) -> some View {
        let clusterWidth = unitWidth * (left.width + down.width + up.width + right.width)
        let arrowWidth = (clusterWidth - theme.keySpacing * 2) / 3
        let arrowHeight = (theme.keyHeight - theme.keySpacing) / 2

        return HStack(alignment: .bottom, spacing: theme.keySpacing) {
            keycap(for: left, width: arrowWidth, height: arrowHeight)

            VStack(spacing: theme.keySpacing) {
                keycap(for: up, width: arrowWidth, height: arrowHeight)
                keycap(for: down, width: arrowWidth, height: arrowHeight)
            }

            keycap(for: right, width: arrowWidth, height: arrowHeight)
        }
        .frame(width: clusterWidth)
    }

    private func displaySegments(for keys: [KeyboardKey]) -> [KeyboardRowSegment] {
        guard keys.suffix(4).map(\.identity) == [
            KeyIdentity("LeftArrow"),
            KeyIdentity("DownArrow"),
            KeyIdentity("UpArrow"),
            KeyIdentity("RightArrow")
        ] else {
            return keys.map { .key($0) }
        }

        let regularKeys = keys.dropLast(4).map { KeyboardRowSegment.key($0) }
        let arrows = Array(keys.suffix(4))
        return regularKeys + [
            .arrowCluster(left: arrows[0], down: arrows[1], up: arrows[2], right: arrows[3])
        ]
    }
}

private enum KeyboardRowSegment: Identifiable {
    case key(KeyboardKey)
    case arrowCluster(left: KeyboardKey, down: KeyboardKey, up: KeyboardKey, right: KeyboardKey)

    var id: String {
        switch self {
        case .key(let key):
            return key.identity.value
        case .arrowCluster:
            return "ArrowCluster"
        }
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
            activeAssignment: FingerAssignment(key: KeyIdentity("T"), finger: .leftIndex),
            onKeySelected: nil
        )
        .padding()
    }
}
