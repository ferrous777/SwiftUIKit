import SwiftUI

/// The raw colours behind `WashiTheme`: ink on washi paper.
///
/// Light mode is unbleached cream paper with sumi-ink text and muted brush-pigment accents.
/// Dark mode is the same sheet under lamplight: a warm deep charcoal, never pure black,
/// with pale paper-toned text and accents that stay muted.
///
/// Components read the semantic tokens on `WashiTheme`. Reach for the palette only when a
/// screen needs one of the named pigments that has no semantic role, such as `accentOlive`.
public struct WashiPalette: Sendable {
    public static let standard = WashiPalette()

    // MARK: - Primary: soft sage green
    public let primary: Color
    public let onPrimary: Color
    public let primaryContainer: Color
    public let primarySubtle: Color

    // MARK: - Secondary: warm terracotta
    public let secondary: Color
    public let onSecondary: Color
    public let secondaryContainer: Color
    public let secondarySubtle: Color

    // MARK: - Accent: dusty rose
    public let accent: Color
    public let accentContainer: Color
    public let onAccent: Color
    public let onAccentSubtle: Color

    // MARK: - Accent variants
    public let accentOlive: Color
    public let accentOliveSubtle: Color
    public let accentGreen: Color
    public let accentGreenSubtle: Color
    public let accentOrange: Color
    public let accentOrangeSubtle: Color
    public let accentMaroon: Color
    public let accentMaroonSubtle: Color

    // MARK: - Background: cream paper
    public let background: Color
    public let onBackground: Color

    // MARK: - Surfaces: textured paper
    public let surface: Color
    public let surfaceVariant: Color
    public let surfaceContainer: Color
    public let surfaceContainerHigh: Color
    public let onSurface: Color
    public let onSurfaceVariant: Color

    // MARK: - Status: muted pastels
    public let success: Color
    public let successContainer: Color
    public let onSuccess: Color
    public let error: Color
    public let errorContainer: Color
    public let onError: Color
    public let warning: Color
    public let warningContainer: Color
    public let onWarning: Color

    // MARK: - Outlines: delicate lines
    public let outline: Color
    public let outlineVariant: Color

    // MARK: - Effects
    public let scrim: Color
    public let shadow: Color

    // MARK: - Control states
    // Opacity lives here, with the pigments, so the theme's semantic mapping stays flat.
    public var primaryPressed: Color { primary.opacity(0.85) }
    public var primaryHovered: Color { primary.opacity(0.92) }
    public var primaryEdge: Color { outlineVariant.opacity(0.55) }
    public var secondaryEdge: Color { secondary.opacity(0.35) }
    public var secondaryEdgeStrong: Color { secondary.opacity(0.6) }
    public var errorEdge: Color { error.opacity(0.35) }
    public var errorEdgeStrong: Color { error.opacity(0.6) }
    public var errorContainerPressed: Color { errorContainer.opacity(0.8) }
    public var surfaceVariantHovered: Color { surfaceVariant.opacity(0.6) }

