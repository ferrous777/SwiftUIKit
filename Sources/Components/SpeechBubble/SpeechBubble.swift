import SwiftUI

// MARK: - Public View

@MainActor
public struct SpeechBubble<Avatar: View, Timestamp: View>: View {
    @Environment(\.speechBubbleStyle) private var style
    @Environment(\.theme) private var theme

    private let sender: SpeechBubbleSender
    private let text: String
    private let isTyping: Bool
    private let typewriter: Bool
    private let typewriterDelay: Duration
    private let avatar: Avatar
    private let timestamp: Timestamp

    @State private var renderedText = ""

    public init(
        sender: SpeechBubbleSender,
        text: String,
        isTyping: Bool = false,
        typewriter: Bool = false,
        typewriterDelay: Duration = .milliseconds(28),
        @ViewBuilder avatar: () -> Avatar,
        @ViewBuilder timestamp: () -> Timestamp
    ) {
        self.sender = sender
        self.text = text
        self.isTyping = isTyping
        self.typewriter = typewriter
        self.typewriterDelay = typewriterDelay
        self.avatar = avatar()
        self.timestamp = timestamp()
    }

    public var body: some View {
        let configuration = SpeechBubbleConfiguration(
            sender: sender,
            text: renderedText,
            isTyping: isTyping,
            avatar: AnyView(avatar),
            timestamp: AnyView(timestamp)
        )

        style
            .resolve(configuration: configuration)
            .task(id: taskIdentity) {
                if typewriter {
                    await runTypewriterReveal()
                } else {
                    renderedText = text
                }
            }
    }

    // MARK: - Async Hooks

    private var taskIdentity: String {
        "\(sender.rawValue)|\(text)|\(isTyping)|\(typewriter)"
    }

    private func runTypewriterReveal() async {
        await MainActor.run {
            renderedText = ""
        }

        for character in text {
            do {
                try await Task.sleep(for: typewriterDelay)
            } catch {
                return
            }

            await MainActor.run {
                renderedText.append(character)
            }
        }
    }
}

public extension SpeechBubble where Avatar == EmptyView, Timestamp == EmptyView {
    init(
        sender: SpeechBubbleSender,
        text: String,
        isTyping: Bool = false,
        typewriter: Bool = false,
        typewriterDelay: Duration = .milliseconds(28)
    ) {
        self.init(
            sender: sender,
            text: text,
            isTyping: isTyping,
            typewriter: typewriter,
            typewriterDelay: typewriterDelay,
            avatar: { EmptyView() },
            timestamp: { EmptyView() }
        )
    }
}
