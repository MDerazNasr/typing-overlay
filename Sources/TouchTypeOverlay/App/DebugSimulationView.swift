import SwiftUI

struct DebugSimulationView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        VStack(spacing: 10) {
            OverlayRootView(appState: appState)

            HStack(spacing: 8) {
                Button("T") {
                    appState.setActiveKey(KeyIdentity("T"))
                }

                Button("K") {
                    appState.setActiveKey(KeyIdentity("K"))
                }

                Button("Space") {
                    appState.setActiveKey(KeyIdentity("Space"), displayText: "Space")
                }

                Button("Clear") {
                    appState.clearActiveKey()
                }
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
