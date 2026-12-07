import SwiftUI

struct ThemeFactory {
    let primitives: Primitives

    private func scaled(_ value: CGFloat, by scale: CGFloat) -> CGFloat {
        value * scale
    }

    func colors(
        backgroundCanvas: Color,
        backgroundRaised: Color,
        backgroundOverlay: Color,
        surfacePrimary: Color,
        surfaceSecondary: Color,
        surfaceInverse: Color,
        overlayPrimary: Color,
        overlaySecondary: Color,
        fillPrimary: Color,
        fillSecondary: Color,
        fillTertiary: Color,
        textPrimary: Color,
        textSecondary: Color,
        textDisabled: Color,
        textOnPrimary: Color,
        iconPrimary: Color,
        iconSecondary: Color,
        iconDisabled: Color,
        iconOnPrimary: Color,
        texture: SemanticTextureValues,
        borderSubtle: Color,
        borderStrong: Color,
        focus: Color,
        danger: SemanticFeedbackPair,
        success: SemanticFeedbackPair,
        warning: SemanticFeedbackPair,
        info: SemanticFeedbackPair,
        interactive: SemanticInteractiveColors,
        shadow: Color = .black
    ) -> ThemeSemanticColors {
        ThemeSemanticColors(
            background: SemanticBackgroundColors(
                canvas: backgroundCanvas,
                raised: backgroundRaised,
                overlay: backgroundOverlay
            ),
            surface: SemanticSurfaceColors(
                primary: surfacePrimary,
                secondary: surfaceSecondary,
                inverse: surfaceInverse
            ),
            overlay: SemanticOverlayColors(
                primary: overlayPrimary,
                secondary: overlaySecondary
            ),
            fill: SemanticFillColors(
                primary: fillPrimary,
                secondary: fillSecondary,
                tertiary: fillTertiary
            ),
            text: SemanticTextColors(
                primary: textPrimary,
                secondary: textSecondary,
                disabled: textDisabled,
                onPrimary: textOnPrimary
            ),
            icon: SemanticIconColors(
                primary: iconPrimary,
                secondary: iconSecondary,
                disabled: iconDisabled,
                onPrimary: iconOnPrimary
            ),
            texture: texture,
            border: SemanticBorderColors(
                subtle: borderSubtle,
                strong: borderStrong,
                focus: focus
            ),
            feedback: SemanticFeedbackColors(
                danger: danger,
                success: success,
                warning: warning,
                info: info
            ),
            interactive: interactive,
            shadow: shadow
        )
    }

    func spacing(scale: any Scale) -> ThemeSemanticSpacing {
        ThemeSemanticSpacing(
            inset: SemanticInsetSpacing(
                compact: scaled(primitives.space.key50, by: scale.spacingScale),
                regular: scaled(primitives.space.key100, by: scale.spacingScale),
                spacious: scaled(primitives.space.key150, by: scale.spacingScale)
            ),
            stack: SemanticStackSpacing(
                tight: scaled(primitives.space.key50, by: scale.spacingScale),
                regular: scaled(primitives.space.key75, by: scale.spacingScale),
                loose: scaled(primitives.space.key125, by: scale.spacingScale)
            ),
            gutter: scaled(primitives.space.key125, by: scale.spacingScale)
        )
    }

    func sizing(scale: any Scale) -> ThemeSemanticSizing {
        ThemeSemanticSizing(
            app: SemanticSizingSet(
                controlHeight: scaled(primitives.sizing.controlHeight100, by: scale.sizingScale),
                controlMinWidth: scaled(primitives.sizing.controlMinWidth100, by: scale.sizingScale),
                icon: scaled(primitives.sizing.icon100, by: scale.sizingScale)
            )
        )
    }

    private func scaledFontSize(_ size: CGFloat, scale: any Scale) -> CGFloat {
        size * scale.typographyScale
    }

    private func adjustedWeight(_ base: Font.Weight, scale: any Scale) -> Font.Weight {
        let ladder: [Font.Weight] = [.ultraLight, .thin, .light, .regular, .medium, .semibold, .bold, .heavy, .black]
        guard let index = ladder.firstIndex(of: base) else {
            return base
        }
        let next = min(max(index + scale.typographyWeightOffset, 0), ladder.count - 1)
        return ladder[next]
    }

