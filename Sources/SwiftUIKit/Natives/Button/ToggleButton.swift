import SwiftUI

/// A compact button for an independent option that can be turned on and off.
@MainActor
public struct ToggleButton: View, TestableComponent {
    @Environment(\.theme) private var theme

    private let title: String
    private let systemImage: String
    @Binding private var isOn: Bool

    public init(_ title: String, systemImage: String, isOn: Binding<Bool>) {
        self.title = title
        self.systemImage = systemImage
        _isOn = isOn
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
        let selected = theme.colors.interactive.primaryButton.selected

        Button {
            isOn.toggle()
        } label: {
            Label(title, systemImage: systemImage)
                .font(theme.typography.app.action.font)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .frame(maxWidth: .infinity)
                .frame(minHeight: theme.sizing.app.controlHeight)
                .padding(.horizontal, theme.spacing.inset.regular)
                .foregroundStyle(isOn ? selected.foreground : theme.colors.text.primary)
                .background { shape.fill(isOn ? selected.background : theme.colors.surface.primary) }
                .overlay {
                    shape.strokeBorder(isOn ? selected.border : theme.colors.border.strong, lineWidth: isOn ? 1 : 0.5)
                }
                .contentShape(shape)
        }
        .buttonStyle(.plain)
        .accessibilityValue(isOn ? "On" : "Off")
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }

    public struct TestableState: Equatable, Sendable {
        public let title: String
        public let systemImage: String
        public let isOn: Bool
    }

    public var testableState: TestableState {
        TestableState(title: title, systemImage: systemImage, isOn: isOn)
    }
}
