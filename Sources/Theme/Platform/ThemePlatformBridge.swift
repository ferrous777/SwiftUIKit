import SwiftUI

private struct ThemePlatformBridgeModifier: ViewModifier {
    let scale: any Scale

    private var controlSize: ControlSize {
        switch scale.sizingScale {
        case ..<0.95:
            return .small
        case 1.1...:
            return .large
        default:
            return .regular
        }
    }

    private var dynamicTypeRange: ClosedRange<DynamicTypeSize> {
        switch scale.typographyScale {
        case ..<0.95:
            return .xSmall ... .xxLarge
        case 1.1...:
            return .small ... .accessibility5
        default:
            return .small ... .accessibility3
        }
    }

    func body(content: Content) -> some View {
        content
            .controlSize(controlSize)
            .dynamicTypeSize(dynamicTypeRange)
    }
}

public extension View {
    func applyThemePlatformBridge(scale: any Scale) -> some View {
        modifier(ThemePlatformBridgeModifier(scale: scale))
    }
}
