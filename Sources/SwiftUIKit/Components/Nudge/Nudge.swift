import SwiftUI

// MARK: - Public View

@MainActor
public struct Nudge<Label: View>: View {
    @Environment(\.nudgeStyle) private var style

    @Binding private var isPresented: Bool

    private let placement: NudgePlacement
    private let onImpression: (@Sendable () async -> Void)?
    private let label: Label

    public init(
        isPresented: Binding<Bool>,
        placement: NudgePlacement = .top,
        onImpression: (@Sendable () async -> Void)? = nil,
        @ViewBuilder label: () -> Label
    ) {
        _isPresented = isPresented
        self.placement = placement
        self.onImpression = onImpression
        self.label = label()
    }

    public var body: some View {
        let configuration = NudgeConfiguration(
            isPresented: isPresented,
            placement: placement,
            label: label
        )

        style
            .resolve(configuration: configuration)
            .task(id: isPresented) {
                guard isPresented, let onImpression else { return }
                await onImpression()
            }
    }
}
