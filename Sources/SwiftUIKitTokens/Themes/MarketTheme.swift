import SwiftUI

/// A market stall: a bright, high-energy theme for kitchens and food.
///
/// Light mode is a clean white counter with basil green, tomato, aubergine and saffron.
/// Dark mode keeps the produce vivid on a warm charcoal. Headings are rounded, actions are
/// heavy, and corners are generous, so controls read as big friendly targets.
public struct MarketTheme: Theme {
    private static let semanticColors = ThemeFactory(primitives: .standard).colors(palette: .market, texture: .none)

    private let factory = ThemeFactory(primitives: .standard)
    private let scale: any Scale

    public init(scale: any Scale = BalancedScale()) {
        self.scale = scale
    }

    // Built once: the colours do not depend on the scale, and two reads compare equal.
    public var colors: any SemanticColors { Self.semanticColors }
    public var spacing: any SemanticSpacing { factory.spacing(scale: scale) }
    public var sizing: any SemanticSizing { factory.sizing(scale: scale) }
    public var typography: any SemanticTypography {
        factory.typography(scale: scale, actionWeight: .heavy, headingDesign: .rounded, bodyDesign: .default, interfaceDesign: .default)
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale, control: 14, surface: 20) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}

// MARK: - Pigments

extension ThemePalette {
    /// The pigments behind `MarketTheme`, in light and dark mode.
    static let market = ThemePalette(
        light: Pigments(
            primary: RGB(0.06, 0.44, 0.20),
            onPrimary: RGB(1.00, 1.00, 1.00),
            primaryContainer: RGB(0.80, 0.93, 0.80),
            primarySubtle: RGB(0.90, 0.97, 0.89),
            secondary: RGB(0.66, 0.17, 0.04),
            onSecondary: RGB(1.00, 0.97, 0.95),
            secondaryContainer: RGB(1.00, 0.87, 0.78),
            accent: RGB(0.40, 0.16, 0.52),
            accentContainer: RGB(0.93, 0.86, 0.97),
            background: RGB(0.995, 0.985, 0.965),
            surface: RGB(1.00, 1.00, 1.00),
            surfaceVariant: RGB(0.965, 0.95, 0.92),
            surfaceContainer: RGB(0.94, 0.925, 0.89),
            surfaceContainerHigh: RGB(0.91, 0.89, 0.85),
            ink: RGB(0.15, 0.10, 0.13),
            inkMuted: RGB(0.37, 0.31, 0.35),
            success: RGB(0.05, 0.40, 0.18),
            successContainer: RGB(0.82, 0.94, 0.80),
            error: RGB(0.72, 0.05, 0.27),
            onError: RGB(1.00, 0.96, 0.97),
            errorContainer: RGB(0.99, 0.87, 0.91),
            warning: RGB(0.50, 0.33, 0.00),
            warningContainer: RGB(1.00, 0.90, 0.50),
            outline: RGB(0.58, 0.53, 0.55),
            outlineVariant: RGB(0.87, 0.84, 0.82),
            shadow: RGB(0.25, 0.12, 0.10)
        ),
        dark: Pigments(
            primary: RGB(0.46, 0.86, 0.52),
            onPrimary: RGB(0.02, 0.13, 0.05),
            primaryContainer: RGB(0.10, 0.27, 0.14),
            primarySubtle: RGB(0.08, 0.19, 0.11),
            secondary: RGB(1.00, 0.64, 0.46),
            onSecondary: RGB(0.22, 0.06, 0.00),
            secondaryContainer: RGB(0.34, 0.15, 0.07),
            accent: RGB(0.85, 0.70, 0.98),
            accentContainer: RGB(0.24, 0.14, 0.32),
            background: RGB(0.085, 0.07, 0.085),
            surface: RGB(0.125, 0.105, 0.125),
            surfaceVariant: RGB(0.165, 0.14, 0.165),
            surfaceContainer: RGB(0.22, 0.19, 0.22),
            surfaceContainerHigh: RGB(0.26, 0.23, 0.26),
            ink: RGB(0.97, 0.95, 0.93),
            inkMuted: RGB(0.75, 0.70, 0.73),
            success: RGB(0.52, 0.88, 0.58),
            successContainer: RGB(0.08, 0.25, 0.12),
            error: RGB(1.00, 0.60, 0.72),
            onError: RGB(0.25, 0.02, 0.08),
            errorContainer: RGB(0.36, 0.08, 0.17),
            warning: RGB(1.00, 0.82, 0.36),
            warningContainer: RGB(0.30, 0.22, 0.03),
            outline: RGB(0.47, 0.42, 0.46),
            outlineVariant: RGB(0.26, 0.22, 0.26),
            shadow: RGB(0.00, 0.00, 0.00)
        )
    )
}
