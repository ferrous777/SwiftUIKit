import SwiftUI

@MainActor
public struct DSSlider: View {
    @Environment(\.dsSliderStyle) private var style

    @Binding private var value: Double
    private let range: ClosedRange<Double>
    private let onEditingChanged: @MainActor (Bool) -> Void

    public init(
        value: Binding<Double>,
        in range: ClosedRange<Double> = 0...1,
        onEditingChanged: @escaping @MainActor (Bool) -> Void = { _ in }
    ) {
        _value = value
        self.range = range
        self.onEditingChanged = onEditingChanged
    }

    public var body: some View {
        let configuration = DSSliderConfiguration(
            value: value,
            range: range,
            onSetValue: { newValue in
                value = newValue
            },
            onEditingChanged: onEditingChanged
        )

        style.resolve(configuration: configuration)
    }
}
