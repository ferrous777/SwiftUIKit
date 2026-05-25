import SwiftUI

// MARK: - MinimalToolTipStyle

public struct MinimalToolTipStyle: ToolTipStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        configuration.host
            .overlay(alignment: overlayAlignment(for: configuration.placement)) {
                configuration.label
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.primary)
                    .padding(theme.spacing.inset.compact)
                    .background(theme.colors.surface.secondary)
                    .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                            .stroke(theme.colors.border.subtle, lineWidth: 1)
                    )
                    .opacity(configuration.isVisible ? 1 : 0)
                    .offset(offset(for: configuration.placement, distance: theme.spacing.stack.tight))
                    .animation(theme.motion.subtle, value: configuration.isVisible)
                    .allowsHitTesting(configuration.isVisible)
            }
    }

    private func overlayAlignment(for placement: ToolTipPlacement) -> Alignment {
        switch placement {
        case .top:
            return .top
        case .bottom:
            return .bottom
        case .leading:
            return .leading
        case .trailing:
            return .trailing
        }
    }

    private func offset(for placement: ToolTipPlacement, distance: CGFloat) -> CGSize {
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

public struct BubbleToolTipStyle: ToolTipStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        configuration.host
            .overlay(alignment: overlayAlignment(for: configuration.placement)) {
                configuration.label
                    .font(theme.typography.app.body.font)
                    .foregroundStyle(theme.colors.text.onPrimary)
                    .padding(.horizontal, theme.spacing.inset.regular)
                    .padding(.vertical, theme.spacing.inset.compact)
                    .background(theme.colors.overlay.primary)
                    .clipShape(Capsule())
                    .shadow(color: theme.colors.border.strong, radius: theme.elevation.overlay, y: 1)
                    .opacity(configuration.isVisible ? 1 : 0)
                    .offset(offset(for: configuration.placement, distance: theme.spacing.stack.regular))
                    .animation(theme.motion.standard, value: configuration.isVisible)
                    .allowsHitTesting(configuration.isVisible)
            }
    }

    private func overlayAlignment(for placement: ToolTipPlacement) -> Alignment {
        switch placement {
        case .top:
            return .top
        case .bottom:
            return .bottom
        case .leading:
            return .leading
        case .trailing:
            return .trailing
        }
    }

    private func offset(for placement: ToolTipPlacement, distance: CGFloat) -> CGSize {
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

public extension ToolTipStyle where Self == MinimalToolTipStyle {
    static var minimal: MinimalToolTipStyle { .init() }
}

public extension ToolTipStyle where Self == BubbleToolTipStyle {
    static var bubble: BubbleToolTipStyle { .init() }
}
