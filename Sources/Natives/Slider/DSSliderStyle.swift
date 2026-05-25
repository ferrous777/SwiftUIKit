import SwiftUI

// MARK: - Configuration

public struct DSSliderConfiguration: Sendable {
    public let value: Double
    public let range: ClosedRange<Double>
    public let onSetValue: @MainActor (Double) -> Void
    public let onEditingChanged: @MainActor (Bool) -> Void

    public init(
        value: Double,
        range: ClosedRange<Double>,
        onSetValue: @escaping @MainActor (Double) -> Void,
        onEditingChanged: @escaping @MainActor (Bool) -> Void
    ) {
        self.value = value
        self.range = range
        self.onSetValue = onSetValue
        self.onEditingChanged = onEditingChanged
    }
}

// MARK: - Style Protocol

public protocol DSSliderStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = DSSliderConfiguration
}

public struct ComposedDSSliderStyle<Base: DSSliderStyle, each Layer: DSSliderStyle>: DSSliderStyle {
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

// MARK: - Resolved Style

private struct ResolvedDSSliderStyle<S: DSSliderStyle>: View {
    let style: S
    let configuration: DSSliderConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension DSSliderStyle {
    @MainActor
    func resolve(configuration: DSSliderConfiguration) -> AnyView {
        AnyView(ResolvedDSSliderStyle(style: self, configuration: configuration))
    }

    func then<each Other: DSSliderStyle>(_ others: repeat each Other) -> some DSSliderStyle {
        ComposedDSSliderStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var dsSliderStyle: any DSSliderStyle = TrackSliderStyle()
}

public extension View {
    func dsSliderStyle(_ style: some DSSliderStyle) -> some View {
        environment(\.dsSliderStyle, style)
    }
}
