import SwiftUI
import Testing
@testable import SwiftUIKit
@testable import SwiftUIKitTokens

/// Every theme the package ships, by name.
let allThemes: [(name: String, make: @Sendable (any Scale) -> any Theme)] = [
    ("standard", { StandardTheme(scale: $0) }),
    ("paper", { PaperTheme(scale: $0) }),
    ("colorful", { ColorfulTheme(scale: $0) }),
    ("washi", { WashiTheme(scale: $0) }),
    ("sumi", { SumiTheme(scale: $0) }),
    ("sepia", { SepiaTheme(scale: $0) }),
    ("felt", { FeltTheme(scale: $0) }),
    ("market", { MarketTheme(scale: $0) })
]

struct ThemeTests {
    @Test(arguments: allThemes.map(\.name))
    func spacingAndSizingAreOrderedAndPositive(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        let inset = theme.spacing.inset
        #expect(inset.compact > 0)
        #expect(inset.compact < inset.regular)
        #expect(inset.regular < inset.spacious)

        let stack = theme.spacing.stack
        #expect(stack.tight < stack.regular)
        #expect(stack.regular < stack.loose)

        #expect(theme.sizing.app.controlHeight >= 40)
        #expect(theme.sizing.app.icon > 0)
        #expect(theme.radius.control > 0)
        #expect(theme.radius.control <= theme.radius.surface)
    }

    @Test(arguments: allThemes.map(\.name))
    func typographyRunsFromMetaUpToDisplay(name: String) throws {
        let type = try #require(allThemes.first { $0.name == name }).make(BalancedScale()).typography.app
        #expect(type.meta.size <= type.label.size)
        #expect(type.label.size <= type.body.size)
        #expect(type.body.size <= type.title.size)
        #expect(type.title.size < type.display.size)
    }

    @Test(arguments: allThemes.map(\.name))
    func scalesMultiplyTheBalancedValues(name: String) throws {
        let make = try #require(allThemes.first { $0.name == name }).make
        let balanced = make(BalancedScale())
        for scale in [CompactScale(), MegaScale()] as [any Scale] {
            let scaled = make(scale)
            #expect(abs(scaled.spacing.inset.regular - balanced.spacing.inset.regular * scale.spacingScale) < 0.001)
            #expect(abs(scaled.sizing.app.controlHeight - balanced.sizing.app.controlHeight * scale.sizingScale) < 0.001)
            #expect(abs(scaled.typography.app.body.size - balanced.typography.app.body.size * scale.typographyScale) < 0.001)
            #expect(abs(scaled.radius.surface - balanced.radius.surface * scale.radiusScale) < 0.001)
        }
    }

    @Test func scalesAreOrdered() {
        #expect(CompactScale().spacingScale < BalancedScale().spacingScale)
        #expect(BalancedScale().spacingScale < MegaScale().spacingScale)
        #expect(BalancedScale().typographyWeightOffset == 0)
    }

    @Test func dotSyntaxReachesEveryTheme() {
        let themes: [any Theme] = [.standard, .paper, .colorful, .washi, .sumi, .sepia, .felt, .market]
        #expect(themes.count == allThemes.count)
    }

    @Test func washiKeepsDailyGrindsLook() {
        let theme = WashiTheme()
        #expect(theme.radius.control == 8)
        #expect(theme.radius.surface == 12)
        #expect(theme.typography.app.display.design == .serif)
        #expect(theme.typography.app.title.design == .serif)
        #expect(theme.typography.app.body.design == .default)
        #expect(theme.colors.texture.surface == .washi)
        #expect(theme.colors.shadow == theme.palette.shadow)
        #expect(theme.colors.interactive.primaryButton.rest.background == theme.palette.primary)
        #expect(theme.colors.background.canvas == theme.palette.background)
    }

    @Test func themesWithoutAShadowColourCastBlack() {
        #expect(StandardTheme().colors.shadow == .black)
    }

    @Test func sumiIsSquareCutWithSerifReadingText() {
        let theme = SumiTheme()
        #expect(theme.radius.control == 4)
        #expect(theme.radius.surface == 6)
        #expect(theme.typography.app.display.design == .serif)
        #expect(theme.typography.app.body.design == .serif)
        #expect(theme.typography.app.action.design == .default)
        #expect(theme.typography.app.action.weight == .medium)
        #expect(theme.colors.texture.surface == SemanticTextureStyle.none)
    }

    @Test func sepiaIsSerifThroughoutOnTexturedPaper() {
        let theme = SepiaTheme()
        #expect(theme.radius.control == 6)
        #expect(theme.radius.surface == 10)
        #expect(theme.typography.app.display.design == .serif)
        #expect(theme.typography.app.body.design == .serif)
        #expect(theme.typography.app.action.design == .serif)
        #expect(theme.typography.app.action.weight == .semibold)
        #expect(theme.colors.texture.surface == .paper)
    }

