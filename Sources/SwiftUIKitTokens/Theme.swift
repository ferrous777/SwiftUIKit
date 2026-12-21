import SwiftUI

// MARK: - Theme Protocol

public protocol Theme: Sendable {
    var colors: any SemanticColors { get }
    var spacing: any SemanticSpacing { get }
    var sizing: any SemanticSizing { get }
    var typography: any SemanticTypography { get }
    var radius: any SemanticRadius { get }
    var elevation: any SemanticElevation { get }
    var motion: any SemanticMotion { get }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var theme: any Theme = StandardTheme()
    @Entry var appScale: any Scale = BalancedScale()
}

public extension View {
    func theme(_ theme: any Theme) -> some View {
        environment(\.theme, theme)
    }

    func theme(_ theme: any Theme, scale: any Scale) -> some View {
        environment(\.theme, theme)
            .environment(\.appScale, scale)
            .controlSize(themePlatformControlSize(for: scale))
            .dynamicTypeSize(themePlatformDynamicTypeRange(for: scale))
    }

    func scale(_ scale: any Scale) -> some View {
        environment(\.appScale, scale)
            .controlSize(themePlatformControlSize(for: scale))
            .dynamicTypeSize(themePlatformDynamicTypeRange(for: scale))
    }
}

private func themePlatformControlSize(for scale: any Scale) -> ControlSize {
    switch scale.sizingScale {
    case ..<0.95:
        return .small
    case 1.1...:
        return .large
    default:
        return .regular
    }
}

private func themePlatformDynamicTypeRange(for scale: any Scale) -> ClosedRange<DynamicTypeSize> {
    switch scale.typographyScale {
    case ..<0.95:
        return .xSmall ... .xxLarge
    case 1.1...:
        return .small ... .accessibility5
    default:
        return .small ... .accessibility3
    }
}

// MARK: - Dot Syntax

public extension Theme where Self == StandardTheme {
    static var standard: StandardTheme { .init() }
}

public extension Theme where Self == PaperTheme {
    static var paper: PaperTheme { .init() }
}

public extension Theme where Self == ColorfulTheme {
    static var colorful: ColorfulTheme { .init() }
}

public extension Theme where Self == WashiTheme {
    static var washi: WashiTheme { .init() }

    /// An app's own look, from its brand colours. Plain surfaces and sans headings by default.
    static func brand(
        _ colors: BrandColors,
        headingDesign: Font.Design = .default,
        texture: SemanticTextureStyle = .none,
        scale: any Scale = BalancedScale()
    ) -> WashiTheme {
        WashiTheme(scale: scale, palette: WashiPalette(brand: colors), headingDesign: headingDesign, texture: texture)
    }
}

public extension Theme where Self == SumiTheme {
    /// Ink on night: cool rice paper by day, deep indigo after dark, serif reading text.
    static var sumi: SumiTheme { .init() }
}

public extension Theme where Self == SepiaTheme {
    /// An old book: tan pages, walnut leather and book-cloth blue, serif throughout.
    static var sepia: SepiaTheme { .init() }
}

public extension Theme where Self == FeltTheme {
    /// A card table: felt green, cream cards and brass, with rounded type.
    static var felt: FeltTheme { .init() }
}

public extension Theme where Self == MarketTheme {
    /// A market stall: bright white with basil, tomato, aubergine and saffron.
    static var market: MarketTheme { .init() }
}
