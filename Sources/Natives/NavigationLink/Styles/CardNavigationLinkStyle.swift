import SwiftUI

@available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
public struct CardNavigationLinkStyle: DSNavigationLinkStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        NavigationLink {
            configuration.destination
        } label: {
            VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
                configuration.label
                    .font(theme.typography.app.body.font)
                    .foregroundStyle(theme.colors.text.primary)

                HStack {
                    Spacer(minLength: 0)
                    Image(systemName: "arrow.right.circle.fill")
                        .foregroundStyle(theme.colors.icon.primary)
                }
            }
            .padding(theme.spacing.inset.regular)
            .background(theme.colors.surface.secondary)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                    .stroke(theme.colors.border.subtle, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

public extension DSNavigationLinkStyle where Self == CardNavigationLinkStyle {
    static var card: CardNavigationLinkStyle { .init() }
}
