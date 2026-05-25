import SwiftUI

public struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let states = theme.colors.interactive.primaryButton
        let palette = isEnabled
            ? (configuration.isPressed ? states.pressed : states.rest)
            : states.disabled

        configuration.label
            .font(theme.typography.app.buttonLabel.font)
            .foregroundStyle(palette.foreground)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minWidth: theme.sizing.app.controlMinWidth, minHeight: theme.sizing.app.controlHeight)
            .background(palette.background)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control)
                    .stroke(palette.border, lineWidth: 1)
            )
            .cornerRadius(theme.radius.control)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(theme.motion.subtle, value: configuration.isPressed)
    }
}

public struct SecondaryButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let states = theme.colors.interactive.secondaryButton
        let palette = isEnabled
            ? (configuration.isPressed ? states.pressed : states.rest)
            : states.disabled

        configuration.label
            .font(theme.typography.app.buttonLabel.font)
            .foregroundStyle(palette.foreground)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minWidth: theme.sizing.app.controlMinWidth, minHeight: theme.sizing.app.controlHeight)
            .background(palette.background)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control)
                    .stroke(palette.border, lineWidth: 1)
            )
            .cornerRadius(theme.radius.control)
            .animation(theme.motion.subtle, value: configuration.isPressed)
    }
}

public struct DangerButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let states = theme.colors.interactive.dangerButton
        let palette = isEnabled
            ? (configuration.isPressed ? states.pressed : states.rest)
            : states.disabled

        return configuration.label
            .font(theme.typography.app.buttonLabel.font)
            .foregroundStyle(palette.foreground)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minWidth: theme.sizing.app.controlMinWidth, minHeight: theme.sizing.app.controlHeight)
            .background(palette.background)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control)
                    .stroke(palette.border, lineWidth: 1)
            )
            .cornerRadius(theme.radius.control)
            .animation(theme.motion.subtle, value: configuration.isPressed)
    }
}

public struct GhostButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let states = theme.colors.interactive.ghostButton
        let palette = isEnabled
            ? (configuration.isPressed ? states.pressed : states.rest)
            : states.disabled

        configuration.label
            .font(theme.typography.app.buttonLabel.font)
            .foregroundStyle(palette.foreground)
            .padding(.horizontal, theme.spacing.inset.compact)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minWidth: theme.sizing.app.controlMinWidth, minHeight: theme.sizing.app.controlHeight)
            .background(palette.background)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control)
                    .stroke(palette.border, lineWidth: 1)
            )
            .cornerRadius(theme.radius.control)
            .animation(theme.motion.subtle, value: configuration.isPressed)
    }
}

public extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primary: PrimaryButtonStyle { .init() }
}

public extension ButtonStyle where Self == SecondaryButtonStyle {
    static var secondary: SecondaryButtonStyle { .init() }
}

public extension ButtonStyle where Self == DangerButtonStyle {
    static var danger: DangerButtonStyle { .init() }
}

public extension ButtonStyle where Self == GhostButtonStyle {
    static var ghost: GhostButtonStyle { .init() }
}
