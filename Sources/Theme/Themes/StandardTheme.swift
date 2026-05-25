import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct StandardTheme: Theme {
    private let factory = ThemeFactory(primitives: .standard)
    private let scale: any Scale

    public init(scale: any Scale = BalancedScale()) {
        self.scale = scale
    }

    public var colors: any SemanticColors {
#if canImport(UIKit)
        return factory.colors(
            backgroundCanvas: Color(uiColor: .systemGroupedBackground),
            backgroundRaised: Color(uiColor: .secondarySystemGroupedBackground),
            backgroundOverlay: Color(uiColor: .systemFill),
            surfacePrimary: Color(uiColor: .systemBackground),
            surfaceSecondary: Color(uiColor: .secondarySystemBackground),
            surfaceInverse: Color(uiColor: .label),
            overlayPrimary: Color(uiColor: .systemBackground),
            overlaySecondary: Color(uiColor: .secondarySystemBackground),
            fillPrimary: Color(uiColor: .systemFill),
            fillSecondary: Color(uiColor: .secondarySystemFill),
            fillTertiary: Color(uiColor: .tertiarySystemFill),
            textPrimary: Color(uiColor: .label),
            textSecondary: Color(uiColor: .secondaryLabel),
            textDisabled: Color(uiColor: .tertiaryLabel),
            textOnPrimary: Color(uiColor: .systemBackground),
            iconPrimary: Color(uiColor: .label),
            iconSecondary: Color(uiColor: .secondaryLabel),
            iconDisabled: Color(uiColor: .tertiaryLabel),
            iconOnPrimary: Color(uiColor: .systemBackground),
            texture: SemanticTextureValues(surface: .none),
            borderSubtle: Color(uiColor: .separator),
            borderStrong: Color(uiColor: .opaqueSeparator),
            focus: Color(uiColor: .systemBlue),
            danger: SemanticFeedbackPair(surface: Color(uiColor: .systemRed), onSurface: Color(uiColor: .white)),
            success: SemanticFeedbackPair(surface: Color(uiColor: .systemGreen), onSurface: Color(uiColor: .white)),
            warning: SemanticFeedbackPair(surface: Color(uiColor: .systemOrange), onSurface: Color(uiColor: .white)),
            info: SemanticFeedbackPair(surface: Color(uiColor: .systemBlue), onSurface: Color(uiColor: .white)),
            interactive: SemanticInteractiveColors(
                primaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .label), border: Color(uiColor: .label)),
                    pressed: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .secondaryLabel), border: Color(uiColor: .secondaryLabel)),
                    hovered: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .secondaryLabel), border: Color(uiColor: .secondaryLabel)),
                    focused: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .label), border: Color(uiColor: .systemBlue)),
                    disabled: .init(foreground: Color(uiColor: .tertiaryLabel), background: Color(uiColor: .tertiarySystemFill), border: Color(uiColor: .tertiarySystemFill)),
                    selected: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .label), border: Color(uiColor: .systemBlue))
                ),
                secondaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .secondarySystemBackground), border: Color(uiColor: .separator)),
                    pressed: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemBackground), border: Color(uiColor: .opaqueSeparator)),
                    hovered: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemBackground), border: Color(uiColor: .opaqueSeparator)),
                    focused: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .secondarySystemBackground), border: Color(uiColor: .systemBlue)),
                    disabled: .init(foreground: Color(uiColor: .tertiaryLabel), background: Color(uiColor: .systemBackground), border: Color(uiColor: .separator)),
                    selected: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemBackground), border: Color(uiColor: .systemBlue))
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .systemRed), border: Color(uiColor: .systemRed)),
                    pressed: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .systemPink), border: Color(uiColor: .systemPink)),
                    hovered: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .systemPink), border: Color(uiColor: .systemPink)),
                    focused: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .systemRed), border: Color(uiColor: .systemBlue)),
                    disabled: .init(foreground: Color(uiColor: .tertiaryLabel), background: Color(uiColor: .tertiarySystemFill), border: Color(uiColor: .tertiarySystemFill)),
                    selected: .init(foreground: Color(uiColor: .white), background: Color(uiColor: .systemRed), border: Color(uiColor: .systemBlue))
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: Color(uiColor: .label), background: .clear, border: .clear),
                    pressed: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemFill), border: .clear),
                    hovered: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemFill), border: .clear),
                    focused: .init(foreground: Color(uiColor: .label), background: .clear, border: Color(uiColor: .systemBlue)),
                    disabled: .init(foreground: Color(uiColor: .tertiaryLabel), background: .clear, border: .clear),
                    selected: .init(foreground: Color(uiColor: .label), background: Color(uiColor: .tertiarySystemFill), border: Color(uiColor: .systemBlue))
                ),
                cardLoadingOverlay: Color(uiColor: .systemFill)
            )
        )