    @Test func feltIsRoundedWithCardCornersAndANap() {
        let theme = FeltTheme()
        #expect(theme.radius.control == 10)
        #expect(theme.radius.surface == 14)
        #expect(theme.typography.app.display.design == .rounded)
        #expect(theme.typography.app.body.design == .rounded)
        #expect(theme.typography.app.action.weight == .bold)
        #expect(theme.colors.texture.surface == .washi)
    }

    @Test func marketHasRoundedHeadingsHeavyActionsAndGenerousCorners() {
        let theme = MarketTheme()
        #expect(theme.radius.control == 14)
        #expect(theme.radius.surface == 20)
        #expect(theme.typography.app.display.design == .rounded)
        #expect(theme.typography.app.body.design == .default)
        #expect(theme.typography.app.action.weight == .heavy)
        #expect(theme.colors.texture.surface == SemanticTextureStyle.none)
    }

    @Test @MainActor func paletteThemesMapTheirPigments() {
        // Adaptive colours are compared by what they resolve to in each appearance.
        func same(_ color: Color, _ role: (Pigments) -> RGB, in palette: ThemePalette) -> Bool {
            [(ColorScheme.light, palette.light), (.dark, palette.dark)].allSatisfy { scheme, pigments in
                var environment = EnvironmentValues()
                environment.colorScheme = scheme
                let resolved = color.resolve(in: environment)
                let rgb = role(pigments)
                return abs(Double(resolved.red) - rgb.red) < 0.005
                    && abs(Double(resolved.green) - rgb.green) < 0.005
                    && abs(Double(resolved.blue) - rgb.blue) < 0.005
                    && resolved.opacity == 1
            }
        }
        let palettes: [(theme: any Theme, palette: ThemePalette)] = [
            (SumiTheme(), .sumi), (SepiaTheme(), .sepia), (FeltTheme(), .felt), (MarketTheme(), .market)
        ]
        for (theme, palette) in palettes {
            let colors = theme.colors
            #expect(same(colors.background.canvas, \.background, in: palette), "background.canvas")
            #expect(same(colors.surface.primary, \.surface, in: palette), "surface.primary")
            #expect(same(colors.text.primary, \.ink, in: palette), "text.primary")
            #expect(same(colors.interactive.primaryButton.rest.background, \.primary, in: palette), "interactive.primaryButton.rest.background")
            #expect(same(colors.interactive.secondaryButton.rest.foreground, \.secondary, in: palette), "interactive.secondaryButton.rest.foreground")
            #expect(same(colors.feedback.info.onSurface, \.accent, in: palette), "feedback.info.onSurface")
            #expect(same(colors.shadow, \.shadow, in: palette), "shadow")
            // Tooltips and nudges draw on-primary text on the overlay, so it is the ink.
            #expect(same(colors.overlay.primary, \.ink, in: palette), "overlay.primary")
        }
    }

    @Test func paletteThemesShareNoCanvasOrPrimary() {
        let palettes: [ThemePalette] = [.sumi, .sepia, .felt, .market]
        for appearance in [\ThemePalette.light, \ThemePalette.dark] {
            let pigments = palettes.map { $0[keyPath: appearance] }
            for (index, one) in pigments.enumerated() {
                for other in pigments[(index + 1)...] {
                    #expect(one.background != other.background)
                    #expect(one.primary != other.primary)
                    #expect(one.ink != other.ink)
                }
            }
        }
    }

    @Test(arguments: ["sumi", "sepia", "felt", "market"])
    @MainActor func paletteThemesChangeBetweenLightAndDark(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        var light = EnvironmentValues()
        light.colorScheme = .light
        var dark = EnvironmentValues()
        dark.colorScheme = .dark
        let canvas = theme.colors.background.canvas
        // A light page by day and a dark one at night, with the text the other way round.
        #expect(canvas.resolve(in: light).green > 0.85)
        #expect(canvas.resolve(in: dark).green < 0.15)
        let text = theme.colors.text.primary
        #expect(text.resolve(in: light).green < 0.2)
        #expect(text.resolve(in: dark).green > 0.75)
    }

    @Test @MainActor func washiColoursChangeBetweenLightAndDark() {
        let background = WashiPalette.standard.background
        var light = EnvironmentValues()
        light.colorScheme = .light
        var dark = EnvironmentValues()
        dark.colorScheme = .dark
        let lightValue = background.resolve(in: light)
        let darkValue = background.resolve(in: dark)
        #expect(abs(Double(lightValue.red) - 0.950) < 0.01)
        #expect(abs(Double(darkValue.red) - 0.118) < 0.01)
    }
}
