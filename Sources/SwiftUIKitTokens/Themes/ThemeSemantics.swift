import SwiftUI

struct ThemeSemanticColors: SemanticColors {
    let background: SemanticBackgroundColors
    let surface: SemanticSurfaceColors
    let overlay: SemanticOverlayColors
    let fill: SemanticFillColors
    let text: SemanticTextColors
    let icon: SemanticIconColors
    let texture: SemanticTextureValues
    let border: SemanticBorderColors
    let feedback: SemanticFeedbackColors
    let interactive: SemanticInteractiveColors
    var shadow: Color = .black
}

struct ThemeSemanticSpacing: SemanticSpacing {
    let inset: SemanticInsetSpacing
    let stack: SemanticStackSpacing
    let gutter: CGFloat
}

struct ThemeSemanticSizing: SemanticSizing {
    let app: SemanticSizingSet
}

struct ThemeSemanticTypography: SemanticTypography {
    let app: SemanticTypographySet
    let axes: SemanticTypographyAxes
}

struct ThemeSemanticRadius: SemanticRadius {
    let control: CGFloat
    let surface: CGFloat
    let pill: CGFloat
}

struct ThemeSemanticElevation: SemanticElevation {
    let flat: CGFloat
    let raised: CGFloat
    let overlay: CGFloat
}

struct ThemeSemanticMotion: SemanticMotion {
    let subtle: Animation
    let standard: Animation
    let emphasized: Animation
    let tooltipDelay: Duration
    let bannerAutoDismiss: Duration
}
