import SwiftUI

/// Ink on night: a reading theme for long text, Japanese text above all.
///
/// Light mode is cool rice paper with blue-black sumi ink and an indigo primary. Dark mode is
/// the page after dark: a deep indigo night, never pure black, with moon-pale text. Headings
/// and body text are serif, which gives Japanese a Mincho face; the interface around them
/// stays sans. Corners are cut nearly square and surfaces carry no grain.
public struct SumiTheme: Theme {
    private static let semanticColors = ThemeFactory(primitives: .standard).colors(palette: .sumi, texture: .none)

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
        factory.typography(scale: scale, actionWeight: .medium, headingDesign: .serif, bodyDesign: .serif, interfaceDesign: .default)
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale, control: 4, surface: 6) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}

// MARK: - Pigments

extension ThemePalette {
    /// The pigments behind `SumiTheme`, in light and dark mode.
    static let sumi = ThemePalette(
        light: Pigments(
            primary: RGB(0.13, 0.20, 0.42),
            onPrimary: RGB(0.96, 0.965, 0.98),
            primaryContainer: RGB(0.83, 0.86, 0.94),
            primarySubtle: RGB(0.90, 0.92, 0.96),
            secondary: RGB(0.52, 0.20, 0.13),
            onSecondary: RGB(0.98, 0.95, 0.93),
            secondaryContainer: RGB(0.95, 0.87, 0.83),
            accent: RGB(0.00, 0.36, 0.42),
            accentContainer: RGB(0.82, 0.92, 0.93),
            background: RGB(0.945, 0.95, 0.96),
            surface: RGB(0.985, 0.988, 0.995),
            surfaceVariant: RGB(0.915, 0.922, 0.94),
            surfaceContainer: RGB(0.89, 0.90, 0.92),
            surfaceContainerHigh: RGB(0.86, 0.87, 0.895),
            ink: RGB(0.10, 0.11, 0.16),
            inkMuted: RGB(0.33, 0.36, 0.44),
            success: RGB(0.10, 0.37, 0.27),
            successContainer: RGB(0.83, 0.92, 0.87),
            error: RGB(0.62, 0.10, 0.24),
            onError: RGB(0.99, 0.95, 0.96),
            errorContainer: RGB(0.96, 0.86, 0.89),
            warning: RGB(0.47, 0.32, 0.05),
            warningContainer: RGB(0.95, 0.89, 0.74),
            outline: RGB(0.49, 0.52, 0.60),
            outlineVariant: RGB(0.80, 0.82, 0.86),
            shadow: RGB(0.10, 0.12, 0.25)
        ),
        dark: Pigments(
            primary: RGB(0.64, 0.72, 0.96),
            onPrimary: RGB(0.05, 0.07, 0.16),
            primaryContainer: RGB(0.15, 0.20, 0.36),
            primarySubtle: RGB(0.11, 0.14, 0.25),
            secondary: RGB(0.95, 0.66, 0.55),
            onSecondary: RGB(0.16, 0.06, 0.03),
            secondaryContainer: RGB(0.30, 0.15, 0.11),
            accent: RGB(0.52, 0.80, 0.84),
            accentContainer: RGB(0.08, 0.22, 0.25),
            background: RGB(0.055, 0.065, 0.11),
            surface: RGB(0.085, 0.10, 0.16),
            surfaceVariant: RGB(0.115, 0.13, 0.20),
            surfaceContainer: RGB(0.16, 0.18, 0.27),
            surfaceContainerHigh: RGB(0.20, 0.22, 0.32),
            ink: RGB(0.88, 0.89, 0.93),
            inkMuted: RGB(0.64, 0.67, 0.77),
            success: RGB(0.56, 0.82, 0.68),
            successContainer: RGB(0.08, 0.22, 0.16),
            error: RGB(0.96, 0.62, 0.70),
            onError: RGB(0.20, 0.03, 0.08),
            errorContainer: RGB(0.32, 0.10, 0.16),
            warning: RGB(0.90, 0.74, 0.42),
            warningContainer: RGB(0.27, 0.20, 0.06),
            outline: RGB(0.40, 0.43, 0.54),
            outlineVariant: RGB(0.19, 0.21, 0.30),
            shadow: RGB(0.00, 0.00, 0.00)
        )
    )
}
