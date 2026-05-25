import SwiftUI

public struct DSNavigationLinkConfiguration {
    public let destination: AnyView
    public let label: AnyView

    public init(destination: AnyView, label: AnyView) {
        self.destination = destination
        self.label = label
    }
}

public protocol DSNavigationLinkStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = DSNavigationLinkConfiguration
}

public struct ComposedDSNavigationLinkStyle<Base: DSNavigationLinkStyle, each Layer: DSNavigationLinkStyle>: DSNavigationLinkStyle {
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

private struct ResolvedDSNavigationLinkStyle<S: DSNavigationLinkStyle>: View {
    let style: S
    let configuration: DSNavigationLinkConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension DSNavigationLinkStyle {
    @MainActor
    func resolve(configuration: DSNavigationLinkConfiguration) -> AnyView {
        AnyView(ResolvedDSNavigationLinkStyle(style: self, configuration: configuration))
    }

    func then<each Other: DSNavigationLinkStyle>(_ others: repeat each Other) -> some DSNavigationLinkStyle {
        ComposedDSNavigationLinkStyle(base: self, layers: repeat each others)
    }
}

public extension EnvironmentValues {
    @Entry var dsNavigationLinkStyle: any DSNavigationLinkStyle = RowNavigationLinkStyle()
}

public extension View {
    func dsNavigationLinkStyle(_ style: some DSNavigationLinkStyle) -> some View {
        environment(\.dsNavigationLinkStyle, style)
    }
}
