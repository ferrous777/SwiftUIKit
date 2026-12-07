import SwiftUI

// MARK: - Configuration

public enum ToolTipPlacement: String, Sendable {
    case top
    case bottom
    case leading
    case trailing
}

public struct ToolTipConfiguration {
    public let isVisible: Bool
    public let placement: ToolTipPlacement
    public let host: AnyView
    public let label: AnyView

    public init(isVisible: Bool, placement: ToolTipPlacement, host: AnyView, label: AnyView) {
        self.isVisible = isVisible
        self.placement = placement
        self.host = host
        self.label = label
    }
}

// MARK: - Style Protocol

public protocol ToolTipStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = ToolTipConfiguration
}

public struct ComposedToolTipStyle<Base: ToolTipStyle, each Layer: ToolTipStyle>: ToolTipStyle {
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

private struct ResolvedToolTipStyle<S: ToolTipStyle>: View {
    let style: S
    let configuration: ToolTipConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension ToolTipStyle {
    @MainActor
    func resolve(configuration: ToolTipConfiguration) -> AnyView {
        AnyView(ResolvedToolTipStyle(style: self, configuration: configuration))
    }

    func then<each Other: ToolTipStyle>(_ others: repeat each Other) -> some ToolTipStyle {
        ComposedToolTipStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var toolTipStyle: any ToolTipStyle = MinimalToolTipStyle()
}

public extension View {
    func toolTipStyle(_ style: some ToolTipStyle) -> some View {
        environment(\.toolTipStyle, style)
    }
}
