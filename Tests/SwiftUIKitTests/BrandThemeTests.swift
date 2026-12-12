import SwiftUI
import Testing
@testable import SwiftUIKit
@testable import SwiftUIKitTokens

/// KitchOut's colours: basil, saffron and tomato on a pale leaf paper.
private let kitchOut = BrandColors(
    primary: .init(light: RGB(0.118, 0.227, 0.184), dark: RGB(0.55, 0.72, 0.62)),
    secondary: .init(light: RGB(0.890, 0.635, 0.102), dark: RGB(0.89, 0.64, 0.10)),
    accent: .init(light: RGB(0.70, 0.23, 0.16), dark: RGB(0.90, 0.52, 0.45)),
    paper: .init(light: RGB(0.965, 0.973, 0.953), dark: RGB(0.08, 0.10, 0.09)),
    ink: .init(light: RGB(0.118, 0.227, 0.184), dark: RGB(0.90, 0.93, 0.90)))

struct BrandThemeTests {
    @Test func contrastFollowsWCAG() {
        let white = RGB(1, 1, 1)
        let black = RGB(0, 0, 0)
        #expect(abs(white.contrast(with: black) - 21) < 0.001)
        #expect(abs(white.contrast(with: white) - 1) < 0.001)
        #expect(white.luminance == 1)
        #expect(black.luminance == 0)
        #expect(RGB(0.2, 0.4, 0.6).contrast(with: white) == white.contrast(with: RGB(0.2, 0.4, 0.6)))
    }

    @Test func mixingMovesPartWayAndClamps() {
        let a = RGB(0, 0, 0)
        let b = RGB(1, 0.5, 0)
        #expect(a.mixed(with: b, 0.5) == RGB(0.5, 0.25, 0))
        #expect(a.mixed(with: b, 2) == b)
        #expect(a.mixed(with: b, -1) == a)
    }

    @Test func textOnABrandColourIsWhicheverReadsBetter() {
        let paper = RGB(0.965, 0.973, 0.953)
        let ink = RGB(0.118, 0.227, 0.184)
        #expect(RGB(0.118, 0.227, 0.184).bestText(paper, ink) == paper, "paper on basil")
        #expect(RGB(0.890, 0.635, 0.102).bestText(paper, ink) == ink, "ink on saffron")
    }

    @Test(arguments: [false, true])
    func derivedRolesAreReadable(isDark: Bool) {
        let pick = { (c: AdaptiveRGB) in isDark ? c.dark : c.light }
        let roles = BrandRoles(
            primary: pick(kitchOut.primary), secondary: pick(kitchOut.secondary), accent: pick(kitchOut.accent),
            paper: pick(kitchOut.paper), ink: pick(kitchOut.ink), isDark: isDark)
        #expect(roles.onBackground.contrast(with: roles.background) >= 7, "body text")
        #expect(roles.onSurface.contrast(with: roles.surface) >= 7)
        #expect(roles.onSurface.contrast(with: roles.surfaceContainerHigh) >= 4.5)
        #expect(roles.onSurfaceVariant.contrast(with: roles.surface) >= 3, "secondary text")
        #expect(roles.onPrimary.contrast(with: roles.primary) >= 4.5, "filled buttons")
        #expect(roles.onSecondary.contrast(with: roles.secondary) >= 4.5, "selected secondary")
        // The pairs enabled controls and banners draw: secondary buttons at rest, hovered,
        // focused (secondaryContainer) and pressed (secondarySubtle), and info banners.
        #expect(roles.secondary.contrast(with: roles.secondaryContainer) >= 4.5, "secondary button label")
        #expect(roles.secondary.contrast(with: roles.secondarySubtle) >= 4.5, "pressed secondary button")
        #expect(roles.accent.contrast(with: roles.accentContainer) >= 4.5, "info banner text")
        #expect(roles.onAccent.contrast(with: roles.accent) >= 4.5)
        #expect(roles.outline.contrast(with: roles.background) >= 1.5)
        // Containers sit between the brand colour and the paper, close to the paper.
        #expect(roles.primaryContainer.contrast(with: roles.background) < roles.primary.contrast(with: roles.background))
        #expect(roles.primarySubtle.contrast(with: roles.background) < roles.primaryContainer.contrast(with: roles.background))
    }

    @Test func aColourThatAlreadyReadsIsKept() {
        let paper = RGB(0.965, 0.973, 0.953)
        let ink = RGB(0.118, 0.227, 0.184)
        #expect(ink.readable(on: [paper], toward: RGB(0, 0, 0)) == ink)
        let saffron = RGB(0.890, 0.635, 0.102)
        let deepened = saffron.readable(on: [saffron.mixed(with: paper, 0.8)], toward: ink)
        #expect(deepened != saffron)
        #expect(deepened.contrast(with: saffron.mixed(with: paper, 0.8)) >= 4.5)
    }

    @Test func aBrandThemeUsesPlainSurfacesAndTheChosenHeadings() {
        let theme: WashiTheme = .brand(kitchOut)
        #expect(theme.headingDesign == .default)
        #expect(theme.texture == SemanticTextureStyle.none)
        let serif: WashiTheme = .brand(kitchOut, headingDesign: .serif, texture: .paper)
        #expect(serif.headingDesign == .serif)
        #expect(serif.texture == .paper)
        // Washi itself is unchanged.
        #expect(WashiTheme().headingDesign == .serif)
        #expect(WashiTheme().texture == .washi)
    }
}
