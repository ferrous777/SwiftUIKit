import SwiftUI

public struct SegmentedSliderStyle: DSSliderStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            Slider(
                value: Binding(
                    get: { configuration.value },
                    set: { configuration.onSetValue($0) }
                ),
                in: configuration.range,
                onEditingChanged: { configuration.onEditingChanged($0) }
            )
            .tint(theme.colors.fill.primary)

            GeometryReader { proxy in
                let ticks = 5
                HStack(spacing: 0) {
                    ForEach(0..<ticks, id: \.self) { index in
                        Rectangle()
                            .fill(theme.colors.border.subtle)
                            .frame(width: 1, height: 6)
                        if index < ticks - 1 {
                            Spacer()
                        }
                    }
                }
                .frame(width: proxy.size.width)
            }
            .frame(height: 6)
        }
        .padding(theme.spacing.inset.compact)
        .background(theme.colors.surface.secondary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

public extension DSSliderStyle where Self == SegmentedSliderStyle {
    static var segmented: SegmentedSliderStyle { .init() }
}
