import SwiftUI

@MainActor
public struct Card<Header: View, Content: View, Footer: View>: View {
    @Environment(\.cardStyle) private var style

    private let header: Header
    private let content: Content
    private let footer: Footer
    private let loader: (@Sendable () async -> Void)?

    @State private var isLoading = false

    public init(
        loader: (@Sendable () async -> Void)? = nil,
        @ViewBuilder header: () -> Header,
        @ViewBuilder content: () -> Content,
        @ViewBuilder footer: () -> Footer
    ) {
        self.loader = loader
        self.header = header()
        self.content = content()
        self.footer = footer()
    }

    public var body: some View {
        let configuration = CardConfiguration(
            isLoading: isLoading,
            header: AnyView(header),
            content: content,
            footer: AnyView(footer)
        )

        style
            .resolve(configuration: configuration)
            .task {
                guard let loader else { return }
                await MainActor.run {
                    isLoading = true
                }
                await loader()
                await MainActor.run {
                    isLoading = false
                }
            }
    }
}

public extension Card where Header == EmptyView, Footer == EmptyView {
    init(loader: (@Sendable () async -> Void)? = nil, @ViewBuilder content: () -> Content) {
        self.init(loader: loader, header: { EmptyView() }, content: content, footer: { EmptyView() })
    }
}
