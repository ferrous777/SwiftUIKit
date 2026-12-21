import SwiftUI

/// One appearance's worth of hand-picked pigments for a palette-built theme.
///
/// Every value is a solid colour. The states a control passes through (pressed, hovered,
/// edges) are mixed from these, so no semantic mapping needs opacity.
struct Pigments: Sendable {
    // MARK: - Primary: filled buttons, progress and focus
    let primary: RGB
    let onPrimary: RGB
    let primaryContainer: RGB
    let primarySubtle: RGB

    // MARK: - Secondary: tinted buttons and selected filters
    let secondary: RGB
    let onSecondary: RGB
    let secondaryContainer: RGB

    // MARK: - Accent: informational highlights
    let accent: RGB
    let accentContainer: RGB

    // MARK: - Canvas and surfaces
    let background: RGB
    let surface: RGB
    let surfaceVariant: RGB
    let surfaceContainer: RGB
    let surfaceContainerHigh: RGB

    // MARK: - Text and icons
    let ink: RGB
    let inkMuted: RGB

    // MARK: - Status
    let success: RGB
    let successContainer: RGB
    let error: RGB
    let onError: RGB
    let errorContainer: RGB
    let warning: RGB
    let warningContainer: RGB

    // MARK: - Outlines and effects
    let outline: RGB
    let outlineVariant: RGB
    let shadow: RGB

    // MARK: - Control states
    // Pressing moves a fill toward the ink, which only ever adds contrast with its label.
    var primaryHovered: RGB { primary.mixed(with: ink, 0.08) }
    var primaryPressed: RGB { primary.mixed(with: ink, 0.16) }
    var secondaryEdge: RGB { secondaryContainer.mixed(with: secondary, 0.35) }
    var secondaryEdgeStrong: RGB { secondaryContainer.mixed(with: secondary, 0.60) }
    var secondaryContainerPressed: RGB { secondaryContainer.mixed(with: background, 0.35) }
    var errorEdge: RGB { errorContainer.mixed(with: error, 0.35) }
    var errorEdgeStrong: RGB { errorContainer.mixed(with: error, 0.60) }
    var errorContainerPressed: RGB { errorContainer.mixed(with: background, 0.35) }
}

/// The light and dark pigments behind a palette-built theme (`SumiTheme`, `SepiaTheme`,
/// `FeltTheme`, `MarketTheme`).
struct ThemePalette: Sendable {
    let light: Pigments
    let dark: Pigments

    /// The colour for a role, adapting to light and dark mode.
    func color(_ role: (Pigments) -> RGB) -> Color {
        .adaptive(light: role(light), dark: role(dark))
    }
}

// MARK: - Semantic Mappings

