import SwiftUI

// MARK: - Public View

@MainActor
public struct Filter: View {
    @Environment(\.filterStyle) private var style

    @Binding private var selection: Set<String>

    private let initialOptions: [FilterOption]
    private let optionsLoader: (@Sendable () async -> [FilterOption])?

    @State private var options: [FilterOption]
    @State private var isLoading = false

    public init(
        selection: Binding<Set<String>>,
        options: [FilterOption],
        optionsLoader: (@Sendable () async -> [FilterOption])? = nil
    ) {
        _selection = selection
        self.initialOptions = options
        self.optionsLoader = optionsLoader
        _options = State(initialValue: options)
    }

    public var body: some View {
        let configuration = FilterConfiguration(
            selection: selection,
            options: options,
            isLoading: isLoading,
            onToggle: { id in
                if selection.contains(id) {
                    selection.remove(id)
                } else {
                    selection.insert(id)
                }
            }
        )

        style
            .resolve(configuration: configuration)
            .task {
                options = initialOptions
                guard let optionsLoader else { return }
                await MainActor.run {
                    isLoading = true
                }
                let loaded = await optionsLoader()
                await MainActor.run {
                    options = loaded
                    selection = selection.intersection(Set(loaded.map(\.id)))
                    isLoading = false
                }
            }
    }
}