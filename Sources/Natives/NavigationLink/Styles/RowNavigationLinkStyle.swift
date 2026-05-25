import SwiftUI

public struct RowNavigationLinkStyle: DSNavigationLinkStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        NavigationLink {
            configuration.destination
        } label: {
            HStack(spacing: theme.spacing.stack.regular) {
                configuration.label
                    .font(theme.typography.app.body.font)
                    .foregroundStyle(theme.colors.text.primary)

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.icon.secondary)
            }
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minHeight: theme.sizing.app.controlHeight)
            .background(theme.colors.surface.primary)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .stroke(theme.colors.border.subtle, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

public extension DSNavigationLinkStyle where Self == RowNavigationLinkStyle {
    static var row: RowNavigationLinkStyle { .init() }
}