extension ThemeFactory {
    /// The semantic colours for a palette: ink text on the canvas, one solid primary action,
    /// and tinted washes with coloured text for everything else.
    func colors(palette: ThemePalette, texture: SemanticTextureStyle) -> ThemeSemanticColors {
        let c = palette.color
        typealias Control = SemanticInteractiveControlColors
        let disabled = Control(foreground: c(\.outline), background: c(\.surfaceContainer), border: c(\.outlineVariant))

        return colors(
            backgroundCanvas: c(\.background),
            backgroundRaised: c(\.surface),
            backgroundOverlay: c(\.surfaceContainerHigh),
            surfacePrimary: c(\.surface),
            surfaceSecondary: c(\.surfaceVariant),
            surfaceInverse: c(\.ink),
            // Tooltips and nudges draw on-primary text here, so it is the solid ink.
            overlayPrimary: c(\.ink),
            overlaySecondary: c(\.primaryContainer),
            // Fills carry on-primary text (outgoing bubbles) and progress, so the first is solid.
            fillPrimary: c(\.primary),
            fillSecondary: c(\.primaryContainer),
            fillTertiary: c(\.surfaceContainer),
            textPrimary: c(\.ink),
            textSecondary: c(\.inkMuted),
            textDisabled: c(\.outline),
            textOnPrimary: c(\.onPrimary),
            iconPrimary: c(\.ink),
            iconSecondary: c(\.inkMuted),
            iconDisabled: c(\.outline),
            iconOnPrimary: c(\.onPrimary),
            texture: SemanticTextureValues(surface: texture),
            borderSubtle: c(\.outlineVariant),
            borderStrong: c(\.outline),
            focus: c(\.primary),
            danger: SemanticFeedbackPair(surface: c(\.errorContainer), onSurface: c(\.error)),
            success: SemanticFeedbackPair(surface: c(\.successContainer), onSurface: c(\.success)),
            warning: SemanticFeedbackPair(surface: c(\.warningContainer), onSurface: c(\.warning)),
            info: SemanticFeedbackPair(surface: c(\.accentContainer), onSurface: c(\.accent)),
            interactive: SemanticInteractiveColors(
                primaryButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: c(\.onPrimary), background: c(\.primary), border: c(\.primaryPressed)),
                    pressed: Control(foreground: c(\.onPrimary), background: c(\.primaryPressed), border: c(\.primaryPressed)),
                    hovered: Control(foreground: c(\.onPrimary), background: c(\.primaryHovered), border: c(\.primaryPressed)),
                    focused: Control(foreground: c(\.onPrimary), background: c(\.primary), border: c(\.ink)),
                    disabled: disabled,
                    selected: Control(foreground: c(\.onPrimary), background: c(\.primary), border: c(\.primaryPressed))
                ),
                secondaryButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: c(\.secondary), background: c(\.secondaryContainer), border: c(\.secondaryEdge)),
                    pressed: Control(foreground: c(\.secondary), background: c(\.secondaryContainerPressed), border: c(\.secondaryEdgeStrong)),
                    hovered: Control(foreground: c(\.secondary), background: c(\.secondaryContainer), border: c(\.secondaryEdgeStrong)),
                    focused: Control(foreground: c(\.secondary), background: c(\.secondaryContainer), border: c(\.secondary)),
                    disabled: disabled,
                    selected: Control(foreground: c(\.onSecondary), background: c(\.secondary), border: c(\.secondary))
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: c(\.error), background: c(\.errorContainer), border: c(\.errorEdge)),
                    pressed: Control(foreground: c(\.error), background: c(\.errorContainerPressed), border: c(\.errorEdgeStrong)),
                    hovered: Control(foreground: c(\.error), background: c(\.errorContainer), border: c(\.errorEdgeStrong)),
                    focused: Control(foreground: c(\.error), background: c(\.errorContainer), border: c(\.error)),
                    disabled: disabled,
                    selected: Control(foreground: c(\.onError), background: c(\.error), border: c(\.error))
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: c(\.ink), background: .clear, border: .clear),
                    pressed: Control(foreground: c(\.ink), background: c(\.surfaceContainer), border: .clear),
                    hovered: Control(foreground: c(\.ink), background: c(\.surfaceVariant), border: .clear),
                    focused: Control(foreground: c(\.ink), background: .clear, border: c(\.outline)),
                    disabled: Control(foreground: c(\.outline), background: .clear, border: .clear),
                    selected: Control(foreground: c(\.ink), background: c(\.primarySubtle), border: c(\.outline))
                ),
                cardLoadingOverlay: c(\.surfaceContainer)
            ),
            shadow: c(\.shadow)
        )
    }

    /// Type with one design for display, heading and title, one for body, and one for the
    /// interface text around them (labels, captions, actions and meta).
    func typography(
        scale: any Scale,
        actionWeight: Font.Weight,
        headingDesign: Font.Design,
        bodyDesign: Font.Design,
        interfaceDesign: Font.Design
    ) -> ThemeSemanticTypography {
        let heading = typography(scale: scale, actionWeight: actionWeight, design: headingDesign)
        let body = typography(scale: scale, actionWeight: actionWeight, design: bodyDesign)
        let interface = typography(scale: scale, actionWeight: actionWeight, design: interfaceDesign)
        return ThemeSemanticTypography(
            app: SemanticTypographySet(
                display: heading.app.display,
                heading: heading.app.heading,
                title: heading.app.title,
                body: body.app.body,
                label: interface.app.label,
                caption: interface.app.caption,
                warning: interface.app.warning,
                action: interface.app.action,
                meta: interface.app.meta,
                code: interface.app.code,
                iconSymbol: interface.app.iconSymbol
            ),
            axes: interface.axes
        )
    }

    /// Corner radii in points at the balanced scale.
    func radius(scale: any Scale, control: CGFloat, surface: CGFloat) -> ThemeSemanticRadius {
        ThemeSemanticRadius(
            control: control * scale.radiusScale,
            surface: surface * scale.radiusScale,
            pill: primitives.radius.pill
        )
    }
}
