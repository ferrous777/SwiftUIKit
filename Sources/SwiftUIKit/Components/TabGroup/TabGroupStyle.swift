import SwiftUI

// MARK: - Configuration

public struct TabItem: Identifiable, Hashable, Sendable {
    public let id: String
    public let title: String
    public let symbol: String?

    public init(id: String, title: String, symbol: String? = nil) {
        self.id = id
        self.title = title
        self.symbol = symbol
    }
}

public struct TabGroupConfiguration {
    public let selection: String
    public let tabs: [TabItem]
    public let isLoading: Bool
    public let content: AnyView
    public let onSelect: (String) -> Void

    public init(
        selection: String,
        tabs: [TabItem],
        isLoading: Bool,
        content: AnyView,
        onSelect: @escaping (String) -> Void
    ) {
        self.selection = selection
        self.tabs = tabs
        self.isLoading = isLoading
        self.content = content
        self.onSelect = onSelect
    }
}

// MARK: - Style Protocol

public protocol TabGroupStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = TabGroupConfiguration
}

public struct ComposedTabGroupStyle<Base: TabGroupStyle, each Layer: TabGroupStyle>: TabGroupStyle {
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

private struct ResolvedTabGroupStyle<S: TabGroupStyle>: View {
    let style: S
    let configuration: TabGroupConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension TabGroupStyle {
    @MainActor
    func resolve(configuration: TabGroupConfiguration) -> AnyView {
        AnyView(ResolvedTabGroupStyle(style: self, configuration: configuration))
    }

    func then<each Other: TabGroupStyle>(_ others: repeat each Other) -> some TabGroupStyle {
        ComposedTabGroupStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var tabGroupStyle: any TabGroupStyle = SegmentedTabGroupStyle()
}

public extension View {
    func tabGroupStyle(_ style: some TabGroupStyle) -> some View {
        environment(\.tabGroupStyle, style)
    }
}
