import SwiftUI

public struct SegmentedStepperStyle: DSStepperStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            configuration.label
                .foregroundStyle(theme.colors.text.secondary)
                .font(theme.typography.app.label.font)

            HStack(spacing: theme.spacing.stack.tight) {
                Button {
                    configuration.onDecrement()
                } label: {
                    Image(systemName: "minus")
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: theme.sizing.app.controlHeight)
                }
                .buttonStyle(.secondary)
                .disabled(configuration.value <= configuration.range.lowerBound)

                Text("\(configuration.value)")
                    .font(theme.typography.app.body.font)
                    .foregroundStyle(theme.colors.text.primary)
                    .frame(minWidth: theme.sizing.app.controlMinWidth * 0.6)

                Button {
                    configuration.onIncrement()
                } label: {
                    Image(systemName: "plus")
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: theme.sizing.app.controlHeight)
                }
                .buttonStyle(.secondary)
                .disabled(configuration.value >= configuration.range.upperBound)
            }
        }
        .padding(theme.spacing.inset.regular)
        .background(theme.colors.surface.secondary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

public extension DSStepperStyle where Self == SegmentedStepperStyle {
    static var segmented: SegmentedStepperStyle { .init() }
}
