import SwiftUI

public struct IconLeadingLabelStyle: LabelStyle {
    @Environment(\.theme) private var theme

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: theme.spacing.stack.tight) {
            configuration.icon
                .foregroundStyle(theme.colors.icon.primary)
            configuration.title
                .font(theme.typography.app.label.font)
                .foregroundStyle(theme.colors.text.primary)
        }
    }
}

public struct IconTrailingLabelStyle: LabelStyle {
    @Environment(\.theme) private var theme

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: theme.spacing.stack.tight) {
            configuration.title
                .font(theme.typography.app.label.font)
                .foregroundStyle(theme.colors.text.primary)
            configuration.icon
                .foregroundStyle(theme.colors.icon.secondary)
        }
    }
}

public struct StackedLabelStyle: LabelStyle {
    @Environment(\.theme) private var theme

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: theme.spacing.stack.tight) {
            configuration.icon
                .foregroundStyle(theme.colors.icon.primary)
            configuration.title
                .font(theme.typography.app.label.font)
                .foregroundStyle(theme.colors.text.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

public extension LabelStyle where Self == IconLeadingLabelStyle {
    static var iconLeading: IconLeadingLabelStyle { .init() }
}

public extension LabelStyle where Self == IconTrailingLabelStyle {
    static var iconTrailing: IconTrailingLabelStyle { .init() }
}

public extension LabelStyle where Self == StackedLabelStyle {
    static var stacked: StackedLabelStyle { .init() }
}
