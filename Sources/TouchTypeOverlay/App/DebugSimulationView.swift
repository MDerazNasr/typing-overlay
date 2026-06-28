import SwiftUI

struct DebugSimulationView: View {
    @ObservedObject var appState: AppState
    private let layout = QwertyCompactLayout()

    var body: some View {
        VStack(spacing: 8) {
            OverlayRootView(appState: appState)

            VStack(spacing: 4) {
                ForEach(layout.rows) { row in
                    HStack(spacing: 4) {
                        ForEach(row.keys) { key in
                            Button(key.displayText) {
                                appState.setActiveKey(key.identity, displayText: key.displayText)
                            }
                            .frame(minWidth: 28 * key.width)
                        }
                    }
                }
            }
            .buttonStyle(.bordered)

            Button("Clear") {
                appState.clearActiveKey()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

struct DebugSimulationView_Previews: PreviewProvider {
    static var previews: some View {
        DebugSimulationView(appState: AppState())
    }
}
