import SwiftUI
import Testing
@testable import SwiftUIKit

/// Every theme the package ships, by name.
let allThemes: [(name: String, make: @Sendable (any Scale) -> any Theme)] = [
    ("standard", { StandardTheme(scale: $0) }),
    ("paper", { PaperTheme(scale: $0) }),
    ("colorful", { ColorfulTheme(scale: $0) }),
    ("washi", { WashiTheme(scale: $0) })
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
        let themes: [any Theme] = [.standard, .paper, .colorful, .washi]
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
