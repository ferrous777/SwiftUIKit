import SwiftUI

/// A card table: felt green, cream cards and brass.
///
/// Light mode is the table by day, pale baize with cream cards laid on it. Dark mode is the
/// table under a lamp: deep felt with cream lettering and brass that glows. Type is rounded
/// like the index on a playing card, corners are card corners, and the canvas carries a fine
/// nap.
public struct FeltTheme: Theme {
    private static let semanticColors = ThemeFactory(primitives: .standard).colors(palette: .felt, texture: .washi)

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
        factory.typography(scale: scale, actionWeight: .bold, design: .rounded)
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale, control: 10, surface: 14) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}

// MARK: - Pigments

extension ThemePalette {
    /// The pigments behind `FeltTheme`, in light and dark mode.
    static let felt = ThemePalette(
        light: Pigments(
            primary: RGB(0.08, 0.34, 0.23),
            onPrimary: RGB(0.98, 0.96, 0.90),
            primaryContainer: RGB(0.66, 0.81, 0.70),
            primarySubtle: RGB(0.72, 0.85, 0.75),
            secondary: RGB(0.40, 0.28, 0.03),
            onSecondary: RGB(0.99, 0.96, 0.86),
            secondaryContainer: RGB(0.93, 0.84, 0.56),
            accent: RGB(0.11, 0.25, 0.50),
            accentContainer: RGB(0.82, 0.87, 0.95),
            background: RGB(0.78, 0.88, 0.80),
            surface: RGB(0.985, 0.965, 0.915),
            surfaceVariant: RGB(0.95, 0.93, 0.86),
            surfaceContainer: RGB(0.89, 0.875, 0.80),
            surfaceContainerHigh: RGB(0.85, 0.835, 0.76),
            ink: RGB(0.06, 0.15, 0.10),
            inkMuted: RGB(0.20, 0.31, 0.24),
            success: RGB(0.05, 0.31, 0.17),
            successContainer: RGB(0.88, 0.95, 0.84),
            error: RGB(0.60, 0.09, 0.12),
            onError: RGB(0.99, 0.95, 0.93),
            errorContainer: RGB(0.97, 0.86, 0.84),
            warning: RGB(0.43, 0.29, 0.02),
            warningContainer: RGB(0.96, 0.89, 0.66),
            outline: RGB(0.33, 0.45, 0.37),
            outlineVariant: RGB(0.62, 0.76, 0.66),
            shadow: RGB(0.03, 0.12, 0.07)
        ),
        dark: Pigments(
            primary: RGB(0.58, 0.82, 0.66),
            onPrimary: RGB(0.03, 0.12, 0.07),
            primaryContainer: RGB(0.12, 0.28, 0.20),
            primarySubtle: RGB(0.09, 0.21, 0.15),
            secondary: RGB(0.90, 0.74, 0.38),
            onSecondary: RGB(0.16, 0.11, 0.01),
            secondaryContainer: RGB(0.27, 0.21, 0.07),
            accent: RGB(0.66, 0.78, 0.97),
            accentContainer: RGB(0.12, 0.19, 0.33),
            background: RGB(0.05, 0.135, 0.095),
            surface: RGB(0.08, 0.18, 0.13),
            surfaceVariant: RGB(0.105, 0.22, 0.16),
            surfaceContainer: RGB(0.15, 0.28, 0.21),
            surfaceContainerHigh: RGB(0.18, 0.32, 0.245),
            ink: RGB(0.94, 0.91, 0.81),
            inkMuted: RGB(0.68, 0.75, 0.67),
            success: RGB(0.60, 0.86, 0.62),
            successContainer: RGB(0.10, 0.29, 0.14),
            error: RGB(0.97, 0.63, 0.60),
            onError: RGB(0.20, 0.03, 0.03),
            errorContainer: RGB(0.34, 0.12, 0.11),
            warning: RGB(0.93, 0.76, 0.40),
            warningContainer: RGB(0.28, 0.21, 0.05),
            outline: RGB(0.40, 0.52, 0.44),
            outlineVariant: RGB(0.17, 0.30, 0.23),
            shadow: RGB(0.00, 0.00, 0.00)
        )
    )
}
