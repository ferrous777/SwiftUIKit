import SwiftUI

// MARK: - Public View

@MainActor
public struct TabGroup<Content: View>: View {
    @Environment(\.tabGroupStyle) private var style

    @Binding private var selection: String

    private let tabs: [TabItem]
    private let contentLoader: (@Sendable (String) async -> Void)?
    private let content: (TabItem) -> Content

    @State private var isLoading = false

    public init(
        selection: Binding<String>,
        tabs: [TabItem],
        contentLoader: (@Sendable (String) async -> Void)? = nil,
        @ViewBuilder content: @escaping (TabItem) -> Content
    ) {
        _selection = selection
        self.tabs = tabs
        self.contentLoader = contentLoader
        self.content = content
    }

    public var body: some View {
        let selectedTab = tabs.first(where: { $0.id == selection }) ?? tabs.first

        Group {
            if let selectedTab {
                let configuration = TabGroupConfiguration(
                    selection: selection,
                    tabs: tabs,
                    isLoading: isLoading,
                    content: AnyView(content(selectedTab)),
                    onSelect: { selection = $0 }
                )

                style
                    .resolve(configuration: configuration)
            } else {
                EmptyView()
            }
        }
        .task(id: selection) {
            guard let contentLoader else { return }
            await MainActor.run {
                isLoading = true
            }
            await contentLoader(selection)
            await MainActor.run {
                isLoading = false
            }
        }
    }
}
