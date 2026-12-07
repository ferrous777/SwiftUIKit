import SwiftUI

/// An SF Symbol coloured by meaning.
@MainActor
public struct Icon: View, TestableComponent {
    @Environment(\.theme) private var theme

    public enum Semantic: Sendable, Equatable {
        case success
        case error
        case warning
        case info
        case primary
        case secondary
        case custom(Color)
    }

    private let systemName: String
    private let semantic: Semantic
    private let size: CGFloat?

    /// - Parameter size: Point size. `nil` uses the theme's icon size.
    public init(_ systemName: String, semantic: Semantic = .info, size: CGFloat? = nil) {
        self.systemName = systemName
        self.semantic = semantic
        self.size = size
    }

    public var body: some View {
        Image(systemName: systemName)
            .font(.system(size: size ?? theme.sizing.app.icon))
            .foregroundStyle(Self.color(for: semantic, in: theme))
    }

    static func color(for semantic: Semantic, in theme: any Theme) -> Color {
        let colors = theme.colors
        switch semantic {
        case .success: return colors.feedback.success.onSurface
        case .error: return colors.feedback.danger.onSurface
        case .warning: return colors.feedback.warning.onSurface
        case .info: return colors.feedback.info.onSurface
        case .primary: return colors.icon.primary
        case .secondary: return colors.icon.secondary
        case .custom(let color): return color
        }
    }

    public static func success(_ systemName: String = "checkmark.circle.fill", size: CGFloat? = nil) -> Icon {
        Icon(systemName, semantic: .success, size: size)
    }

    public static func error(_ systemName: String = "xmark.circle.fill", size: CGFloat? = nil) -> Icon {
        Icon(systemName, semantic: .error, size: size)
    }

    public static func warning(_ systemName: String = "exclamationmark.triangle.fill", size: CGFloat? = nil) -> Icon {
        Icon(systemName, semantic: .warning, size: size)
    }

    public static func info(_ systemName: String = "info.circle.fill", size: CGFloat? = nil) -> Icon {
        Icon(systemName, semantic: .info, size: size)
    }

    public struct TestableState: Equatable, Sendable {
        public let systemName: String
        public let semantic: Semantic
        public let size: CGFloat?
    }

    public var testableState: TestableState {
        TestableState(systemName: systemName, semantic: semantic, size: size)
    }
}
