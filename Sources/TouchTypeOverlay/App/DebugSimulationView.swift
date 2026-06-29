import SwiftUI

struct DebugSimulationView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        VStack(spacing: 8) {
            OverlayRootView(appState: appState) { key in
                appState.setActiveKey(key.identity, displayText: key.displayText)
            }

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
