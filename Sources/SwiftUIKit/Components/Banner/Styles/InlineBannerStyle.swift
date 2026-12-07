import SwiftUI

public struct InlineBannerStyle: BannerStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        let feedback = configuration.intent.feedback(in: theme.colors)

        return HStack(spacing: theme.spacing.stack.regular) {
            configuration.icon
                .font(.system(size: theme.sizing.app.icon))
                .foregroundStyle(theme.colors.icon.onPrimary)
            configuration.message
                .font(theme.typography.app.body.font)
            Spacer(minLength: 0)
            configuration.action
        }
        .padding(theme.spacing.inset.regular)
        .background(feedback.surface)
        .foregroundStyle(feedback.onSurface)
        .cornerRadius(theme.radius.control)
        .opacity(configuration.isVisible ? 1 : 0)
        .animation(theme.motion.standard, value: configuration.isVisible)
    }
}

public struct PillBannerStyle: BannerStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        let feedback = configuration.intent.feedback(in: theme.colors)

        return HStack(spacing: theme.spacing.stack.tight) {
            configuration.icon
                .font(.system(size: theme.sizing.app.icon))
                .foregroundStyle(theme.colors.icon.onPrimary)
            configuration.message
                .font(theme.typography.app.label.font)
            configuration.action
        }
        .padding(.horizontal, theme.spacing.inset.regular)
        .padding(.vertical, theme.spacing.inset.compact)
        .background(feedback.surface)
        .foregroundStyle(feedback.onSurface)
        .cornerRadius(theme.radius.pill)
        .opacity(configuration.isVisible ? 1 : 0)
        .animation(theme.motion.subtle, value: configuration.isVisible)
    }
}

public extension BannerStyle where Self == InlineBannerStyle {
    static var inline: InlineBannerStyle { .init() }
}

public extension BannerStyle where Self == PillBannerStyle {
    static var pill: PillBannerStyle { .init() }
}
