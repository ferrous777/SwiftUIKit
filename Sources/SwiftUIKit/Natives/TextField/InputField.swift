import SwiftUI

public enum InputValidationState: Sendable, CaseIterable {
    case normal
    case error
    case success
}

/// A text field outline that turns to the danger or success colour with validation.
public struct ValidatedTextFieldStyle: TextFieldStyle {
    @Environment(\.theme) private var theme
    private let state: InputValidationState

    public init(_ state: InputValidationState = .normal) {
        self.state = state
    }

    public func _body(configuration: TextField<Self._Label>) -> some View {
        let shape = RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
        configuration
            .font(theme.typography.app.body.font)
            .foregroundStyle(theme.colors.text.primary)
            .tint(theme.colors.border.focus)
            .padding(theme.spacing.inset.regular)
            .background(theme.colors.surface.primary, in: shape)
            .overlay { shape.strokeBorder(Self.borderColor(for: state, in: theme), lineWidth: 1) }
    }

    static func borderColor(for state: InputValidationState, in theme: any Theme) -> Color {
        switch state {
        // The outline is all that marks an empty field, so it is the strong border.
        case .normal: theme.colors.border.strong
        case .error: theme.colors.feedback.danger.onSurface
        case .success: theme.colors.feedback.success.onSurface
        }
    }
}

public extension TextFieldStyle where Self == ValidatedTextFieldStyle {
    static func validated(_ state: InputValidationState = .normal) -> ValidatedTextFieldStyle {
        ValidatedTextFieldStyle(state)
    }
}

/// A titled text field with a validation state and an optional message beneath it.
@MainActor
public struct InputField: View, TestableComponent {
    @Environment(\.theme) private var theme

    private let title: String
    private let placeholder: String
    @Binding private var text: String
    private let validationState: InputValidationState
    private let message: String?

    public init(
        _ title: String,
        placeholder: String = "",
        text: Binding<String>,
        validationState: InputValidationState = .normal,
        message: String? = nil
    ) {
        self.title = title
        self.placeholder = placeholder
        _text = text
        self.validationState = validationState
        self.message = message
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            Text(title).textStyle(.caption, color: .secondary)

            TextField(placeholder, text: $text)
                .textFieldStyle(.validated(validationState))
                .accessibilityLabel(title)

            if let message {
                Text(message).textStyle(.footnote, color: messageColor)
            }
        }
    }

    private var messageColor: DSTextColor {
        switch validationState {
        case .normal: .secondary
        case .error: .danger
        case .success: .success
        }
    }

    public struct TestableState: Equatable, Sendable {
        public let title: String
        public let text: String
        public let validationState: InputValidationState
        public let message: String?
    }

    public var testableState: TestableState {
        TestableState(title: title, text: text, validationState: validationState, message: message)
    }
}
