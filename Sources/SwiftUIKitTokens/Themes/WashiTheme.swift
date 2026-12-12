import SwiftUI

/// DailyGrind's look as a theme: cream paper, sage green ink, terracotta and dusty rose.
///
/// Headings are serif so they read like lettering on stationery; body text stays sans.
/// Every colour adapts to light and dark mode.
public struct WashiTheme: Theme {
    private let factory = ThemeFactory(primitives: .standard)
    private let scale: any Scale

    /// The named pigments this theme is built from.
    public let palette: WashiPalette
    /// The typeface design for display, heading and title text. Body text is always sans.
    public let headingDesign: Font.Design
    /// The grain drawn on surfaces.
    public let texture: SemanticTextureStyle

    public init(
        scale: any Scale = BalancedScale(),
        palette: WashiPalette = .standard,
        headingDesign: Font.Design = .serif,
        texture: SemanticTextureStyle = .washi
    ) {
        self.scale = scale
        self.palette = palette
        self.headingDesign = headingDesign
        self.texture = texture
    }

    public var colors: any SemanticColors {
        let p = palette
        typealias Control = SemanticInteractiveControlColors
        let disabled = Control(foreground: p.outline, background: p.surfaceContainer, border: p.outlineVariant)

        return factory.colors(
            backgroundCanvas: p.background,
            backgroundRaised: p.surface,
            backgroundOverlay: p.surfaceContainerHigh,
            surfacePrimary: p.surface,
            surfaceSecondary: p.surfaceVariant,
            surfaceInverse: p.onSurface,
            overlayPrimary: p.primarySubtle,
            overlaySecondary: p.primaryContainer,
            // Fills carry on-primary text (outgoing bubbles) and progress, so the first is solid ink.
            fillPrimary: p.primary,
            fillSecondary: p.primaryContainer,
            fillTertiary: p.surfaceContainer,
            textPrimary: p.onBackground,
            textSecondary: p.onSurfaceVariant,
            textDisabled: p.outline,
            textOnPrimary: p.onPrimary,
            iconPrimary: p.onBackground,
            iconSecondary: p.onSurfaceVariant,
            iconDisabled: p.outline,
            iconOnPrimary: p.onPrimary,
            texture: SemanticTextureValues(surface: texture),
            borderSubtle: p.outlineVariant,
            borderStrong: p.outline,
            focus: p.primary,
            danger: SemanticFeedbackPair(surface: p.errorContainer, onSurface: p.error),
            success: SemanticFeedbackPair(surface: p.successContainer, onSurface: p.success),
            warning: SemanticFeedbackPair(surface: p.warningContainer, onSurface: p.warning),
            info: SemanticFeedbackPair(surface: p.accentContainer, onSurface: p.accent),
            interactive: SemanticInteractiveColors(
                // Only the primary action is painted in solid ink.
                primaryButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: p.onPrimary, background: p.primary, border: p.primaryEdge),
                    pressed: Control(foreground: p.onPrimary, background: p.primaryPressed, border: p.primary),
                    hovered: Control(foreground: p.onPrimary, background: p.primaryHovered, border: p.primary),
                    focused: Control(foreground: p.onPrimary, background: p.primary, border: p.outline),
                    disabled: disabled,
                    selected: Control(foreground: p.onPrimary, background: p.primary, border: p.primary)
                ),
                // Everything else is a tinted wash with coloured text.
                secondaryButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: p.secondary, background: p.secondaryContainer, border: p.secondaryEdge),
                    pressed: Control(foreground: p.secondary, background: p.secondarySubtle, border: p.secondaryEdgeStrong),
                    hovered: Control(foreground: p.secondary, background: p.secondaryContainer, border: p.secondaryEdgeStrong),
                    focused: Control(foreground: p.secondary, background: p.secondaryContainer, border: p.secondary),
                    disabled: disabled,
                    selected: Control(foreground: p.onSecondary, background: p.secondary, border: p.secondary)
                ),
                dangerButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: p.error, background: p.errorContainer, border: p.errorEdge),
                    pressed: Control(foreground: p.error, background: p.errorContainerPressed, border: p.errorEdgeStrong),
                    hovered: Control(foreground: p.error, background: p.errorContainer, border: p.errorEdgeStrong),
                    focused: Control(foreground: p.error, background: p.errorContainer, border: p.error),
                    disabled: disabled,
                    selected: Control(foreground: p.onError, background: p.error, border: p.error)
                ),
                ghostButton: SemanticInteractiveControlStates(
                    rest: Control(foreground: p.onBackground, background: .clear, border: .clear),
                    pressed: Control(foreground: p.onBackground, background: p.surfaceVariant, border: .clear),
                    hovered: Control(foreground: p.onBackground, background: p.surfaceVariantHovered, border: .clear),
                    focused: Control(foreground: p.onBackground, background: .clear, border: p.outline),
                    disabled: Control(foreground: p.outline, background: .clear, border: .clear),
                    selected: Control(foreground: p.onBackground, background: p.primarySubtle, border: p.outline)
                ),
                cardLoadingOverlay: p.surfaceContainer
            ),
            shadow: p.shadow
        )
    }

    public var spacing: any SemanticSpacing { factory.spacing(scale: scale) }
    public var sizing: any SemanticSizing { factory.sizing(scale: scale) }

    public var typography: any SemanticTypography {
        let sans = factory.typography(scale: scale, actionWeight: .medium, design: .default)
        let serif = factory.typography(scale: scale, actionWeight: .medium, design: headingDesign)
        return ThemeSemanticTypography(
            app: SemanticTypographySet(
                display: serif.app.display,
                heading: serif.app.heading,
                title: serif.app.title,
                body: sans.app.body,
                label: sans.app.label,
                caption: sans.app.caption,
                warning: sans.app.warning,
                action: sans.app.action,
                meta: sans.app.meta,
                code: sans.app.code,
                iconSymbol: sans.app.iconSymbol
            ),
            axes: sans.axes
        )
    }

    public var radius: any SemanticRadius {
        ThemeSemanticRadius(
            control: 8 * scale.radiusScale,
            surface: 12 * scale.radiusScale,
            pill: Primitives.standard.radius.pill
        )
    }

    public var elevation: any SemanticElevation { factory.elevation() }
    public var motion: any SemanticMotion { factory.motion() }
}
