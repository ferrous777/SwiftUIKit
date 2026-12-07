import SwiftUI

// MARK: - Configuration

public enum NudgePlacement: String, Sendable {
    case top
    case bottom
    case leading
    case trailing
}

public struct NudgeConfiguration {
    public let isPresented: Bool
    public let placement: NudgePlacement
    public let label: AnyView

    public init<Label: View>(isPresented: Bool, placement: NudgePlacement, label: Label) {
        self.isPresented = isPresented
        self.placement = placement
        self.label = AnyView(label)
    }
}

// MARK: - Style Protocol

public protocol NudgeStyle: DynamicProperty {
    associatedtype Body: View
    @MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
    typealias Configuration = NudgeConfiguration
}

public struct ComposedNudgeStyle<Base: NudgeStyle, each Layer: NudgeStyle>: NudgeStyle {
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

private struct ResolvedNudgeStyle<S: NudgeStyle>: View {
    let style: S
    let configuration: NudgeConfiguration

    var body: some View {
        style.makeBody(configuration: configuration)
    }
}

public extension NudgeStyle {
    @MainActor
    func resolve(configuration: NudgeConfiguration) -> AnyView {
        AnyView(ResolvedNudgeStyle(style: self, configuration: configuration))
    }

    func then<each Other: NudgeStyle>(_ others: repeat each Other) -> some NudgeStyle {
        ComposedNudgeStyle(base: self, layers: repeat each others)
    }
}

// MARK: - Environment

public extension EnvironmentValues {
    @Entry var nudgeStyle: any NudgeStyle = FloatingNudgeStyle()
}

public extension View {
    func nudgeStyle(_ style: some NudgeStyle) -> some View {
        environment(\.nudgeStyle, style)
    }
}
