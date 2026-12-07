import SwiftUI

public struct DSStepperConfiguration {
    public let value: Int
    public let range: ClosedRange<Int>
    public let label: AnyView
    public let onIncrement: @MainActor () -> Void
    public let onDecrement: @MainActor () -> Void

    public init(
        value: Int,
        range: ClosedRange<Int>,
        label: AnyView,
        onIncrement: @escaping @MainActor () -> Void,
        onDecrement: @escaping @MainActor () -> Void
    ) {
        self.value = value
        self.range = range
        self.label = label
        self.onIncrement = onIncrement
        self.onDecrement = onDecrement
    }
}

public protocol DSStepperStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = DSStepperConfiguration
}

public struct ComposedDSStepperStyle<Base: DSStepperStyle, each Layer: DSStepperStyle>: DSStepperStyle {
    private var base: Base
    private var layers: (repeat each Layer)

    public init(base: Base, layers: repeat each Layer) {
        self.base = base
        self.layers = (repeat each layers)
    }

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        ZStack {
            ForEach(Array(renderedLayerViews(configuration: configuration).enumerated()), id: \.offset) { entry in
                entry.element
            }
        }
    }

    @MainActor
    private func renderedLayerViews(configuration: Configuration) -> [AnyView] {
        var renderedLayers: [AnyView] = [AnyView(base.makeBody(configuration: configuration))]
        for layer in repeat each layers {
            renderedLayers.append(AnyView(layer.makeBody(configuration: configuration)))
        }
        return renderedLayers
    }
}

private struct ResolvedDSStepperStyle<S: DSStepperStyle>: View {
    let style: S
    let configuration: DSStepperConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension DSStepperStyle {
    @MainActor
    func resolve(configuration: DSStepperConfiguration) -> AnyView {
        AnyView(ResolvedDSStepperStyle(style: self, configuration: configuration))
    }

    func then<each Other: DSStepperStyle>(_ others: repeat each Other) -> some DSStepperStyle {
        ComposedDSStepperStyle(base: self, layers: repeat each others)
    }
}

public extension EnvironmentValues {
    @Entry var dsStepperStyle: any DSStepperStyle = InlineStepperStyle()
}

public extension View {
    func dsStepperStyle(_ style: some DSStepperStyle) -> some View {
        environment(\.dsStepperStyle, style)
    }
}
