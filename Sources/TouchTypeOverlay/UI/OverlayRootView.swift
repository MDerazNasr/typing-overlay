import SwiftUI

struct OverlayRootView: View {
    let layout: any KeyboardLayoutProviding
    let mapping: any FingerMappingProviding
    let theme: OverlayTheme

    init(
        layout: any KeyboardLayoutProviding = QwertyCompactLayout(),
        mapping: any FingerMappingProviding = StandardQwertyFingerMapping(),
        theme: OverlayTheme = .default
    ) {
        self.layout = layout
        self.mapping = mapping
        self.theme = theme
    }

    var body: some View {
        KeyboardVisualizerView(layout: layout, mapping: mapping, theme: theme)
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
        OverlayRootView()
            .frame(width: 760, height: 260)
            .background(Color(nsColor: .windowBackgroundColor))
    }
}
