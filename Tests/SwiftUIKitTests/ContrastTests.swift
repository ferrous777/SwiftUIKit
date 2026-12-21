import SwiftUI
import Testing
@testable import SwiftUIKit

/// A foreground colour and the layers it is drawn over, bottom first.
private struct ContrastPair {
    let name: String
    let foreground: Color
    let layers: [Color]
    let minimum: Double
}

/// WCAG AA contrast for the token pairs the components draw, in every theme, in light and
/// dark mode: 4.5:1 for text, 3:1 for the glyphs and boundaries that identify a control.
@MainActor
struct ContrastTests {
    /// Themes that shipped before this check and do not meet it yet. Their colours are left
    /// as they are; the accessibility audit in issue #6 tracks them
    /// (https://github.com/ferrous777/SwiftUIKit/issues/6). Remove a name once its theme passes.
    static let knownFailures: Set<String> = ["standard", "paper", "colorful", "washi"]

    @Test(arguments: allThemes.map(\.name), [ColorScheme.light, .dark])
    func keyTokenPairsMeetWCAGAA(themeName: String, scheme: ColorScheme) throws {
        let theme = try #require(allThemes.first { $0.name == themeName }).make(BalancedScale())
        let failures = Self.failures(in: theme, scheme: scheme)
        let report = "\(themeName), \(scheme == .dark ? "dark" : "light"): " + failures.joined(separator: "; ")

        if Self.knownFailures.contains(themeName) {
            // Intermittent because a theme can pass in one appearance and fail in the other.
            withKnownIssue("Existing theme below WCAG AA, see issue #6", isIntermittent: true) {
                #expect(failures.isEmpty, "\(report)")
            }
        } else {
            #expect(failures.isEmpty, "\(report)")
        }
    }

    @Test func contrastOfBlackOnWhiteIsTwentyOne() {
        var environment = EnvironmentValues()
        environment.colorScheme = .light
        let ratio = Self.contrast(of: .black, over: [.white], in: environment)
        #expect(abs(ratio - 21) < 0.01)
        // A half-transparent black over white is mid grey, not black.
        let washed = Self.contrast(of: Color.black.opacity(0.5), over: [.white], in: environment)
        #expect(washed > 3.5 && washed < 5.5)
    }

    // MARK: - Pairs

