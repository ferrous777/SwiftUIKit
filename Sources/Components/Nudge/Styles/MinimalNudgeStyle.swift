import SwiftUI

// MARK: - MinimalNudgeStyle

public struct MinimalNudgeStyle: NudgeStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.app.label.font)
            .foregroundStyle(theme.colors.text.secondary)
            .padding(theme.spacing.inset.compact)
            .background(theme.colors.surface.secondary)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .stroke(theme.colors.border.subtle, lineWidth: 1)
            )
            .opacity(configuration.isPresented ? 1 : 0)
            .offset(offset(for: configuration.placement, distance: theme.spacing.stack.tight))
            .animation(theme.motion.subtle, value: configuration.isPresented)
            .allowsHitTesting(configuration.isPresented)
    }

    private func offset(for placement: NudgePlacement, distance: CGFloat) -> CGSize {
        switch placement {
        case .top:
            return CGSize(width: 0, height: -distance)
        case .bottom:
            return CGSize(width: 0, height: distance)
        case .leading:
            return CGSize(width: -distance, height: 0)
        case .trailing:
            return CGSize(width: distance, height: 0)
        }
    }
}

public struct FloatingNudgeStyle: NudgeStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(theme.typography.app.body.font)
            .foregroundStyle(theme.colors.text.onPrimary)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .background(theme.colors.overlay.primary)
            .clipShape(Capsule())
            .shadow(color: theme.colors.border.strong, radius: theme.elevation.overlay, y: 1)
            .opacity(configuration.isPresented ? 1 : 0)
            .offset(offset(for: configuration.placement, distance: theme.spacing.stack.regular))
            .animation(theme.motion.standard, value: configuration.isPresented)
            .allowsHitTesting(configuration.isPresented)
    }

    private func offset(for placement: NudgePlacement, distance: CGFloat) -> CGSize {
        switch placement {
        case .top:
            return CGSize(width: 0, height: -distance)
        case .bottom:
            return CGSize(width: 0, height: distance)
        case .leading:
            return CGSize(width: -distance, height: 0)
        case .trailing:
            return CGSize(width: distance, height: 0)
        }
    }
}

// MARK: - Dot-Syntax

public extension NudgeStyle where Self == MinimalNudgeStyle {
    static var minimal: MinimalNudgeStyle { .init() }
}

public extension NudgeStyle where Self == FloatingNudgeStyle {
    static var floating: FloatingNudgeStyle { .init() }
}
