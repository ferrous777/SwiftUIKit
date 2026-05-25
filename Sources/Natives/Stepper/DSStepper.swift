import SwiftUI

@MainActor
public struct DSStepper<Label: View>: View {
    @Environment(\.dsStepperStyle) private var style

    @Binding private var value: Int
    private let range: ClosedRange<Int>
    private let label: Label

    public init(
        value: Binding<Int>,
        in range: ClosedRange<Int> = 0...10,
        @ViewBuilder label: () -> Label
    ) {
        _value = value
        self.range = range
        self.label = label()
    }

    public var body: some View {
        let configuration = DSStepperConfiguration(
            value: value,
            range: range,
            label: AnyView(label),
            onIncrement: {
                guard value < range.upperBound else { return }
                value += 1
            },
            onDecrement: {
                guard value > range.lowerBound else { return }
                value -= 1
            }
        )

        style.resolve(configuration: configuration)
    }
}