#else
        let p = Primitives.standard.palette
        return factory.colors(
            backgroundCanvas: p.neutral.color(for: PaletteTone.tone50),
            backgroundRaised: p.neutral.color(for: PaletteTone.tone100),
            backgroundOverlay: p.neutral.color(for: PaletteTone.tone100),
            surfacePrimary: p.neutral.color(for: PaletteTone.tone50),
            surfaceSecondary: p.neutral.color(for: PaletteTone.tone100),
            surfaceInverse: p.neutral.color(for: PaletteTone.tone900),
            overlayPrimary: p.neutral.color(for: PaletteTone.tone50),
            overlaySecondary: p.neutral.color(for: PaletteTone.tone100),
            fillPrimary: p.neutral.color(for: PaletteTone.tone100),
            fillSecondary: p.neutral.color(for: PaletteTone.tone300),
            fillTertiary: p.neutral.color(for: PaletteTone.tone500),
            textPrimary: p.neutral.color(for: PaletteTone.tone900),
            textSecondary: p.neutral.color(for: PaletteTone.tone700),
            textDisabled: p.neutral.color(for: PaletteTone.tone500),
            textOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            iconPrimary: p.neutral.color(for: PaletteTone.tone900),
            iconSecondary: p.neutral.color(for: PaletteTone.tone700),
            iconDisabled: p.neutral.color(for: PaletteTone.tone500),
            iconOnPrimary: p.neutral.color(for: PaletteTone.tone50),
            texture: SemanticTextureValues(surface: .none),
            borderSubtle: p.neutral.color(for: PaletteTone.tone100),
            borderStrong: p.neutral.color(for: PaletteTone.tone300),
            focus: p.blue.color(for: PaletteTone.tone500),
            danger: SemanticFeedbackPair(surface: p.red.color(for: PaletteTone.tone50), onSurface: p.red.color(for: PaletteTone.tone900)),
            success: SemanticFeedbackPair(surface: p.green.color(for: PaletteTone.tone50), onSurface: p.green.color(for: PaletteTone.tone900)),
            warning: SemanticFeedbackPair(surface: p.yellow.color(for: PaletteTone.tone50), onSurface: p.yellow.color(for: PaletteTone.tone900)),
            info: SemanticFeedbackPair(surface: p.blue.color(for: PaletteTone.tone50), onSurface: p.blue.color(for: PaletteTone.tone900)),
            interactive: SemanticInteractiveColors(
                primaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.neutral.color(for: PaletteTone.tone900)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone700)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone700), border: p.neutral.color(for: PaletteTone.tone700)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.blue.color(for: PaletteTone.tone500)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone50), background: p.neutral.color(for: PaletteTone.tone900), border: p.blue.color(for: PaletteTone.tone500))
                ),
                secondaryButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone300)),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone300), border: p.neutral.color(for: PaletteTone.tone500)),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: p.neutral.color(for: PaletteTone.tone500)),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: p.blue.color(for: PaletteTone.tone500)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone50), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone300), border: p.blue.color(for: PaletteTone.tone500))
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone50), border: p.red.color(for: PaletteTone.tone100)),
                    pressed: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.red.color(for: PaletteTone.tone300)),
                    hovered: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.red.color(for: PaletteTone.tone300)),
                    focused: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone50), border: p.blue.color(for: PaletteTone.tone500)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: p.neutral.color(for: PaletteTone.tone50), border: p.neutral.color(for: PaletteTone.tone100)),
                    selected: .init(foreground: p.red.color(for: PaletteTone.tone900), background: p.red.color(for: PaletteTone.tone100), border: p.blue.color(for: PaletteTone.tone500))
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: .clear),
                    pressed: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: .clear),
                    hovered: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone50), border: .clear),
                    focused: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: .clear, border: p.blue.color(for: PaletteTone.tone500)),
                    disabled: .init(foreground: p.neutral.color(for: PaletteTone.tone500), background: .clear, border: .clear),
                    selected: .init(foreground: p.neutral.color(for: PaletteTone.tone900), background: p.neutral.color(for: PaletteTone.tone100), border: p.blue.color(for: PaletteTone.tone500))
                ),
                cardLoadingOverlay: p.neutral.color(for: PaletteTone.tone100)
            )
        )
#endif
    }

    public var spacing: any SemanticSpacing { factory.spacing(scale: scale) }
    public var sizing: any SemanticSizing { factory.sizing(scale: scale) }
    public var typography: any SemanticTypography {
        factory.typography(
            scale: scale,
            buttonWeight: .bold,
            design: Primitives.standard.type.design.standard
        )
    }
    public var radius: any SemanticRadius { factory.radius(scale: scale) }
    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}
