import SwiftUI

struct OverlayRootView: View {
    @ObservedObject var appState: AppState
    let layout: any KeyboardLayoutProviding
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme

    init(
        appState: AppState,
        layout: any KeyboardLayoutProviding = QwertyCompactLayout(),
        mapping: any FingerMappingProviding = StandardQwertyFingerMapping(),
        theme: OverlayTheme = .default
    ) {
        self.appState = appState
        self.layout = layout
        self.mapping = mapping
        self.theme = theme
    }

    var body: some View {
        KeyboardVisualizerView(
            layout: layout,
            mapping: mapping,
            theme: theme,
            activeKey: appState.activeKey,
            activeFinger: appState.activeFinger
        )
            .padding(theme.overlayPadding)
            .frame(width: theme.overlayWidth)
            .background(
                RoundedRectangle(cornerRadius: theme.overlayCornerRadius, style: .continuous)
                    .fill(.black.opacity(theme.overlayOpacity))
            )
            .padding()
    }
}

struct OverlayRootView_Previews: PreviewProvider {
    static var previews: some View {
        OverlayRootView(appState: previewState("T"))
            .frame(width: 680, height: 220)
            .background(Color(nsColor: .windowBackgroundColor))
    }

    @MainActor
    private static func previewState(_ key: String) -> AppState {
        let state = AppState()
        state.setActiveKey(KeyIdentity(key))
        return state
    }
}
