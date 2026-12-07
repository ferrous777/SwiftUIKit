import SwiftUI

public struct SemanticFeedbackPair: Sendable {
    public let surface: Color
    public let onSurface: Color

    public init(surface: Color, onSurface: Color) {
        self.surface = surface
        self.onSurface = onSurface
    }
}

public struct SemanticSurfaceColors: Sendable {
    public let primary: Color
    public let secondary: Color
    public let inverse: Color

    public init(primary: Color, secondary: Color, inverse: Color) {
        self.primary = primary
        self.secondary = secondary
        self.inverse = inverse
    }
}

public struct SemanticOverlayColors: Sendable {
    public let primary: Color
    public let secondary: Color

    public init(primary: Color, secondary: Color) {
        self.primary = primary
        self.secondary = secondary
    }
}

public struct SemanticBackgroundColors: Sendable {
    public let canvas: Color
    public let raised: Color
    public let overlay: Color

    public init(canvas: Color, raised: Color, overlay: Color) {
        self.canvas = canvas
        self.raised = raised
        self.overlay = overlay
    }
}

public struct SemanticFillColors: Sendable {
    public let primary: Color
    public let secondary: Color
    public let tertiary: Color

    public init(primary: Color, secondary: Color, tertiary: Color) {
        self.primary = primary
        self.secondary = secondary
        self.tertiary = tertiary
    }
}

public struct SemanticTextColors: Sendable {
    public let primary: Color
    public let secondary: Color
    public let disabled: Color
    public let onPrimary: Color

    public init(primary: Color, secondary: Color, disabled: Color, onPrimary: Color) {
        self.primary = primary
        self.secondary = secondary
        self.disabled = disabled
        self.onPrimary = onPrimary
    }
}

public struct SemanticIconColors: Sendable {
    public let primary: Color
    public let secondary: Color
    public let disabled: Color
    public let onPrimary: Color

    public init(primary: Color, secondary: Color, disabled: Color, onPrimary: Color) {
        self.primary = primary
        self.secondary = secondary
        self.disabled = disabled
        self.onPrimary = onPrimary
    }
}

public enum SemanticTextureStyle: Sendable {
    case none
    case paper
    /// Fine speckled grain with occasional fibre flecks, like handmade washi.
    case washi
}

public struct SemanticTextureValues: Sendable {
    public let surface: SemanticTextureStyle

    public init(surface: SemanticTextureStyle) {
        self.surface = surface
    }
}

public struct SemanticBorderColors: Sendable {
    public let subtle: Color
    public let strong: Color
    public let focus: Color

    public init(subtle: Color, strong: Color, focus: Color) {
        self.subtle = subtle
        self.strong = strong
        self.focus = focus
    }
}

public struct SemanticFeedbackColors: Sendable {
    public let danger: SemanticFeedbackPair
    public let success: SemanticFeedbackPair
    public let warning: SemanticFeedbackPair
    public let info: SemanticFeedbackPair

    public init(
        danger: SemanticFeedbackPair,
        success: SemanticFeedbackPair,
        warning: SemanticFeedbackPair,
        info: SemanticFeedbackPair
    ) {
        self.danger = danger
        self.success = success
        self.warning = warning
        self.info = info
    }
}

public struct SemanticInteractiveControlColors: Sendable {
    public let foreground: Color
    public let background: Color
    public let border: Color

    public init(foreground: Color, background: Color, border: Color) {
        self.foreground = foreground
        self.background = background
        self.border = border
    }
}

public struct SemanticInteractiveControlStates: Sendable {
    public let rest: SemanticInteractiveControlColors
    public let pressed: SemanticInteractiveControlColors
    public let hovered: SemanticInteractiveControlColors
    public let focused: SemanticInteractiveControlColors
    public let disabled: SemanticInteractiveControlColors
    public let selected: SemanticInteractiveControlColors

    public init(
        rest: SemanticInteractiveControlColors,
        pressed: SemanticInteractiveControlColors,
        hovered: SemanticInteractiveControlColors,
        focused: SemanticInteractiveControlColors,
        disabled: SemanticInteractiveControlColors,
        selected: SemanticInteractiveControlColors
    ) {
        self.rest = rest
        self.pressed = pressed
        self.hovered = hovered
        self.focused = focused
        self.disabled = disabled
        self.selected = selected
    }
}

public struct SemanticInteractiveColors: Sendable {
    public let primaryButton: SemanticInteractiveControlStates
    public let secondaryButton: SemanticInteractiveControlStates
    public let dangerButton: SemanticInteractiveControlStates
    public let ghostButton: SemanticInteractiveControlStates
    public let cardLoadingOverlay: Color

    public init(
        primaryButton: SemanticInteractiveControlStates,
        secondaryButton: SemanticInteractiveControlStates,
        dangerButton: SemanticInteractiveControlStates,
        ghostButton: SemanticInteractiveControlStates,
        cardLoadingOverlay: Color
    ) {
        self.primaryButton = primaryButton
        self.secondaryButton = secondaryButton
        self.dangerButton = dangerButton
        self.ghostButton = ghostButton
        self.cardLoadingOverlay = cardLoadingOverlay
    }
}

public protocol SemanticColors: Sendable {
    var background: SemanticBackgroundColors { get }
    var surface: SemanticSurfaceColors { get }
    var overlay: SemanticOverlayColors { get }
    var fill: SemanticFillColors { get }
    var text: SemanticTextColors { get }
    var icon: SemanticIconColors { get }
    var texture: SemanticTextureValues { get }
    var border: SemanticBorderColors { get }
    var feedback: SemanticFeedbackColors { get }
    var interactive: SemanticInteractiveColors { get }
    /// The colour shadows are cast in, before opacity is applied.
    var shadow: Color { get }
}

public extension SemanticColors {
    var shadow: Color { .black }
}
