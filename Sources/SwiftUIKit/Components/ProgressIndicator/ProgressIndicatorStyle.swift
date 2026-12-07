import SwiftUI

// MARK: - Configuration

public struct ProgressIndicatorConfiguration {
    public let progress: Double
    public let isIndeterminate: Bool
    public let label: AnyView?

    public init(progress: Double, isIndeterminate: Bool, label: AnyView?) {
        self.progress = min(max(progress, 0), 1)
        self.isIndeterminate = isIndeterminate
        self.label = label
    }
}

// MARK: - Style Protocol

public protocol ProgressIndicatorStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = ProgressIndicatorConfiguration
}

public struct ComposedProgressIndicatorStyle<Base: ProgressIndicatorStyle, each Layer: ProgressIndicatorStyle>: ProgressIndicatorStyle {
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

private struct ResolvedProgressIndicatorStyle<S: ProgressIndicatorStyle>: View {
    let style: S
    let configuration: ProgressIndicatorConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension ProgressIndicatorStyle {
    @MainActor
    func resolve(configuration: ProgressIndicatorConfiguration) -> AnyView {
        AnyView(ResolvedProgressIndicatorStyle(style: self, configuration: configuration))
    }

    func then<each Other: ProgressIndicatorStyle>(_ others: repeat each Other) -> some ProgressIndicatorStyle {
        ComposedProgressIndicatorStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var progressIndicatorStyle: any ProgressIndicatorStyle = MinimalProgressIndicatorStyle()
}

public extension View {
    func progressIndicatorStyle(_ style: some ProgressIndicatorStyle) -> some View {
        environment(\.progressIndicatorStyle, style)
    }
}