    private func fontToken(size: CGFloat, weight: Font.Weight, design: Font.Design, scale: any Scale) -> SemanticFontToken {
        SemanticFontToken(
            size: scaledFontSize(size, scale: scale),
            weight: adjustedWeight(weight, scale: scale),
            design: design
        )
    }

    func typography(scale: any Scale, actionWeight: Font.Weight, design: Font.Design) -> ThemeSemanticTypography {
        let axes = SemanticTypographyAxes(
            families: SemanticTypographyFamilies(),
            weights: SemanticTypographyWeights(
                regular: .regular,
                medium: .medium,
                semibold: .semibold,
                bold: .bold,
                heavy: .heavy
            ),
            sizes: SemanticTypographySizes(
                text75: scaledFontSize(primitives.type.size.key75, scale: scale),
                text88: scaledFontSize(primitives.type.size.key88, scale: scale),
                text100: scaledFontSize(primitives.type.size.key100, scale: scale),
                text113: scaledFontSize(primitives.type.size.key113, scale: scale),
                text125: scaledFontSize(primitives.type.size.key125, scale: scale),
                text138: scaledFontSize(primitives.type.size.key138, scale: scale),
                text150: scaledFontSize(primitives.type.size.key150, scale: scale),
                text163: scaledFontSize(primitives.type.size.key163, scale: scale),
                text175: scaledFontSize(primitives.type.size.key175, scale: scale),
                text188: scaledFontSize(primitives.type.size.key188, scale: scale),
                text200: scaledFontSize(primitives.type.size.key200, scale: scale),
                actionCompact: scaledFontSize(primitives.type.size.key75, scale: scale),
                actionRegular: scaledFontSize(primitives.type.size.key88, scale: scale),
                actionLarge: scaledFontSize(primitives.type.size.key100, scale: scale)
            )
        )

        return ThemeSemanticTypography(
            app: SemanticTypographySet(
                display: fontToken(size: primitives.type.size.key200, weight: primitives.type.weight.bold, design: design, scale: scale),
                title: fontToken(size: primitives.type.size.key113, weight: primitives.type.weight.semibold, design: design, scale: scale),
                body: fontToken(size: primitives.type.size.key100, weight: primitives.type.weight.regular, design: design, scale: scale),
                label: fontToken(size: primitives.type.size.key88, weight: primitives.type.weight.regular, design: design, scale: scale),
                action: fontToken(size: primitives.type.size.key88, weight: actionWeight, design: design, scale: scale),
                meta: fontToken(size: primitives.type.size.key75, weight: primitives.type.weight.regular, design: design, scale: scale),
                code: fontToken(size: primitives.type.size.key88, weight: primitives.type.weight.regular, design: .monospaced, scale: scale),
                iconSymbol: fontToken(size: primitives.type.size.key100, weight: primitives.type.weight.bold, design: .default, scale: scale)
            ),
            axes: axes
        )
    }

    func radius(scale: any Scale) -> ThemeSemanticRadius {
        ThemeSemanticRadius(
            control: scaled(primitives.radius.sm, by: scale.radiusScale),
            surface: scaled(primitives.radius.lg, by: scale.radiusScale),
            pill: primitives.radius.pill
        )
    }

    func elevation() -> ThemeSemanticElevation {
        ThemeSemanticElevation(
            flat: primitives.elevation.e0,
            raised: primitives.elevation.e1,
            overlay: primitives.elevation.e2
        )
    }

    func motion() -> ThemeSemanticMotion {
        ThemeSemanticMotion(
            subtle: .easeInOut(duration: primitives.duration.fast),
            standard: .easeInOut(duration: primitives.duration.standard),
            emphasized: primitives.easing.emphasized,
            tooltipDelay: .seconds(primitives.duration.tooltipDelay),
            bannerAutoDismiss: .seconds(primitives.duration.bannerAutoDismiss)
        )
    }
}
