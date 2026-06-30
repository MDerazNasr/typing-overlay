import SwiftUI

struct PermissionWarningView: View {
    static let title = "Keyboard permission needed"
    static let message = "TouchType Overlay detects physical key presses to highlight the guide. It does not read or store typed words."
    static let actionHint = "Use the menu bar item to open System Settings, enable Accessibility and Input Monitoring, then relaunch the app."

    var body: some View {
        VStack(spacing: 4) {
            Text(Self.title)
                .font(.system(size: 10, weight: .bold))
            Text(Self.message)
                .font(.system(size: 8, weight: .medium))
            Text(Self.actionHint)
                .font(.system(size: 8, weight: .regular))
        }
        .foregroundStyle(.white)
        .multilineTextAlignment(.center)
        .lineLimit(3)
        .frame(maxWidth: .infinity)
    }
}

struct PermissionWarningView_Previews: PreviewProvider {
    static var previews: some View {
        PermissionWarningView()
            .padding()
            .frame(width: 318)
            .background(Color.black)
    }
}
