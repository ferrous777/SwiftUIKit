import SwiftUI

// MARK: - Public View

@MainActor
public struct ToolTip<Host: View, Label: View>: View {
    @Environment(\.toolTipStyle) private var style
    @Environment(\.theme) private var theme

    @Binding private var isVisible: Bool

    private let placement: ToolTipPlacement
    private let host: Host
    private let label: Label

    @State private var delayedVisibility = false

    public init(
        isVisible: Binding<Bool>,
        placement: ToolTipPlacement = .top,
        @ViewBuilder host: () -> Host,
        @ViewBuilder label: () -> Label
    ) {
        _isVisible = isVisible
        self.placement = placement
        self.host = host()
        self.label = label()
    }

    public var body: some View {
        let configuration = ToolTipConfiguration(
            isVisible: delayedVisibility,
            placement: placement,
            host: AnyView(host),
            label: AnyView(label)
        )

        style
            .resolve(configuration: configuration)
            .task(id: isVisible) {
                do {
                    try await Task.sleep(for: theme.motion.tooltipDelay)
                    await MainActor.run {
                        withAnimation(theme.motion.subtle) {
                            delayedVisibility = isVisible
                        }
                    }
                } catch {
                    // Cancellation is expected when visibility changes quickly.
                }
            }
    }
}
