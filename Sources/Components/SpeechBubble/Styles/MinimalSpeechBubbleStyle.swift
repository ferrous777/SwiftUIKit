import SwiftUI

// MARK: - MinimalSpeechBubbleStyle

public struct MinimalSpeechBubbleStyle: SpeechBubbleStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .bottom, spacing: theme.spacing.stack.regular) {
            if configuration.sender == .incoming {
                configuration.avatar
            }

            VStack(alignment: bubbleAlignment(for: configuration.sender), spacing: theme.spacing.stack.tight) {
                bubbleLabel(configuration: configuration)

                if let timestamp = configuration.timestamp {
                    timestamp
                        .font(theme.typography.app.label.font)
                        .foregroundStyle(theme.colors.text.secondary)
                }
            }

            if configuration.sender == .outgoing {
                configuration.avatar
            }
        }
        .frame(maxWidth: .infinity, alignment: rowAlignment(for: configuration.sender))
    }

    @MainActor
    private func bubbleLabel(configuration: Configuration) -> some View {
        Text(configuration.isTyping ? "..." : configuration.text)
            .font(theme.typography.app.body.font)
            .foregroundStyle(foreground(for: configuration.sender))
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .background(background(for: configuration.sender))
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                    .stroke(border(for: configuration.sender), lineWidth: 1)
            )
            .animation(theme.motion.subtle, value: configuration.text)
    }

    private func rowAlignment(for sender: SpeechBubbleSender) -> Alignment {
        sender == .incoming ? .leading : .trailing
    }

    private func bubbleAlignment(for sender: SpeechBubbleSender) -> HorizontalAlignment {
        sender == .incoming ? .leading : .trailing
    }

    private func background(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.surface.secondary : theme.colors.fill.primary
    }

    private func foreground(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.text.primary : theme.colors.text.onPrimary
    }

    private func border(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.border.subtle : theme.colors.fill.primary
    }
}

public struct CapsuleSpeechBubbleStyle: SpeechBubbleStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .bottom, spacing: theme.spacing.stack.regular) {
            if configuration.sender == .incoming {
                configuration.avatar
            }

            VStack(alignment: bubbleAlignment(for: configuration.sender), spacing: theme.spacing.stack.tight) {
                bubbleLabel(configuration: configuration)

                if let timestamp = configuration.timestamp {
                    timestamp
                        .font(theme.typography.app.label.font)
                        .foregroundStyle(theme.colors.text.secondary)
                }
            }

            if configuration.sender == .outgoing {
                configuration.avatar
            }
        }
        .frame(maxWidth: .infinity, alignment: rowAlignment(for: configuration.sender))
    }

    @MainActor
    private func bubbleLabel(configuration: Configuration) -> some View {
        Text(configuration.isTyping ? "..." : configuration.text)
            .font(theme.typography.app.body.font)
            .foregroundStyle(foreground(for: configuration.sender))
            .padding(.horizontal, theme.spacing.inset.regular)
            .padding(.vertical, theme.spacing.inset.compact)
            .background(background(for: configuration.sender))
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(border(for: configuration.sender), lineWidth: 1)
            )
            .shadow(color: theme.colors.border.subtle, radius: theme.elevation.raised, y: 1)
            .animation(theme.motion.standard, value: configuration.text)
    }

    private func rowAlignment(for sender: SpeechBubbleSender) -> Alignment {
        sender == .incoming ? .leading : .trailing
    }

    private func bubbleAlignment(for sender: SpeechBubbleSender) -> HorizontalAlignment {
        sender == .incoming ? .leading : .trailing
    }

    private func background(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.feedback.info.surface : theme.colors.overlay.primary
    }

    private func foreground(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.feedback.info.onSurface : theme.colors.text.onPrimary
    }

    private func border(for sender: SpeechBubbleSender) -> Color {
        sender == .incoming ? theme.colors.border.subtle : theme.colors.border.strong
    }
}

// MARK: - Dot-Syntax

public extension SpeechBubbleStyle where Self == MinimalSpeechBubbleStyle {
    static var minimal: MinimalSpeechBubbleStyle { .init() }
}

public extension SpeechBubbleStyle where Self == CapsuleSpeechBubbleStyle {
    static var capsule: CapsuleSpeechBubbleStyle { .init() }
}
