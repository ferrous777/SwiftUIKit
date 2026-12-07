import SwiftUI

// MARK: - Public View

@MainActor
public struct ProgressIndicator<Label: View>: View {
    @Environment(\.progressIndicatorStyle) private var style

    private let isIndeterminate: Bool
    private let progressStream: AsyncStream<Double>?
    private let label: AnyView?

    @State private var progress: Double

    public init(
        progress: Double = 0,
        isIndeterminate: Bool = false,
        progressStream: AsyncStream<Double>? = nil,
        @ViewBuilder label: () -> Label
    ) {
        self._progress = State(initialValue: min(max(progress, 0), 1))
        self.isIndeterminate = isIndeterminate
        self.progressStream = progressStream
        self.label = AnyView(label())
    }

    public var body: some View {
        let configuration = ProgressIndicatorConfiguration(
            progress: progress,
            isIndeterminate: isIndeterminate,
            label: label
        )

        style
            .resolve(configuration: configuration)
            .task {
                guard let progressStream else { return }
                for await value in progressStream {
                    await MainActor.run {
                        progress = min(max(value, 0), 1)
                    }
                }
            }
    }
}

public extension ProgressIndicator where Label == EmptyView {
    init(
        progress: Double = 0,
        isIndeterminate: Bool = false,
        progressStream: AsyncStream<Double>? = nil
    ) {
        self.init(
            progress: progress,
            isIndeterminate: isIndeterminate,
            progressStream: progressStream,
            label: { EmptyView() }
        )
    }
}

public extension ProgressIndicator where Label == EmptyView {
    /// Progress as a count out of a total, such as 3 of 10. A zero total shows no progress.
    init(value: Double, total: Double) {
        self.init(progress: total > 0 ? value / total : 0)
    }

    /// An indicator for work with no known length.
    static var loading: ProgressIndicator {
        ProgressIndicator(isIndeterminate: true)
    }
}
