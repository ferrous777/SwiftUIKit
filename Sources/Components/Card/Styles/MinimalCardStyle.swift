import SwiftUI

public struct MinimalCardStyle: CardStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            configuration.header
            configuration.content
            configuration.footer
        }
        .padding(theme.spacing.inset.regular)
        .background(theme.colors.surface.primary)
        .cornerRadius(theme.radius.surface)
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

public struct ElevatedCardStyle: CardStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            configuration.header
            configuration.content
            configuration.footer
        }
        .padding(theme.spacing.inset.spacious)
        .background {
            OuterShadowRing(
                cornerRadius: theme.radius.surface,
                color: .black.opacity(0.08),
                blurRadius: theme.elevation.raised,
                yOffset: 2
            )
        }
        .background(theme.colors.surface.primary)
        .cornerRadius(theme.radius.surface)
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

public extension CardStyle where Self == MinimalCardStyle {
    static var minimal: MinimalCardStyle { .init() }
}

public extension CardStyle where Self == ElevatedCardStyle {
    static var elevated: ElevatedCardStyle { .init() }
}

private struct OuterShadowRing: View {
    let cornerRadius: CGFloat
    let color: Color
    let blurRadius: CGFloat
    let yOffset: CGFloat

    var body: some View {
        GeometryReader { proxy in
            let rect = CGRect(origin: .zero, size: proxy.size)
            let spread = max(blurRadius * 3, 12)

            Path { path in
                path.addRoundedRect(
                    in: rect.insetBy(dx: -spread, dy: -spread),
                    cornerSize: CGSize(width: cornerRadius + spread, height: cornerRadius + spread)
                )
                path.addRoundedRect(
                    in: rect,
                    cornerSize: CGSize(width: cornerRadius, height: cornerRadius)
                )
            }
            .fill(color, style: FillStyle(eoFill: true))
            .blur(radius: blurRadius)
            .offset(y: yOffset)
        }
        .allowsHitTesting(false)
    }
}
