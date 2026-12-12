import SwiftUI

/// A colour in light mode and dark mode.
public struct AdaptiveRGB: Sendable, Equatable {
    public let light: RGB
    public let dark: RGB

    public init(light: RGB, dark: RGB) {
        self.light = light
        self.dark = dark
    }

    public var color: Color { .adaptive(light: light, dark: dark) }
}

/// The few colours that make an app's brand. `WashiPalette(brand:)` turns them into a full
/// palette for `WashiTheme`, so an app gets its own look without writing a theme:
///
/// ```swift
/// extension BrandColors {
///     static let kitchOut = BrandColors(
///         primary: .init(light: RGB(0.12, 0.23, 0.18), dark: RGB(0.55, 0.72, 0.62)),
///         secondary: .init(light: RGB(0.55, 0.36, 0.0), dark: RGB(0.89, 0.64, 0.10)),
///         accent: .init(light: RGB(0.70, 0.23, 0.16), dark: RGB(0.90, 0.52, 0.45)),
///         paper: .init(light: RGB(0.965, 0.973, 0.953), dark: RGB(0.08, 0.10, 0.09)),
///         ink: .init(light: RGB(0.12, 0.23, 0.18), dark: RGB(0.90, 0.93, 0.90)))
/// }
/// ContentView().theme(.brand(.kitchOut, headingDesign: .default))
/// ```
///
/// Containers, surfaces and outlines are mixed from these colours, and the text on each brand
/// colour is whichever of paper or ink reads better. Status colours and the extra accent
/// pigments come from Washi's standard palette.
public struct BrandColors: Sendable, Equatable {
    /// Filled buttons, progress and focus.
    public var primary: AdaptiveRGB
    /// Secondary buttons and selected states.
    public var secondary: AdaptiveRGB
    /// Informational highlights.
    public var accent: AdaptiveRGB
    /// The background.
    public var paper: AdaptiveRGB
    /// Text and icons.
    public var ink: AdaptiveRGB

    public init(primary: AdaptiveRGB, secondary: AdaptiveRGB, accent: AdaptiveRGB, paper: AdaptiveRGB, ink: AdaptiveRGB) {
        self.primary = primary
        self.secondary = secondary
        self.accent = accent
        self.paper = paper
        self.ink = ink
    }
}

extension RGB {
    /// This colour moved `amount` (0...1) of the way to `other`.
    func mixed(with other: RGB, _ amount: Double) -> RGB {
        let t = min(max(amount, 0), 1)
        return RGB(red + (other.red - red) * t, green + (other.green - green) * t, blue + (other.blue - blue) * t)
    }

    /// WCAG relative luminance.
    var luminance: Double {
        func linear(_ c: Double) -> Double { c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }

    /// WCAG contrast ratio with `other`, from 1 to 21.
    func contrast(with other: RGB) -> Double {
        let (a, b) = (luminance, other.luminance)
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// The least change to this colour, mixing it toward `target`, that gives at least
    /// `minimum` contrast on every background. Unchanged when it already reads.
    func readable(on backgrounds: [RGB], toward target: RGB, minimum: Double = 4.5) -> RGB {
        var amount = 0.0
        var color = self
        while amount < 1, backgrounds.contains(where: { color.contrast(with: $0) < minimum }) {
            amount += 0.05
            color = mixed(with: target, amount)
        }
        return color
    }

    /// Whichever of `first` and `second` reads better on this colour.
    func bestText(_ first: RGB, _ second: RGB) -> RGB {
        contrast(with: first) >= contrast(with: second) ? first : second
    }
}

/// One appearance's worth of derived roles.
struct BrandRoles {
    let primary, onPrimary, primaryContainer, primarySubtle: RGB
    let secondary, onSecondary, secondaryContainer, secondarySubtle: RGB
    let accent, accentContainer, onAccent, onAccentSubtle: RGB
    let background, onBackground: RGB
    let surface, surfaceVariant, surfaceContainer, surfaceContainerHigh, onSurface, onSurfaceVariant: RGB
    let outline, outlineVariant: RGB

    init(primary: RGB, secondary: RGB, accent: RGB, paper: RGB, ink: RGB, isDark: Bool) {
        let white = RGB(1, 1, 1)
        self.primary = primary
        onPrimary = primary.bestText(paper, ink)
        primaryContainer = primary.mixed(with: paper, 0.80)
        primarySubtle = primary.mixed(with: paper, 0.90)
        // Secondary and accent are also drawn as text on their own washes (secondary buttons,
        // info banners). A light brand colour such as saffron is deepened toward the ink until
        // it reads there; the washes keep the brand colour as given.
        secondaryContainer = secondary.mixed(with: paper, 0.80)
        secondarySubtle = secondary.mixed(with: paper, 0.88)
        let readableSecondary = secondary.readable(on: [secondaryContainer, secondarySubtle], toward: ink)
        self.secondary = readableSecondary
        onSecondary = readableSecondary.bestText(paper, ink)
        accentContainer = accent.mixed(with: paper, 0.80)
        let readableAccent = accent.readable(on: [accentContainer], toward: ink)
        self.accent = readableAccent
        onAccent = readableAccent.bestText(paper, ink)
        onAccentSubtle = accent.mixed(with: ink, 0.35)
        background = paper
        onBackground = ink
        // Light surfaces sit a little brighter than the paper; dark ones a little lighter.
        surface = isDark ? paper.mixed(with: ink, 0.05) : paper.mixed(with: white, 0.55)
        surfaceVariant = paper.mixed(with: ink, isDark ? 0.10 : 0.05)
        surfaceContainer = paper.mixed(with: ink, isDark ? 0.08 : 0.07)
        surfaceContainerHigh = paper.mixed(with: ink, isDark ? 0.14 : 0.11)
        onSurface = ink
        onSurfaceVariant = ink.mixed(with: paper, 0.38)
        outline = ink.mixed(with: paper, 0.50)
        outlineVariant = ink.mixed(with: paper, 0.80)
    }
}
