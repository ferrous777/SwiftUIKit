import SwiftUI

/// How much room a paper card gives its content.
public enum CardDensity: Sendable, CaseIterable {
    case compact
    case regular
    case spacious

    func inset(in theme: any Theme) -> CGFloat {
        switch self {
        case .compact: theme.spacing.inset.compact
        case .regular: theme.spacing.inset.regular
        case .spacious: theme.spacing.inset.spacious
        }
    }
}

private struct PaperCardModifier: ViewModifier {
    @Environment(\.theme) private var theme
    let density: CardDensity
    let showsShadow: Bool

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
        content
            .padding(density.inset(in: theme))
            .background {
                shape
                    .fill(theme.colors.surface.primary)
                    .surfaceTexture(theme.colors.texture.surface, cornerRadius: theme.radius.surface)
                    .shadow(
                        color: showsShadow ? theme.colors.shadow.opacity(0.08) : .clear,
                        radius: showsShadow ? theme.elevation.raised : 0,
                        y: showsShadow ? 2 : 0
                    )
            }
            .overlay { shape.strokeBorder(theme.colors.border.subtle.opacity(0.7), lineWidth: 0.5) }
    }
}

public extension View {
    /// Draws the view on a sheet with the theme's surface texture, without needing a `Card`.
    func paperCard(density: CardDensity = .regular, showsShadow: Bool = true) -> some View {
        modifier(PaperCardModifier(density: density, showsShadow: showsShadow))
    }
}

/// A card cut from a sheet: the theme's surface texture, a hairline edge and an optional
/// soft shadow in the theme's shadow colour.
public struct PaperCardStyle: CardStyle {
    @Environment(\.theme) private var theme
    private let density: CardDensity
    private let showsShadow: Bool

    public init(density: CardDensity = .regular, showsShadow: Bool = true) {
        self.density = density
        self.showsShadow = showsShadow
    }

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            configuration.header
            configuration.content
            configuration.footer
        }
        .paperCard(density: density, showsShadow: showsShadow)
    }
}

public extension CardStyle where Self == PaperCardStyle {
    static var paper: PaperCardStyle { .init() }

    static func paper(density: CardDensity = .regular, showsShadow: Bool = true) -> PaperCardStyle {
        PaperCardStyle(density: density, showsShadow: showsShadow)
    }
}
