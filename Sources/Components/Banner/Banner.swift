import SwiftUI

@MainActor
public struct Banner<Icon: View, Message: View, Action: View>: View {
    @Environment(\.bannerStyle) private var style
    @Environment(\.theme) private var theme

    @Binding private var isVisible: Bool

    private let intent: any BannerIntent
    private let icon: Icon
    private let message: Message
    private let action: Action
    private let autoDismiss: Bool

    public init(
        isVisible: Binding<Bool>,
        intent: any BannerIntent = InfoBannerIntent(),
        autoDismiss: Bool = false,
        @ViewBuilder icon: () -> Icon,
        @ViewBuilder message: () -> Message,
        @ViewBuilder action: () -> Action
    ) {
        _isVisible = isVisible
        self.intent = intent
        self.autoDismiss = autoDismiss
        self.icon = icon()
        self.message = message()
        self.action = action()
    }

    public var body: some View {
        let configuration = BannerConfiguration(
            isVisible: isVisible,
            intent: intent,
            icon: AnyView(icon),
            message: message,
            action: AnyView(action)
        )

        style
            .resolve(configuration: configuration)
            .task(id: isVisible) {
                guard autoDismiss, isVisible else { return }
                do {
                    let dismissDelay = await MainActor.run { theme.motion.bannerAutoDismiss }
                    try await Task.sleep(for: dismissDelay)
                    await MainActor.run {
                        withAnimation(theme.motion.standard) {
                            isVisible = false
                        }
                    }
                } catch {
                    // Cancellation is expected when visibility changes.
                }
            }
    }
}

public extension Banner where Action == EmptyView {
    init(
        isVisible: Binding<Bool>,
        intent: any BannerIntent = InfoBannerIntent(),
        autoDismiss: Bool = false,
        @ViewBuilder icon: () -> Icon,
        @ViewBuilder message: () -> Message
    ) {
        self.init(
            isVisible: isVisible,
            intent: intent,
            autoDismiss: autoDismiss,
            icon: icon,
            message: message,
            action: { EmptyView() }
        )
    }
}
