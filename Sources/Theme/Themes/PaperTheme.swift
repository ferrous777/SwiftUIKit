import SwiftUI

public struct PaperTheme: Theme {
    private let factory = ThemeFactory(primitives: .standard)
    private let scale: any Scale

    public init(scale: any Scale = BalancedScale()) {
        self.scale = scale
    }

    public var colors: any SemanticColors {
        let p = Primitives.standard.palette
        return factory.colors(
            backgroundCanvas: p.neutral.color(for: PaletteTone.tone50),
            backgroundRaised: p.neutral.color(for: PaletteTone.tone100),
            backgroundOverlay: p.neutral.color(for: PaletteTone.tone100),
            surfacePrimary: p.neutral.color(for: PaletteTone.tone50),
            surfaceSecondary: p.neutral.color(for: PaletteTone.tone100),
            surfaceInverse: p.neutral.color(for: PaletteTone.tone900),
            overlayPrimary: p.yellow.color(for: PaletteTone.tone50),
            overlaySecondary: p.yellow.color(for: PaletteTone.tone100),
            fillPrimary: p.yellow.color(for: PaletteTone.tone100),
            fillSecondary: p.yellow.color(for: PaletteTone.tone300),
            fillTertiary: p.neutral.color(for: PaletteTone.tone300),
            textPrimary: p.neutral.color(for: PaletteTone.tone900),
            textSecondary: p.neutral.color(for: PaletteTone.tone700),
            textDisabled: p.neutral.color(for: PaletteTone.tone500),
            textOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            iconPrimary: p.neutral.color(for: PaletteTone.tone900),
            iconSecondary: p.neutral.color(for: PaletteTone.tone700),
            iconDisabled: p.neutral.color(for: PaletteTone.tone500),
            iconOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            texture: SemanticTextureValues(surface: .paper),
            borderSubtle: p.yellow.color(for: PaletteTone.tone100),
            borderStrong: p.neutral.color(for: PaletteTone.tone300),
            focus: p.neutral.color(for: PaletteTone.tone700),
            danger: SemanticFeedbackPair(surface: p.red.color(for: PaletteTone.tone100), onSurface: p.red.color(for: PaletteTone.tone900)),
            success: SemanticFeedbackPair(surface: p.green.color(for: PaletteTone.tone100), onSurface: p.green.color(for: PaletteTone.tone900)),
            warning: SemanticFeedbackPair(surface: p.yellow.color(for: PaletteTone.tone100), onSurface: p.neutral.color(for: PaletteTone.tone900)),
            info: SemanticFeedbackPair(surface: p.blue.color(for: PaletteTone.tone100), onSurface: p.blue.color(for: PaletteTone.tone900)),
            interactive: SemanticInteractiveColors(
                primaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.yellow.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone700)),
                    pressed: .init(foreground: p.yellow.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.neutral.color(for: PaletteTone.tone900)),
                    hovered: .init(foreground: p.yellow.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.neutral.color(for: PaletteTone.tone900)),
                    focused: .init(foreground: p.yellow.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone500)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.yellow.color(for: PaletteTone.tone100), border: p.yellow.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.yellow.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.neutral.color(for: PaletteTone.tone500))
                ),
                secondaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone100), border: p.yellow.color(for: PaletteTone.tone300)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone300), border: p.neutral.color(for: PaletteTone.tone500)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone500)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone700)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.yellow.color(for: PaletteTone.tone50), border: p.yellow.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone300), border: p.neutral.color(for: PaletteTone.tone700))
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone50), border: p.red.color(for: PaletteTone.tone100)),
                    pressed: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.red.color(for: PaletteTone.tone300)),
                    hovered: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.red.color(for: PaletteTone.tone300)),
                    focused: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone50), border: p.blue.color(for: PaletteTone.tone700)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone50), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.blue.color(for: PaletteTone.tone700))
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: .clear),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: .clear),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone50), border: .clear),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: p.blue.color(for: PaletteTone.tone700)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: .clear, border: .clear),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.yellow.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone700))
                ),
                cardLoadingOverlay: p.yellow.color(for: PaletteTone.tone100)
            )
        )
    }

    public var spacing: any SemanticSpacing { factory.spacing(scale: scale) }
    public var sizing: any SemanticSizing { factory.sizing(scale: scale) }
    public var typography: any SemanticTypography {
        factory.typography(
            scale: scale,
            buttonWeight: .semibold,
            design: Primitives.standard.type.design.accent
        )
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}