    public init() {
        primary = .adaptive(light: RGB(0.30, 0.38, 0.33), dark: RGB(0.58, 0.67, 0.59))
        onPrimary = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.09, 0.11, 0.09))
        primaryContainer = .adaptive(light: RGB(0.86, 0.89, 0.85), dark: RGB(0.18, 0.24, 0.20))
        primarySubtle = .adaptive(light: RGB(0.93, 0.94, 0.91), dark: RGB(0.17, 0.21, 0.18))
        secondary = .adaptive(light: RGB(0.45, 0.32, 0.26), dark: RGB(0.78, 0.62, 0.52))
        onSecondary = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.12, 0.08, 0.06))
        secondaryContainer = .adaptive(light: RGB(0.93, 0.87, 0.82), dark: RGB(0.29, 0.22, 0.18))
        secondarySubtle = .adaptive(light: RGB(0.96, 0.92, 0.88), dark: RGB(0.22, 0.17, 0.14))
        accent = .adaptive(light: RGB(0.42, 0.31, 0.35), dark: RGB(0.76, 0.62, 0.66))
        accentContainer = .adaptive(light: RGB(0.92, 0.85, 0.86), dark: RGB(0.27, 0.21, 0.23))
        onAccent = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.12, 0.08, 0.10))
        onAccentSubtle = .adaptive(light: RGB(0.34, 0.25, 0.27), dark: RGB(0.90, 0.84, 0.86))
        accentOlive = .adaptive(light: RGB(0.40, 0.43, 0.30), dark: RGB(0.62, 0.65, 0.47))
        accentOliveSubtle = .adaptive(light: RGB(0.89, 0.89, 0.82), dark: RGB(0.23, 0.25, 0.18))
        accentGreen = .adaptive(light: RGB(0.30, 0.43, 0.34), dark: RGB(0.52, 0.66, 0.55))
        accentGreenSubtle = .adaptive(light: RGB(0.85, 0.90, 0.85), dark: RGB(0.18, 0.26, 0.20))
        accentOrange = .adaptive(light: RGB(0.56, 0.38, 0.25), dark: RGB(0.76, 0.58, 0.42))
        accentOrangeSubtle = .adaptive(light: RGB(0.94, 0.87, 0.78), dark: RGB(0.30, 0.23, 0.16))
        accentMaroon = .adaptive(light: RGB(0.46, 0.30, 0.32), dark: RGB(0.70, 0.52, 0.54))
        accentMaroonSubtle = .adaptive(light: RGB(0.92, 0.84, 0.84), dark: RGB(0.29, 0.20, 0.21))
        background = .adaptive(light: RGB(0.950, 0.930, 0.885), dark: RGB(0.118, 0.106, 0.094))
        onBackground = .adaptive(light: RGB(0.18, 0.17, 0.15), dark: RGB(0.90, 0.87, 0.80))
        surface = .adaptive(light: RGB(0.985, 0.973, 0.945), dark: RGB(0.165, 0.152, 0.136))
        surfaceVariant = .adaptive(light: RGB(0.93, 0.915, 0.87), dark: RGB(0.21, 0.195, 0.175))
        surfaceContainer = .adaptive(light: RGB(0.91, 0.89, 0.845), dark: RGB(0.19, 0.175, 0.157))
        surfaceContainerHigh = .adaptive(light: RGB(0.88, 0.86, 0.81), dark: RGB(0.24, 0.22, 0.20))
        onSurface = .adaptive(light: RGB(0.18, 0.17, 0.15), dark: RGB(0.90, 0.87, 0.80))
        onSurfaceVariant = .adaptive(light: RGB(0.42, 0.40, 0.36), dark: RGB(0.70, 0.66, 0.60))
        success = .adaptive(light: RGB(0.27, 0.40, 0.30), dark: RGB(0.60, 0.72, 0.61))
        successContainer = .adaptive(light: RGB(0.85, 0.90, 0.85), dark: RGB(0.16, 0.24, 0.18))
        onSuccess = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.08, 0.11, 0.09))
        error = .adaptive(light: RGB(0.52, 0.25, 0.25), dark: RGB(0.84, 0.56, 0.56))
        errorContainer = .adaptive(light: RGB(0.94, 0.85, 0.83), dark: RGB(0.31, 0.17, 0.17))
        onError = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.14, 0.06, 0.06))
        warning = .adaptive(light: RGB(0.50, 0.35, 0.16), dark: RGB(0.82, 0.67, 0.45))
        warningContainer = .adaptive(light: RGB(0.95, 0.89, 0.76), dark: RGB(0.30, 0.23, 0.12))
        onWarning = .adaptive(light: RGB(0.97, 0.95, 0.90), dark: RGB(0.13, 0.09, 0.04))
        outline = .adaptive(light: RGB(0.55, 0.51, 0.43), dark: RGB(0.48, 0.45, 0.40))
        outlineVariant = .adaptive(light: RGB(0.83, 0.80, 0.73), dark: RGB(0.29, 0.27, 0.24))
        scrim = .adaptive(light: RGB(0.00, 0.00, 0.00), dark: RGB(0.00, 0.00, 0.00))
        shadow = .adaptive(light: RGB(0.25, 0.20, 0.12), dark: RGB(0.00, 0.00, 0.00))
    }
}

public extension WashiPalette {
    /// A palette built from an app's brand colours. See `BrandColors`.
    init(brand: BrandColors) {
        let l = BrandRoles(primary: brand.primary.light, secondary: brand.secondary.light, accent: brand.accent.light,
                           paper: brand.paper.light, ink: brand.ink.light, isDark: false)
        let d = BrandRoles(primary: brand.primary.dark, secondary: brand.secondary.dark, accent: brand.accent.dark,
                           paper: brand.paper.dark, ink: brand.ink.dark, isDark: true)
        func pair(_ role: KeyPath<BrandRoles, RGB>) -> Color { .adaptive(light: l[keyPath: role], dark: d[keyPath: role]) }
        let base = WashiPalette.standard

        primary = pair(\.primary)
        onPrimary = pair(\.onPrimary)
        primaryContainer = pair(\.primaryContainer)
        primarySubtle = pair(\.primarySubtle)
        secondary = pair(\.secondary)
        onSecondary = pair(\.onSecondary)
        secondaryContainer = pair(\.secondaryContainer)
        secondarySubtle = pair(\.secondarySubtle)
        accent = pair(\.accent)
        accentContainer = pair(\.accentContainer)
        onAccent = pair(\.onAccent)
        onAccentSubtle = pair(\.onAccentSubtle)
        accentOlive = base.accentOlive
        accentOliveSubtle = base.accentOliveSubtle
        accentGreen = base.accentGreen
        accentGreenSubtle = base.accentGreenSubtle
        accentOrange = base.accentOrange
        accentOrangeSubtle = base.accentOrangeSubtle
        accentMaroon = base.accentMaroon
        accentMaroonSubtle = base.accentMaroonSubtle
        background = pair(\.background)
        onBackground = pair(\.onBackground)
        surface = pair(\.surface)
        surfaceVariant = pair(\.surfaceVariant)
        surfaceContainer = pair(\.surfaceContainer)
        surfaceContainerHigh = pair(\.surfaceContainerHigh)
        onSurface = pair(\.onSurface)
        onSurfaceVariant = pair(\.onSurfaceVariant)
        success = base.success
        successContainer = base.successContainer
        onSuccess = base.onSuccess
        error = base.error
        errorContainer = base.errorContainer
        onError = base.onError
        warning = base.warning
        warningContainer = base.warningContainer
        onWarning = base.onWarning
        outline = pair(\.outline)
        outlineVariant = pair(\.outlineVariant)
        scrim = base.scrim
        shadow = base.shadow
    }
}
