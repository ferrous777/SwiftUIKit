import SwiftUI

public struct SwitchToggleStyle: ToggleStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let onStates = theme.colors.interactive.primaryButton
        let offStates = theme.colors.interactive.secondaryButton

        let palette: SemanticInteractiveControlColors = {
            guard isEnabled else { return offStates.disabled }
            return configuration.isOn ? onStates.selected : offStates.rest
        }()

        return HStack(spacing: theme.spacing.stack.regular) {
            configuration.label
                .foregroundStyle(isEnabled ? theme.colors.text.primary : theme.colors.text.disabled)

            Spacer(minLength: 0)

            Button {
                withAnimation(theme.motion.subtle) {
                    configuration.isOn.toggle()
                }
            } label: {
                RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                    .fill(palette.background)
                    .frame(width: theme.sizing.app.controlMinWidth, height: theme.sizing.app.controlHeight)
                    .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                        Circle()
                            .fill(palette.foreground)
                            .frame(width: theme.sizing.app.icon, height: theme.sizing.app.icon)
                            .padding(4)
                    }
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                            .stroke(palette.border, lineWidth: 1)
                    )
            }
            .buttonStyle(.plain)
            .disabled(!isEnabled)
        }
    }
}

public struct CheckboxToggleStyle: ToggleStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let palette = Self.boxColors(isOn: configuration.isOn, isEnabled: isEnabled, in: theme)

        return Button {
            withAnimation(theme.motion.subtle) {
                configuration.isOn.toggle()
            }
        } label: {
            HStack(spacing: theme.spacing.stack.tight) {
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .fill(palette.background)
                    .frame(width: theme.sizing.app.controlHeight, height: theme.sizing.app.controlHeight)
                    .overlay(
                        Image(systemName: "checkmark")
                            .font(.system(size: theme.sizing.app.icon * 0.8, weight: .bold))
                            .foregroundStyle(palette.foreground)
                            .opacity(configuration.isOn ? 1 : 0)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                            .stroke(palette.border, lineWidth: 1)
                    )

                configuration.label
                    .foregroundStyle(isEnabled ? theme.colors.text.primary : theme.colors.text.disabled)

                Spacer(minLength: 0)
            }
            .frame(minHeight: theme.sizing.app.controlHeight)
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }

    /// The colours of the box. A box that is off or disabled has no fill, so its outline is
    /// the theme's border rather than the ghost button's clear one.
    static func boxColors(isOn: Bool, isEnabled: Bool, in theme: any Theme) -> SemanticInteractiveControlColors {
        let colors = theme.colors
        let states = colors.interactive.ghostButton
        if isOn, isEnabled {
            return states.selected
        }
        let base = isEnabled ? states.rest : states.disabled
        return SemanticInteractiveControlColors(
            foreground: base.foreground,
            background: base.background,
            border: isEnabled ? colors.border.strong : colors.border.subtle
        )
    }
}

public extension ToggleStyle where Self == SwitchToggleStyle {
    static var `switch`: SwitchToggleStyle { .init() }
}

public extension ToggleStyle where Self == CheckboxToggleStyle {
    static var checkbox: CheckboxToggleStyle { .init() }
}
