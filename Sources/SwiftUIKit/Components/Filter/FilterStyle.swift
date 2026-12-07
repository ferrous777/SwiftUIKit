import SwiftUI

// MARK: - Configuration

public struct FilterOption: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}

public struct FilterConfiguration {
    public let selection: Set<String>
    public let options: [FilterOption]
    public let isLoading: Bool
    public let onToggle: (String) -> Void

    public init(
        selection: Set<String>,
        options: [FilterOption],
        isLoading: Bool,
        onToggle: @escaping (String) -> Void
    ) {
        self.selection = selection
        self.options = options
        self.isLoading = isLoading
        self.onToggle = onToggle
    }
}

// MARK: - Style Protocol

public protocol FilterStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = FilterConfiguration
}

public struct ComposedFilterStyle<Base: FilterStyle, each Layer: FilterStyle>: FilterStyle {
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

private struct ResolvedFilterStyle<S: FilterStyle>: View {
    let style: S
    let configuration: FilterConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension FilterStyle {
    @MainActor
    func resolve(configuration: FilterConfiguration) -> AnyView {
        AnyView(ResolvedFilterStyle(style: self, configuration: configuration))
    }

    func then<each Other: FilterStyle>(_ others: repeat each Other) -> some FilterStyle {
        ComposedFilterStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var filterStyle: any FilterStyle = MinimalFilterStyle()
}

public extension View {
    func filterStyle(_ style: some FilterStyle) -> some View {
        environment(\.filterStyle, style)
    }
}