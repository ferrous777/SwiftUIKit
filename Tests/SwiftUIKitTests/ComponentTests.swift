import SwiftUI
import Testing
@testable import SwiftUIKit

/// Component tests carried over from psion-core and extended to the merged components.
@MainActor
struct ComponentTests {
    // MARK: - DSButton

    @Test func buttonDefaults() {
        let state = DSButton("Save") {}.testableState
        #expect(state == .init(title: "Save", kind: .primary, size: .medium, isLoading: false))
    }

    @Test(arguments: DSButtonKind.allCases)
    func buttonKeepsItsKind(kind: DSButtonKind) {
        #expect(DSButton("Go", kind: kind) {}.testableState.kind == kind)
    }

    @Test(arguments: DSButtonSize.allCases)
    func buttonKeepsItsSize(size: DSButtonSize) {
        #expect(DSButton("Go", size: size) {}.testableState.size == size)
    }

    @Test func buttonLoadingState() {
        #expect(DSButton("Go", isLoading: true) {}.testableState.isLoading)
    }

    @Test func buttonSizesGrow() {
        #expect(DSButtonSize.small.heightFactor < DSButtonSize.medium.heightFactor)
        #expect(DSButtonSize.medium.heightFactor < DSButtonSize.large.heightFactor)
    }

    @Test(arguments: allThemes.map(\.name))
    func buttonColoursFollowTheThemeStates(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        let interactive = theme.colors.interactive

        let rest = KindButtonStyle.colors(for: .primary, in: theme, isEnabled: true, isPressed: false)
        #expect(rest.background == interactive.primaryButton.rest.background)
        let pressed = KindButtonStyle.colors(for: .primary, in: theme, isEnabled: true, isPressed: true)
        #expect(pressed.background == interactive.primaryButton.pressed.background)
        let disabled = KindButtonStyle.colors(for: .destructive, in: theme, isEnabled: false, isPressed: false)
        #expect(disabled.foreground == interactive.dangerButton.disabled.foreground)

        let outlined = KindButtonStyle.colors(for: .outlined, in: theme, isEnabled: true, isPressed: false)
        #expect(outlined.border == theme.colors.border.strong)
        let text = KindButtonStyle.colors(for: .text, in: theme, isEnabled: true, isPressed: false)
        #expect(text.background == interactive.ghostButton.rest.background)
        let accent = KindButtonStyle.colors(for: .accent, in: theme, isEnabled: true, isPressed: false)
        #expect(accent.foreground == theme.colors.feedback.info.onSurface)
    }

    // MARK: - ToggleButton

    @Test func toggleButtonReflectsItsBinding() {
        var isOn = false
        let binding = Binding(get: { isOn }, set: { isOn = $0 })
        let button = ToggleButton("Furigana", systemImage: "textformat", isOn: binding)
        #expect(button.testableState == .init(title: "Furigana", systemImage: "textformat", isOn: false))
        binding.wrappedValue = true
        #expect(button.testableState.isOn)
    }

    // MARK: - DSLabel

    @Test func labelDefaults() {
        let state = DSLabel("Hello").testableState
        #expect(state == .init(text: "Hello", style: .body, color: .primary, multiline: true))
    }

    @Test func labelConvenienceMakers() {
        #expect(DSLabel.headline("A").testableState.style == .headline)
        #expect(DSLabel.title("A").testableState.style == .title)
        #expect(DSLabel.body("A").testableState.style == .body)
        #expect(DSLabel.caption("A").testableState.style == .caption)
        #expect(DSLabel.caption("A").testableState.color == .secondary)
        #expect(DSLabel.title("A", color: .danger).testableState.color == .danger)
    }

    @Test(arguments: allThemes.map(\.name))
    func textStylesStepDownInSize(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        let size = { (style: DSTextStyle) in style.token(in: theme).size }
        #expect(size(.display) > size(.headline))
        #expect(size(.headline) > size(.title))
        #expect(size(.title) >= size(.body))
        #expect(size(.body) == size(.bodyEmphasis))
        #expect(size(.body) >= size(.caption))
        #expect(DSTextStyle.bodyEmphasis.token(in: theme).weight == .medium)
    }

    @Test func textColoursResolveAgainstTheTheme() {
        let theme = WashiTheme()
        #expect(DSTextColor.primary.resolve(in: theme) == theme.colors.text.primary)
        #expect(DSTextColor.secondary.resolve(in: theme) == theme.colors.text.secondary)
        #expect(DSTextColor.danger.resolve(in: theme) == theme.colors.feedback.danger.onSurface)
        #expect(DSTextColor.custom(.red).resolve(in: theme) == .red)
    }

