import SwiftUI

public struct BarProgressViewStyle: ProgressViewStyle {
    @Environment(\.theme) private var theme

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let value = configuration.fractionCompleted ?? 0

        return VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            if let label = configuration.label {
                label
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.secondary)
            }

            GeometryReader { proxy in
                let trackHeight = max(8, theme.sizing.app.controlHeight * 0.2)
                let clamped = min(max(CGFloat(value), 0), 1)

                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                        .fill(theme.colors.fill.secondary)
                        .frame(height: trackHeight)

                    RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                        .fill(theme.colors.fill.primary)
                        .frame(width: clamped * proxy.size.width, height: trackHeight)
                }
            }
            .frame(height: max(8, theme.sizing.app.controlHeight * 0.2))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                    .stroke(theme.colors.border.subtle, lineWidth: 1)
            )
            .animation(theme.motion.standard, value: value)

            if let currentValueLabel = configuration.currentValueLabel {
                currentValueLabel
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.secondary)
            }
        }
        .frame(minHeight: theme.sizing.app.controlHeight)
    }
}

public struct CircularProgressViewStyle: ProgressViewStyle {
    @Environment(\.theme) private var theme

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        let value = configuration.fractionCompleted ?? 0.35

        return VStack(spacing: theme.spacing.stack.tight) {
            ZStack {
                Circle()
                    .stroke(theme.colors.fill.secondary, lineWidth: 6)

                Circle()
                    .trim(from: 0, to: min(max(value, 0.05), 1.0))
                    .stroke(theme.colors.fill.primary, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(theme.motion.standard, value: value)
            }
            .frame(width: theme.sizing.app.controlHeight * 1.4, height: theme.sizing.app.controlHeight * 1.4)

            if let label = configuration.label {
                label
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.secondary)
            }
        }
        .frame(minWidth: theme.sizing.app.controlMinWidth, minHeight: theme.sizing.app.controlMinWidth)
    }
}

public extension ProgressViewStyle where Self == BarProgressViewStyle {
    static var bar: BarProgressViewStyle { .init() }
}

public extension ProgressViewStyle where Self == CircularProgressViewStyle {
    static var circular: CircularProgressViewStyle { .init() }
}
