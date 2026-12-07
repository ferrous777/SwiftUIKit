import SwiftUI

/// What a button is for. Only `primary` is painted solid; the rest are tinted washes,
/// outlines or bare text, so a screen never fills with heavy blocks of colour.
public enum DSButtonKind: Sendable, CaseIterable {
    case primary
    case secondary
    case accent
    case destructive
    case outlined
    case text
}

public enum DSButtonSize: Sendable, CaseIterable {
    case small
    case medium
    case large

    /// Height relative to the theme's control height.
    var heightFactor: CGFloat {
        switch self {
        case .small: 0.75
        case .medium: 1
        case .large: 1.3
        }
    }
}

/// A button style with a kind and a size, drawn from the theme's interactive colours.
public struct KindButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    private let kind: DSButtonKind
    private let size: DSButtonSize
    private let expandsHorizontally: Bool

    public init(_ kind: DSButtonKind = .primary, size: DSButtonSize = .medium, expandsHorizontally: Bool = true) {
        self.kind = kind
        self.size = size
        self.expandsHorizontally = expandsHorizontally
    }

    public func makeBody(configuration: Configuration) -> some View {
        let colors = Self.colors(for: kind, in: theme, isEnabled: isEnabled, isPressed: configuration.isPressed)
        let shape = RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
        let height = theme.sizing.app.controlHeight * size.heightFactor
        let inset = theme.spacing.inset

        configuration.label
            .font(font)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .foregroundStyle(colors.foreground)
            .frame(maxWidth: expandsHorizontally ? .infinity : nil)
            .frame(minWidth: height, minHeight: height)
            .padding(.horizontal, expandsHorizontally ? inset.regular : inset.compact)
            .background { shape.fill(colors.background) }
            .overlay { shape.strokeBorder(colors.border, lineWidth: 1) }
            .contentShape(shape)
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .animation(theme.motion.subtle, value: configuration.isPressed)
    }

    private var font: Font {
        let action = theme.typography.app.action
        let sizes = theme.typography.axes.sizes
        let pointSize: CGFloat = switch size {
        case .small: sizes.actionCompact
        case .medium: sizes.actionRegular
        case .large: sizes.actionLarge
        }
        return SemanticFontToken(
            familyName: action.familyName, size: pointSize, weight: action.weight, design: action.design
        ).font
    }

    /// The colours a button of this kind shows in the given state.
    static func colors(
        for kind: DSButtonKind, in theme: any Theme, isEnabled: Bool, isPressed: Bool
    ) -> SemanticInteractiveControlColors {
        let colors = theme.colors
        let interactive = colors.interactive

        func pick(_ states: SemanticInteractiveControlStates) -> SemanticInteractiveControlColors {
            guard isEnabled else { return states.disabled }
            return isPressed ? states.pressed : states.rest
        }

        switch kind {
        case .primary:
            return pick(interactive.primaryButton)
        case .secondary:
            return pick(interactive.secondaryButton)
        case .destructive:
            return pick(interactive.dangerButton)
        case .text:
            return pick(interactive.ghostButton)
        case .outlined:
            let ghost = pick(interactive.ghostButton)
            return SemanticInteractiveControlColors(
                foreground: ghost.foreground,
                background: ghost.background,
                border: isEnabled ? colors.border.strong : colors.border.subtle
            )
        case .accent:
            guard isEnabled else { return interactive.secondaryButton.disabled }
            let info = colors.feedback.info
            return SemanticInteractiveControlColors(
                foreground: info.onSurface,
                background: info.surface.opacity(isPressed ? 0.8 : 1),
                border: info.onSurface.opacity(isPressed ? 0.6 : 0.35)
            )
        }
    }
}

public extension ButtonStyle where Self == KindButtonStyle {
    static func kind(
        _ kind: DSButtonKind = .primary, size: DSButtonSize = .medium, expandsHorizontally: Bool = true
    ) -> KindButtonStyle {
        KindButtonStyle(kind, size: size, expandsHorizontally: expandsHorizontally)
    }
}

/// A titled button with a kind, a size and a loading state.
@MainActor
public struct DSButton: View, TestableComponent {
    private let title: String
    private let kind: DSButtonKind
    private let size: DSButtonSize
    private let isLoading: Bool
    private let action: @MainActor () -> Void

    public init(
        _ title: String,
        kind: DSButtonKind = .primary,
        size: DSButtonSize = .medium,
        isLoading: Bool = false,
        action: @escaping @MainActor () -> Void
    ) {
        self.title = title
        self.kind = kind
        self.size = size
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            if isLoading {
                ProgressView()
                    .controlSize(.small)
                    .accessibilityLabel(title)
            } else {
                Text(title)
            }
        }
        .buttonStyle(.kind(kind, size: size))
        .opacity(isLoading ? 0.7 : 1)
        .disabled(isLoading)
    }

    /// An icon-only button. The label is read by VoiceOver and never shown.
    public static func icon(
        _ systemName: String,
        label: String,
        kind: DSButtonKind = .primary,
        size: DSButtonSize = .medium,
        action: @escaping @MainActor () -> Void
    ) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
        }
        .buttonStyle(.kind(kind, size: size, expandsHorizontally: false))
        .accessibilityLabel(label)
    }

    public struct TestableState: Equatable, Sendable {
        public let title: String
        public let kind: DSButtonKind
        public let size: DSButtonSize
        public let isLoading: Bool
    }

    public var testableState: TestableState {
        TestableState(title: title, kind: kind, size: size, isLoading: isLoading)
    }
}
