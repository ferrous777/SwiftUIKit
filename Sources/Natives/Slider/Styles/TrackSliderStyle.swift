import SwiftUI

public struct TrackSliderStyle: DSSliderStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        Slider(
            value: Binding(
                get: { configuration.value },
                set: { configuration.onSetValue($0) }
            ),
            in: configuration.range,
            onEditingChanged: { configuration.onEditingChanged($0) }
        )
        .tint(theme.colors.fill.primary)
    }
}

public extension DSSliderStyle where Self == TrackSliderStyle {
    static var track: TrackSliderStyle { .init() }
}
