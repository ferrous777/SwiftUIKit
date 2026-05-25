import SwiftUI

// MARK: - Configuration

public struct CardConfiguration {
    public let isLoading: Bool
    public let header: AnyView?
    public let content: AnyView
    public let footer: AnyView?

    public init<Content: View>(
        isLoading: Bool,
        header: AnyView?,
        content: Content,
        footer: AnyView?
    ) {
        self.isLoading = isLoading
        self.header = header
        self.content = AnyView(content)
        self.footer = footer
    }
}

// MARK: - Style Protocol

public protocol CardStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = CardConfiguration
}

public struct ComposedCardStyle<Base: CardStyle, each Layer: CardStyle>: CardStyle {
    private var base: Base
    private var layers: (repeat each Layer)

    public init(base: Base, layers: repeat each Layer) {
        self.base = base
        self.layers = (repeat each layers)
    }

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        // Last style in the stack wins for layout. Earlier styles still render.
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

private struct ResolvedCardStyle<S: CardStyle>: View {
    let style: S
    let configuration: CardConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension CardStyle {
    @MainActor
    func resolve(configuration: CardConfiguration) -> AnyView {
        AnyView(ResolvedCardStyle(style: self, configuration: configuration))
    }

    func then<each Other: CardStyle>(_ others: repeat each Other) -> some CardStyle {
        ComposedCardStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var cardStyle: any CardStyle = ElevatedCardStyle()
}

public extension View {
    func cardStyle(_ style: some CardStyle) -> some View {
        environment(\.cardStyle, style)
    }
}
