import AppKit
import SwiftUI

@MainActor
final class TypingState: ObservableObject {
    @Published var currentKey: KeyInfo?
    @Published var permissionMessage: String?

    private var clearTask: Task<Void, Never>?

    func register(_ keyInfo: KeyInfo) {
        currentKey = keyInfo
        clearTask?.cancel()
        clearTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(900))
            await MainActor.run {
                guard !Task.isCancelled else {
                    return
                }
                self?.currentKey = nil
            }
        }
    }
}

struct OverlayView: View {
    @ObservedObject var typingState: TypingState

    var body: some View {
        VStack(spacing: 10) {
            statusLine

            VStack(spacing: 6) {
                ForEach(Array(KeyboardLayout.rows.enumerated()), id: \.offset) { _, row in
                    HStack(spacing: 6) {
                        ForEach(row) { key in
                            KeyCapView(
                                key: key,
                                isActive: typingState.currentKey?.keyCode == key.keyCode
                            )
                        }
                    }
                }
            }
            .padding(10)
            .background(.black.opacity(0.42), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .padding(14)
    }

    @ViewBuilder
    private var statusLine: some View {
        if let message = typingState.permissionMessage {
            Text(message)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(.red.opacity(0.82), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        } else if let key = typingState.currentKey {
            HStack(spacing: 8) {
                Text(key.label)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(minWidth: 44)

                Text(key.finger.rawValue)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 7)
            .background(fingerColor(key.finger).opacity(0.92), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        } else {
            Text("Touch typing guide")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.white.opacity(0.78))
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(.black.opacity(0.28), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
    }
}

private struct KeyCapView: View {
    let key: KeyDefinition
    let isActive: Bool

    var body: some View {
        VStack(spacing: 2) {
            Text(key.label)
                .font(.system(size: key.width > 1.4 ? 10 : 13, weight: .bold, design: .rounded))
                .lineLimit(1)
                .minimumScaleFactor(0.65)

            Text(key.finger.shortName)
                .font(.system(size: 8, weight: .semibold, design: .rounded))
                .opacity(0.82)
        }
        .foregroundStyle(.white)
        .frame(width: 38 * key.width, height: 34)
        .background(
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(fingerColor(key.finger).opacity(isActive ? 0.98 : 0.62))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .stroke(.white.opacity(isActive ? 0.96 : 0.18), lineWidth: isActive ? 2 : 1)
        )
        .shadow(color: .black.opacity(isActive ? 0.35 : 0), radius: 8, y: 3)
        .scaleEffect(isActive ? 1.08 : 1.0)
        .animation(.spring(response: 0.18, dampingFraction: 0.78), value: isActive)
    }
}

func fingerColor(_ finger: Finger) -> Color {
    switch finger {
    case .leftPinky: return Color(red: 0.83, green: 0.22, blue: 0.31)
    case .leftRing: return Color(red: 0.89, green: 0.47, blue: 0.16)
    case .leftMiddle: return Color(red: 0.72, green: 0.58, blue: 0.10)
    case .leftIndex: return Color(red: 0.23, green: 0.60, blue: 0.34)
    case .thumbs: return Color(red: 0.23, green: 0.50, blue: 0.80)
    case .rightIndex: return Color(red: 0.12, green: 0.62, blue: 0.63)
    case .rightMiddle: return Color(red: 0.28, green: 0.45, blue: 0.86)
    case .rightRing: return Color(red: 0.55, green: 0.36, blue: 0.82)
    case .rightPinky: return Color(red: 0.79, green: 0.27, blue: 0.62)
    }
}
