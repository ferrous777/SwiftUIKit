import SwiftUI

public struct InlineStepperStyle: DSStepperStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: theme.spacing.stack.regular) {
            configuration.label
                .foregroundStyle(theme.colors.text.primary)

            Spacer(minLength: 0)

            controlGroup(configuration: configuration)
        }
        .padding(.horizontal, theme.spacing.inset.regular)
        .padding(.vertical, theme.spacing.inset.compact)
        .background(theme.colors.surface.primary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }

    @MainActor
    private func controlGroup(configuration: Configuration) -> some View {
        HStack(spacing: theme.spacing.stack.tight) {
            Button {
                configuration.onDecrement()
            } label: {
                Image(systemName: "minus")
                    .frame(width: theme.sizing.app.controlHeight, height: theme.sizing.app.controlHeight)
            }
            .buttonStyle(.ghost)
            .disabled(configuration.value <= configuration.range.lowerBound)

            Text("\(configuration.value)")
                .font(theme.typography.app.label.font)
                .foregroundStyle(theme.colors.text.primary)
                .frame(minWidth: theme.sizing.app.controlMinWidth * 0.5)

            Button {
                configuration.onIncrement()
            } label: {
                Image(systemName: "plus")
                    .frame(width: theme.sizing.app.controlHeight, height: theme.sizing.app.controlHeight)
            }
            .buttonStyle(.ghost)
            .disabled(configuration.value >= configuration.range.upperBound)
        }
    }
}

public extension DSStepperStyle where Self == InlineStepperStyle {
    static var inline: InlineStepperStyle { .init() }
}