    private static func pairs(in theme: any Theme) -> [ContrastPair] {
        let c = theme.colors
        let canvas = c.background.canvas
        var pairs: [ContrastPair] = []

        func text(_ name: String, _ foreground: Color, on layers: Color...) {
            pairs.append(ContrastPair(name: name, foreground: foreground, layers: layers, minimum: 4.5))
        }
        func glyph(_ name: String, _ foreground: Color, on layers: Color...) {
            pairs.append(ContrastPair(name: name, foreground: foreground, layers: layers, minimum: 3))
        }

        // Body and secondary text on the canvas and on every surface cards and rows use.
        let grounds = [
            ("canvas", canvas), ("raised", c.background.raised),
            ("surface", c.surface.primary), ("secondary surface", c.surface.secondary)
        ]
        for (name, ground) in grounds {
            text("text on \(name)", c.text.primary, on: ground)
            text("secondary text on \(name)", c.text.secondary, on: ground)
        }

        // Text drawn on the primary fill (outgoing bubbles) and on tooltips and nudges.
        text("on-primary text on fill", c.text.onPrimary, on: c.fill.primary)
        text("on-primary text on overlay", c.text.onPrimary, on: c.overlay.primary)

        // Button labels, at rest and pressed. Buttons sit on the canvas.
        let buttons = [
            ("primary", c.interactive.primaryButton), ("secondary", c.interactive.secondaryButton),
            ("danger", c.interactive.dangerButton), ("ghost", c.interactive.ghostButton)
        ]
        for (name, states) in buttons {
            text("\(name) button", states.rest.foreground, on: canvas, states.rest.background)
            text("pressed \(name) button", states.pressed.foreground, on: canvas, states.pressed.background)
        }
        // Selected states: a toggle button that is on, and a chosen filter option.
        let toggled = c.interactive.primaryButton.selected
        text("toggle button, on", toggled.foreground, on: canvas, toggled.background)
        let chosen = c.interactive.secondaryButton.selected
        text("selected filter", chosen.foreground, on: c.surface.primary, chosen.background)

        // Feedback: banners draw the pair; labels, messages and icons draw the on-colour
        // straight on the canvas or a surface.
        let feedback = [
            ("danger", c.feedback.danger), ("success", c.feedback.success),
            ("warning", c.feedback.warning), ("info", c.feedback.info)
        ]
        for (name, pair) in feedback {
            text("\(name) banner", pair.onSurface, on: canvas, pair.surface)
            text("\(name) text on canvas", pair.onSurface, on: canvas)
            text("\(name) text on surface", pair.onSurface, on: c.surface.primary)
        }

        // Glyphs and boundaries: icons, progress, the focus ring, and the outline that marks
        // a text field, an outlined button or a toggle button that is off.
        for (name, ground) in grounds {
            glyph("progress on \(name)", c.fill.primary, on: ground)
        }
        glyph("icon on canvas", c.icon.primary, on: canvas)
        glyph("secondary icon on canvas", c.icon.secondary, on: canvas)
        glyph("on-primary icon on fill", c.icon.onPrimary, on: c.fill.primary)
        glyph("focus ring on canvas", c.border.focus, on: canvas)
        glyph("outline on canvas", c.border.strong, on: canvas)
        glyph("outline on surface", c.border.strong, on: c.surface.primary)
        // The same boundaries as the components resolve them: an empty input field, and a
        // checkbox that is off, which has no fill or checkmark to show where it is.
        let field = ValidatedTextFieldStyle.borderColor(for: .normal, in: theme)
        glyph("input field outline on canvas", field, on: canvas)
        glyph("input field outline on its fill", field, on: c.surface.primary)
        let box = CheckboxToggleStyle.boxColors(isOn: false, isEnabled: true, in: theme).border
        glyph("unchecked checkbox on canvas", box, on: canvas)
        glyph("unchecked checkbox on surface", box, on: c.surface.primary)
        return pairs
    }

    private static func failures(in theme: any Theme, scheme: ColorScheme) -> [String] {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        return pairs(in: theme).compactMap { pair in
            let ratio = contrast(of: pair.foreground, over: pair.layers, in: environment)
            guard ratio < pair.minimum else { return nil }
            return "\(pair.name) \((ratio * 100).rounded() / 100) < \(pair.minimum)"
        }
    }

    // MARK: - Contrast

    /// The WCAG contrast ratio of `foreground` over `layers`, which are composited bottom
    /// first so translucent colours count as what the eye sees.
    private static func contrast(of foreground: Color, over layers: [Color], in environment: EnvironmentValues) -> Double {
        var ground = Composite(red: 1, green: 1, blue: 1)
        for layer in layers {
            ground = ground.adding(layer.resolve(in: environment))
        }
        let ink = ground.adding(foreground.resolve(in: environment))
        let (a, b) = (ink.luminance, ground.luminance)
        return (max(a, b) + 0.05) / (min(a, b) + 0.05)
    }

    /// An opaque sRGB colour.
    private struct Composite {
        var red: Double
        var green: Double
        var blue: Double

        func adding(_ top: Color.Resolved) -> Composite {
            let alpha = Double(top.opacity)
            return Composite(
                red: red + (Double(top.red) - red) * alpha,
                green: green + (Double(top.green) - green) * alpha,
                blue: blue + (Double(top.blue) - blue) * alpha
            )
        }

        var luminance: Double {
            func linear(_ c: Double) -> Double { c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
            return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
        }
    }
}
