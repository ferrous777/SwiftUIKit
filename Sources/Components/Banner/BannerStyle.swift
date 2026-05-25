import SwiftUI

public protocol BannerIntent: Sendable {
    func feedback(in colors: any SemanticColors) -> SemanticFeedbackPair
}

public struct InfoBannerIntent: BannerIntent {
    public init() {}
    public func feedback(in colors: any SemanticColors) -> SemanticFeedbackPair { colors.feedback.info }
}

public struct SuccessBannerIntent: BannerIntent {
    public init() {}
    public func feedback(in colors: any SemanticColors) -> SemanticFeedbackPair { colors.feedback.success }
}

public struct WarningBannerIntent: BannerIntent {
    public init() {}
    public func feedback(in colors: any SemanticColors) -> SemanticFeedbackPair { colors.feedback.warning }
}

public struct DangerBannerIntent: BannerIntent {
    public init() {}
    public func feedback(in colors: any SemanticColors) -> SemanticFeedbackPair { colors.feedback.danger }
}

public struct BannerConfiguration {
    public let isVisible: Bool
    public let intent: any BannerIntent
    public let icon: AnyView
    public let message: AnyView
    public let action: AnyView?

    public init<Message: View>(
        isVisible: Bool,
        intent: any BannerIntent,
        icon: AnyView,
        message: Message,
        action: AnyView?
    ) {
        self.isVisible = isVisible
        self.intent = intent
        self.icon = icon
        self.message = AnyView(message)
        self.action = action
    }
}

public protocol BannerStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = BannerConfiguration
}

public struct ComposedBannerStyle<Base: BannerStyle, each Layer: BannerStyle>: BannerStyle {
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

private struct ResolvedBannerStyle<S: BannerStyle>: View {
    let style: S
    let configuration: BannerConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension BannerStyle {
    @MainActor
    func resolve(configuration: BannerConfiguration) -> AnyView {
        AnyView(ResolvedBannerStyle(style: self, configuration: configuration))
    }

    func then<each Other: BannerStyle>(_ others: repeat each Other) -> some BannerStyle {
        ComposedBannerStyle(base: self, layers: repeat each others)
    }
}

public extension EnvironmentValues {
    @Entry var bannerStyle: any BannerStyle = InlineBannerStyle()
}

public extension View {
    func bannerStyle(_ style: some BannerStyle) -> some View {
        environment(\.bannerStyle, style)
    }
}