    // MARK: - Icon

    @Test func iconDefaultsAndMakers() {
        #expect(Icon("star").testableState == .init(systemName: "star", semantic: .info, size: nil))
        #expect(Icon.success().testableState.systemName == "checkmark.circle.fill")
        #expect(Icon.error().testableState.semantic == .error)
        #expect(Icon.warning(size: 32).testableState.size == 32)
        #expect(Icon.info().testableState.semantic == .info)
    }

    @Test func iconColoursComeFromFeedbackTokens() {
        let theme = WashiTheme()
        #expect(Icon.color(for: .success, in: theme) == theme.colors.feedback.success.onSurface)
        #expect(Icon.color(for: .error, in: theme) == theme.colors.feedback.danger.onSurface)
        #expect(Icon.color(for: .primary, in: theme) == theme.colors.icon.primary)
        #expect(Icon.color(for: .custom(.blue), in: theme) == .blue)
    }

    // MARK: - Checkbox

    @Test(arguments: allThemes.map(\.name))
    func checkboxThatIsOffKeepsAnOutline(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        let ghost = theme.colors.interactive.ghostButton
        let off = CheckboxToggleStyle.boxColors(isOn: false, isEnabled: true, in: theme)
        #expect(off.border == theme.colors.border.strong)
        #expect(off.background == ghost.rest.background)
        let on = CheckboxToggleStyle.boxColors(isOn: true, isEnabled: true, in: theme)
        #expect(on.border == ghost.selected.border)
        #expect(on.background == ghost.selected.background)
        let disabledOff = CheckboxToggleStyle.boxColors(isOn: false, isEnabled: false, in: theme)
        #expect(disabledOff.border == theme.colors.border.subtle)
        #expect(disabledOff.foreground == ghost.disabled.foreground)
        let disabledOn = CheckboxToggleStyle.boxColors(isOn: true, isEnabled: false, in: theme)
        #expect(disabledOn.border == theme.colors.border.subtle)
        #expect(disabledOn.foreground == ghost.disabled.foreground)
    }

    // MARK: - InputField

    @Test func inputFieldState() {
        var text = "abc"
        let binding = Binding(get: { text }, set: { text = $0 })
        let field = InputField("Name", placeholder: "Your name", text: binding, validationState: .error, message: "Required")
        #expect(field.testableState == .init(title: "Name", text: "abc", validationState: .error, message: "Required"))
        binding.wrappedValue = "abcd"
        #expect(field.testableState.text == "abcd")
    }

    @Test func inputFieldBorderFollowsValidation() {
        let theme = StandardTheme()
        #expect(ValidatedTextFieldStyle.borderColor(for: .normal, in: theme) == theme.colors.border.strong)
        #expect(ValidatedTextFieldStyle.borderColor(for: .error, in: theme) == theme.colors.feedback.danger.onSurface)
        #expect(ValidatedTextFieldStyle.borderColor(for: .success, in: theme) == theme.colors.feedback.success.onSurface)
    }

    // MARK: - ProgressDisplay

    @Test func progressDisplayPercentage() {
        #expect(ProgressDisplay(current: 3, total: 10).testableState.percentage == 30)
        #expect(ProgressDisplay(current: 1, total: 3).testableState.percentage == 33)
        #expect(ProgressDisplay(current: 10, total: 10).testableState.percentage == 100)
    }

    @Test func progressDisplayHandlesEmptyAndOverfullCounts() {
        #expect(ProgressDisplay(current: 0, total: 0).testableState.percentage == 0)
        #expect(ProgressDisplay(current: 5, total: 0).fraction == 0)
        #expect(ProgressDisplay(current: 12, total: 10).fraction == 1)
        #expect(ProgressDisplay(current: -2, total: 10).fraction == 0)
    }

    @Test func progressDisplayKeepsItsLabel() {
        #expect(ProgressDisplay(current: 1, total: 2, label: "Chapter 1").testableState.label == "Chapter 1")
    }

    // MARK: - Card

    @Test(arguments: allThemes.map(\.name))
    func cardDensitiesGrow(name: String) throws {
        let theme = try #require(allThemes.first { $0.name == name }).make(BalancedScale())
        #expect(CardDensity.compact.inset(in: theme) < CardDensity.regular.inset(in: theme))
        #expect(CardDensity.regular.inset(in: theme) < CardDensity.spacious.inset(in: theme))
    }
}
