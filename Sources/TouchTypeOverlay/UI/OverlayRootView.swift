import SwiftUI

struct OverlayRootView: View {
    @ObservedObject var appState: AppState
    let layout: any KeyboardLayoutProviding
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme
    let onKeySelected: ((KeyboardKey) -> Void)?

    init(
        appState: AppState,
        layout: any KeyboardLayoutProviding = QwertyCompactLayout(),
        mapping: any FingerMappingProviding = StandardQwertyFingerMapping(),
        theme: OverlayTheme = .default,
        onKeySelected: ((KeyboardKey) -> Void)? = nil
    ) {
        self.appState = appState
        self.layout = layout
        self.mapping = mapping
        self.theme = theme
        self.onKeySelected = onKeySelected
    }

    var body: some View {
        VStack(spacing: theme.rowSpacing + 6) {
            if appState.permissionStatus == .denied {
                Text("Enable Accessibility permission for TouchType Overlay")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .frame(maxWidth: .infinity)
            }

            FingerLabelView(
                displayText: appState.lastDisplayText,
                assignment: appState.activeAssignment,
                theme: theme
            )

            KeyboardVisualizerView(
                layout: layout,
                mapping: mapping,
                theme: theme,
                activeKey: appState.activeKey,
                activeFinger: appState.activeFinger,
                onKeySelected: onKeySelected
            )
        }
        .padding(theme.overlayPadding)
        .frame(width: theme.overlayWidth)
        .background(
            RoundedRectangle(cornerRadius: theme.overlayCornerRadius, style: .continuous)
                .fill(.black.opacity(theme.overlayOpacity))
        )
        .opacity(shouldShowOverlay ? 1 : theme.inactiveOverlayOpacity)
        .animation(
            .easeOut(duration: shouldShowOverlay ? theme.fadeInDuration : theme.fadeOutDuration),
            value: shouldShowOverlay
        )
        .padding()
    }

    private var shouldShowOverlay: Bool {
        appState.isTypingActive || appState.permissionStatus == .denied
    }
}

struct OverlayRootView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            OverlayRootView(appState: previewState("T"))
                .previewDisplayName("T -> Left Index")
            OverlayRootView(appState: previewState("K"))
                .previewDisplayName("K -> Right Middle")
            OverlayRootView(appState: previewState("Space", displayText: "Space"))
                .previewDisplayName("Space -> Thumb")
        }
        .frame(width: 680, height: 240)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    @MainActor
    private static func previewState(_ key: String, displayText: String? = nil) -> AppState {
        let state = AppState()
        state.setActiveKey(KeyIdentity(key), displayText: displayText)
        return state
    }
}
