import SwiftUI

/// The role a piece of text plays. Each maps to a typography token in the theme.
public enum DSTextStyle: Sendable, CaseIterable {
    case display
    case headline
    case title
    case body
    case bodyEmphasis
    case caption
    case label
    case footnote

    public func font(in theme: any Theme) -> Font {
        token(in: theme).font
    }

    func token(in theme: any Theme) -> SemanticFontToken {
        let type = theme.typography.app
        switch self {
        case .display:
            return type.display
        case .headline:
            // Themes that set no heading fall back to the title token; keep headlines a step larger.
            let heading = type.heading
            guard heading.size <= type.title.size else { return heading }
            return SemanticFontToken(
                familyName: heading.familyName, size: type.title.size * 1.2,
                weight: heading.weight, design: heading.design)
        case .title:
            return type.title
        case .body:
            return type.body
        case .bodyEmphasis:
            return SemanticFontToken(
                familyName: type.body.familyName, size: type.body.size, weight: .medium, design: type.body.design)
        case .caption:
            return type.caption
        case .label:
            return SemanticFontToken(
                familyName: type.label.familyName, size: type.label.size, weight: .medium, design: type.label.design)
        case .footnote:
            return type.meta
        }
    }
}

/// A text colour by meaning, resolved against the theme.
public enum DSTextColor: Sendable, Equatable {
    case primary
    case secondary
    case disabled
    case onPrimary
    case danger
    case success
    case warning
    case info
    case custom(Color)

    public func resolve(in theme: any Theme) -> Color {
        let colors = theme.colors
        switch self {
        case .primary: return colors.text.primary
        case .secondary: return colors.text.secondary
        case .disabled: return colors.text.disabled
        case .onPrimary: return colors.text.onPrimary
        case .danger: return colors.feedback.danger.onSurface
        case .success: return colors.feedback.success.onSurface
        case .warning: return colors.feedback.warning.onSurface
        case .info: return colors.feedback.info.onSurface
        case .custom(let color): return color
        }
    }
}

private struct TextStyleModifier: ViewModifier {
    @Environment(\.theme) private var theme
    let style: DSTextStyle
    let color: DSTextColor
    let multiline: Bool

    func body(content: Content) -> some View {
        content
            .font(style.font(in: theme))
            .foregroundStyle(color.resolve(in: theme))
            .lineLimit(multiline ? nil : 1)
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
    }
}

public extension View {
    /// Gives any text the theme's font and colour for a role.
    func textStyle(
        _ style: DSTextStyle = .body, color: DSTextColor = .primary, multiline: Bool = true
    ) -> some View {
        modifier(TextStyleModifier(style: style, color: color, multiline: multiline))
    }
}

/// Text with a role and a semantic colour.
@MainActor
public struct DSLabel: View, TestableComponent {
    private let text: String
    private let style: DSTextStyle
    private let color: DSTextColor
    private let multiline: Bool

    public init(_ text: String, style: DSTextStyle = .body, color: DSTextColor = .primary, multiline: Bool = true) {
        self.text = text
        self.style = style
        self.color = color
        self.multiline = multiline
    }

    public var body: some View {
        Text(text).textStyle(style, color: color, multiline: multiline)
    }

    public static func headline(_ text: String, color: DSTextColor = .primary) -> DSLabel {
        DSLabel(text, style: .headline, color: color)
    }

    public static func title(_ text: String, color: DSTextColor = .primary) -> DSLabel {
        DSLabel(text, style: .title, color: color)
    }

    public static func body(_ text: String, color: DSTextColor = .primary) -> DSLabel {
        DSLabel(text, style: .body, color: color)
    }

    public static func caption(_ text: String, color: DSTextColor = .secondary) -> DSLabel {
        DSLabel(text, style: .caption, color: color)
    }

    public struct TestableState: Equatable, Sendable {
        public let text: String
        public let style: DSTextStyle
        public let color: DSTextColor
        public let multiline: Bool
    }

    public var testableState: TestableState {
        TestableState(text: text, style: style, color: color, multiline: multiline)
    }
}
