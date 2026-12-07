import SwiftUI

/// A progress bar with a count beneath it, such as "3 / 10" and "30%".
@MainActor
public struct ProgressDisplay: View, TestableComponent {
    @Environment(\.theme) private var theme

    private let current: Int
    private let total: Int
    private let showPercentage: Bool
    private let label: String?

    public init(current: Int, total: Int, showPercentage: Bool = true, label: String? = nil) {
        self.current = current
        self.total = total
        self.showPercentage = showPercentage
        self.label = label
    }

    /// Progress from 0 to 1. Zero when there is nothing to count.
    public var fraction: Double {
        guard total > 0 else { return 0 }
        return min(max(Double(current) / Double(total), 0), 1)
    }

    public var percentage: Int {
        Int((fraction * 100).rounded(.down))
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            if let label {
                Text(label).textStyle(.caption, color: .secondary)
            }

            ProgressIndicator(progress: fraction)
                .id(fraction)

            HStack {
                Text("\(current) / \(total)").textStyle(.caption, color: .secondary)
                if showPercentage {
                    Spacer()
                    Text("\(percentage)%").textStyle(.caption, color: .secondary)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label ?? "Progress")
        .accessibilityValue("\(current) of \(total)")
    }

    public struct TestableState: Equatable, Sendable {
        public let current: Int
        public let total: Int
        public let percentage: Int
        public let label: String?
    }

    public var testableState: TestableState {
        TestableState(current: current, total: total, percentage: percentage, label: label)
    }
}
