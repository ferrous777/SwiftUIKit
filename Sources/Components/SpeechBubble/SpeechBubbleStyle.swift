import SwiftUI

// MARK: - Configuration

public enum SpeechBubbleSender: String, Sendable {
    case incoming
    case outgoing
}

public struct SpeechBubbleConfiguration {
    public let sender: SpeechBubbleSender
    public let text: String
    public let isTyping: Bool
    public let avatar: AnyView?
    public let timestamp: AnyView?

    public init(
        sender: SpeechBubbleSender,
        text: String,
        isTyping: Bool,
        avatar: AnyView?,
        timestamp: AnyView?
    ) {
        self.sender = sender
        self.text = text
        self.isTyping = isTyping
        self.avatar = avatar
        self.timestamp = timestamp
    }
}

// MARK: - Style Protocol

public protocol SpeechBubbleStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = SpeechBubbleConfiguration
}

public struct ComposedSpeechBubbleStyle<Base: SpeechBubbleStyle, each Layer: SpeechBubbleStyle>: SpeechBubbleStyle {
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

private struct ResolvedSpeechBubbleStyle<S: SpeechBubbleStyle>: View {
    let style: S
    let configuration: SpeechBubbleConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension SpeechBubbleStyle {
    @MainActor
    func resolve(configuration: SpeechBubbleConfiguration) -> AnyView {
        AnyView(ResolvedSpeechBubbleStyle(style: self, configuration: configuration))
    }

    func then<each Other: SpeechBubbleStyle>(_ others: repeat each Other) -> some SpeechBubbleStyle {
        ComposedSpeechBubbleStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var speechBubbleStyle: any SpeechBubbleStyle = MinimalSpeechBubbleStyle()
}

public extension View {
    func speechBubbleStyle(_ style: some SpeechBubbleStyle) -> some View {
        environment(\.speechBubbleStyle, style)
    }
}
