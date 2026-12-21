import SwiftUI

/// An old book: a warm reading theme of tan pages, walnut leather and book-cloth blue.
///
/// Light mode is a sun-browned page with dark brown ink. Dark mode is the same book by
/// lamplight: coffee-brown boards with amber text, so the screen stays warm and low in blue.
/// All text is serif, and surfaces carry the paper texture.
public struct SepiaTheme: Theme {
    private static let semanticColors = ThemeFactory(primitives: .standard).colors(palette: .sepia, texture: .paper)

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
        factory.typography(scale: scale, actionWeight: .semibold, design: .serif)
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale, control: 6, surface: 10) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}

// MARK: - Pigments

extension ThemePalette {
    /// The pigments behind `SepiaTheme`, in light and dark mode.
    static let sepia = ThemePalette(
        light: Pigments(
            primary: RGB(0.34, 0.20, 0.11),
            onPrimary: RGB(0.98, 0.94, 0.86),
            primaryContainer: RGB(0.88, 0.79, 0.66),
            primarySubtle: RGB(0.92, 0.855, 0.74),
            secondary: RGB(0.15, 0.24, 0.40),
            onSecondary: RGB(0.96, 0.94, 0.88),
            secondaryContainer: RGB(0.82, 0.84, 0.83),
            accent: RGB(0.05, 0.33, 0.33),
            accentContainer: RGB(0.78, 0.87, 0.82),
            background: RGB(0.945, 0.895, 0.79),
            surface: RGB(0.975, 0.94, 0.86),
            surfaceVariant: RGB(0.915, 0.86, 0.75),
            surfaceContainer: RGB(0.89, 0.835, 0.72),
            surfaceContainerHigh: RGB(0.85, 0.79, 0.67),
            ink: RGB(0.20, 0.13, 0.08),
            inkMuted: RGB(0.40, 0.30, 0.21),
            success: RGB(0.21, 0.35, 0.10),
            successContainer: RGB(0.85, 0.87, 0.68),
            error: RGB(0.62, 0.13, 0.08),
            onError: RGB(0.99, 0.94, 0.88),
            errorContainer: RGB(0.96, 0.82, 0.75),
            warning: RGB(0.52, 0.28, 0.02),
            warningContainer: RGB(0.96, 0.84, 0.60),
            outline: RGB(0.56, 0.47, 0.36),
            outlineVariant: RGB(0.83, 0.77, 0.65),
            shadow: RGB(0.25, 0.16, 0.08)
        ),
        dark: Pigments(
            primary: RGB(0.87, 0.69, 0.47),
            onPrimary: RGB(0.14, 0.08, 0.03),
            primaryContainer: RGB(0.30, 0.21, 0.12),
            primarySubtle: RGB(0.22, 0.16, 0.10),
            secondary: RGB(0.68, 0.78, 0.92),
            onSecondary: RGB(0.06, 0.10, 0.18),
            secondaryContainer: RGB(0.15, 0.20, 0.28),
            accent: RGB(0.52, 0.80, 0.74),
            accentContainer: RGB(0.08, 0.22, 0.20),
            background: RGB(0.105, 0.08, 0.06),
            surface: RGB(0.15, 0.115, 0.085),
            surfaceVariant: RGB(0.19, 0.15, 0.11),
            surfaceContainer: RGB(0.25, 0.20, 0.15),
            surfaceContainerHigh: RGB(0.29, 0.235, 0.18),
            ink: RGB(0.90, 0.80, 0.64),
            inkMuted: RGB(0.70, 0.60, 0.46),
            success: RGB(0.68, 0.80, 0.46),
            successContainer: RGB(0.16, 0.22, 0.07),
            error: RGB(0.95, 0.62, 0.54),
            onError: RGB(0.20, 0.04, 0.02),
            errorContainer: RGB(0.33, 0.13, 0.10),
            warning: RGB(0.93, 0.70, 0.38),
            warningContainer: RGB(0.29, 0.18, 0.04),
            outline: RGB(0.50, 0.42, 0.32),
            outlineVariant: RGB(0.27, 0.21, 0.15),
            shadow: RGB(0.00, 0.00, 0.00)
        )
    )
}
