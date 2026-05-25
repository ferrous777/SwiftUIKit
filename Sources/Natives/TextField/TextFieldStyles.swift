import SwiftUI

public struct OutlinedTextFieldStyle: TextFieldStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func _body(configuration: TextField<_Label>) -> some View {
        let foreground = isEnabled ? theme.colors.text.primary : theme.colors.text.disabled
        let border = isEnabled ? theme.colors.border.strong : theme.colors.border.subtle

        return configuration
            .font(theme.typography.app.body.font)
            .foregroundStyle(foreground)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minHeight: theme.sizing.app.controlHeight)
            .background(theme.colors.surface.primary)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .stroke(border, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
    }
}

public struct UnderlinedTextFieldStyle: TextFieldStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func _body(configuration: TextField<_Label>) -> some View {
        let foreground = isEnabled ? theme.colors.text.primary : theme.colors.text.disabled
        let lineColor = isEnabled ? theme.colors.border.strong : theme.colors.border.subtle

        return configuration
            .font(theme.typography.app.body.font)
            .foregroundStyle(foreground)
            .padding(.horizontal, theme.spacing.inset.compact)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minHeight: theme.sizing.app.controlHeight)
            .background(theme.colors.background.canvas)
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(lineColor)
                    .frame(height: 1)
            }
    }
}

public struct FilledTextFieldStyle: TextFieldStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    public init() {}

    public func _body(configuration: TextField<_Label>) -> some View {
        let foreground = isEnabled ? theme.colors.text.primary : theme.colors.text.disabled
        let border = isEnabled ? theme.colors.border.subtle : theme.colors.border.subtle

        return configuration
            .font(theme.typography.app.body.font)
            .foregroundStyle(foreground)
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .frame(minHeight: theme.sizing.app.controlHeight)
            .background(theme.colors.fill.secondary)
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .stroke(border, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
    }
}

public extension TextFieldStyle where Self == OutlinedTextFieldStyle {
    static var outlined: OutlinedTextFieldStyle { .init() }
}

public extension TextFieldStyle where Self == UnderlinedTextFieldStyle {
    static var underlined: UnderlinedTextFieldStyle { .init() }
}

public extension TextFieldStyle where Self == FilledTextFieldStyle {
    static var filled: FilledTextFieldStyle { .init() }
}
