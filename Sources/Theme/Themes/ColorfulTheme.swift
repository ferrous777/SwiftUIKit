import SwiftUI

public struct ColorfulTheme: Theme {
    private let factory = ThemeFactory(primitives: .standard)
    private let scale: any Scale

    public init(scale: any Scale = BalancedScale()) {
        self.scale = scale
    }

    public var colors: any SemanticColors {
        let p = Primitives.standard.palette
        return factory.colors(
            backgroundCanvas: p.blue.color(for: PaletteTone.tone50),
            backgroundRaised: p.blue.color(for: PaletteTone.tone100),
            backgroundOverlay: p.neutral.color(for: PaletteTone.tone100),
            surfacePrimary: p.neutral.color(for: PaletteTone.tone50),
            surfaceSecondary: p.blue.color(for: PaletteTone.tone100),
            surfaceInverse: p.neutral.color(for: PaletteTone.tone900),
            overlayPrimary: p.neutral.color(for: PaletteTone.tone50),
            overlaySecondary: p.blue.color(for: PaletteTone.tone300),
            fillPrimary: p.blue.color(for: PaletteTone.tone500),
            fillSecondary: p.green.color(for: PaletteTone.tone500),
            fillTertiary: p.yellow.color(for: PaletteTone.tone500),
            textPrimary: p.neutral.color(for: PaletteTone.tone900),
            textSecondary: p.neutral.color(for: PaletteTone.tone700),
            textDisabled: p.neutral.color(for: PaletteTone.tone500),
            textOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            iconPrimary: p.neutral.color(for: PaletteTone.tone900),
            iconSecondary: p.neutral.color(for: PaletteTone.tone700),
            iconDisabled: p.neutral.color(for: PaletteTone.tone500),
            iconOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            texture: SemanticTextureValues(surface: .none),
            borderSubtle: p.blue.color(for: PaletteTone.tone300),
            borderStrong: p.blue.color(for: PaletteTone.tone700),
            focus: p.blue.color(for: PaletteTone.tone500),
            danger: SemanticFeedbackPair(surface: p.red.color(for: PaletteTone.tone500), onSurface: p.neutral.color(for: PaletteTone.tone50)),
            success: SemanticFeedbackPair(surface: p.green.color(for: PaletteTone.tone500), onSurface: p.neutral.color(for: PaletteTone.tone50)),
            warning: SemanticFeedbackPair(surface: p.yellow.color(for: PaletteTone.tone500), onSurface: p.neutral.color(for: PaletteTone.tone900)),
            info: SemanticFeedbackPair(surface: p.blue.color(for: PaletteTone.tone500), onSurface: p.neutral.color(for: PaletteTone.tone50)),
            interactive: SemanticInteractiveColors(
                primaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.blue.color(for: PaletteTone.tone700), border: p.blue.color(for: PaletteTone.tone700)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.blue.color(for: PaletteTone.tone900), border: p.blue.color(for: PaletteTone.tone900)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.blue.color(for: PaletteTone.tone900), border: p.blue.color(for: PaletteTone.tone900)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.blue.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone900)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.blue.color(for: PaletteTone.tone900), border: p.neutral.color(for: PaletteTone.tone900))
                ),
                secondaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone100), border: p.blue.color(for: PaletteTone.tone500)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone300), border: p.blue.color(for: PaletteTone.tone700)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone300), border: p.blue.color(for: PaletteTone.tone700)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone900)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone50), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone300), border: p.neutral.color(for: PaletteTone.tone900))
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.red.color(for: PaletteTone.tone500), border: p.red.color(for: PaletteTone.tone700)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.red.color(for: PaletteTone.tone700), border: p.red.color(for: PaletteTone.tone900)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.red.color(for: PaletteTone.tone700), border: p.red.color(for: PaletteTone.tone900)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.red.color(for: PaletteTone.tone500), border: p.neutral.color(for: PaletteTone.tone900)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone50), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.red.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone900))
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: .clear),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone100), border: .clear),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone100), border: .clear),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: p.neutral.color(for: PaletteTone.tone900)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: .clear, border: .clear),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.blue.color(for: PaletteTone.tone300), border: p.neutral.color(for: PaletteTone.tone900))
                ),
                cardLoadingOverlay: p.blue.color(for: PaletteTone.tone300)
            )
        )
    }

    public var spacing: any SemanticSpacing { factory.spacing(scale: scale) }
    public var sizing: any SemanticSizing { factory.sizing(scale: scale) }
    public var typography: any SemanticTypography {
        factory.typography(
            scale: scale,
            actionWeight: .heavy,
            design: Primitives.standard.type.design.expressive
        )
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}
