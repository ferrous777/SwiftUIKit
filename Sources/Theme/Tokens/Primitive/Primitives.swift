import SwiftUI

// MARK: - Primitive Scales

public enum PaletteTone: Int, CaseIterable, Sendable {
    case tone50 = 50
    case tone100 = 100
    case tone300 = 300
    case tone500 = 500
    case tone700 = 700
    case tone900 = 900
}

public struct ColorRamp: Sendable {
    public var tone50: Color
    public var tone100: Color
    public var tone300: Color
    public var tone500: Color
    public var tone700: Color
    public var tone900: Color

    public init(
        tone50: Color,
        tone100: Color,
        tone300: Color,
        tone500: Color,
        tone700: Color,
        tone900: Color
    ) {
        self.tone50 = tone50
        self.tone100 = tone100
        self.tone300 = tone300
        self.tone500 = tone500
        self.tone700 = tone700
        self.tone900 = tone900
    }

    public func color(for tone: PaletteTone) -> Color {
        switch tone {
        case .tone50: return tone50
        case .tone100: return tone100
        case .tone300: return tone300
        case .tone500: return tone500
        case .tone700: return tone700
        case .tone900: return tone900
        }
    }
}

public struct Palette: Sendable {
    public var blue: ColorRamp
    public var green: ColorRamp
    public var red: ColorRamp
    public var yellow: ColorRamp
    public var neutral: ColorRamp

    public init(
        blue: ColorRamp,
        green: ColorRamp,
        red: ColorRamp,
        yellow: ColorRamp,
        neutral: ColorRamp
    ) {
        self.blue = blue
        self.green = green
        self.red = red
        self.yellow = yellow
        self.neutral = neutral
    }
}

public struct SpaceScale: Sendable {
    public var key25: CGFloat
    public var key50: CGFloat
    public var key75: CGFloat
    public var key100: CGFloat
    public var key125: CGFloat
    public var key150: CGFloat
    public var key200: CGFloat

    public init(key100: CGFloat = 16) {
        self.key25 = key100 * 0.25
        self.key50 = key100 * 0.5
        self.key75 = key100 * 0.75
        self.key100 = key100
        self.key125 = key100 * 1.25
        self.key150 = key100 * 1.5
        self.key200 = key100 * 2.0
    }
}

public struct SizingScale: Sendable {
    public var controlHeight100: CGFloat
    public var controlMinWidth100: CGFloat
    public var icon100: CGFloat

    public init(controlHeight100: CGFloat = 40, controlMinWidth100: CGFloat = 88, icon100: CGFloat = 18) {
        self.controlHeight100 = controlHeight100
        self.controlMinWidth100 = controlMinWidth100
        self.icon100 = icon100
    }
}

public struct RadiusScale: Sendable {
    public var none: CGFloat
    public var xs: CGFloat
    public var sm: CGFloat
    public var md: CGFloat
    public var lg: CGFloat
    public var xl: CGFloat
    public var pill: CGFloat

    public init() {
        none = 0
        xs = 4
        sm = 8
        md = 12
        lg = 16
        xl = 24
        pill = 999
    }
}

public struct TypeSizeScale: Sendable {
    public var key75: CGFloat
    public var key88: CGFloat
    public var key100: CGFloat
    public var key113: CGFloat
    public var key125: CGFloat
    public var key138: CGFloat
    public var key150: CGFloat
    public var key163: CGFloat
    public var key175: CGFloat
    public var key188: CGFloat
    public var key200: CGFloat

    public init(key100: CGFloat = 16) {
        self.key75 = key100 * 0.75
        self.key88 = key100 * 0.875
        self.key100 = key100
        self.key113 = key100 * 1.125
        self.key125 = key100 * 1.25
        self.key138 = key100 * 1.375
        self.key150 = key100 * 1.5
        self.key163 = key100 * 1.625
        self.key175 = key100 * 1.75
        self.key188 = key100 * 1.875
        self.key200 = key100 * 2.0
    }

}

public struct TypeWeightScale: Sendable {
    public var regular: Font.Weight
    public var semibold: Font.Weight
    public var bold: Font.Weight
    public var heavy: Font.Weight

    public init() {
        regular = .regular
        semibold = .semibold
        bold = .bold
        heavy = .heavy
    }
}

public struct TypeDesignScale: Sendable {
    public var standard: Font.Design
    public var accent: Font.Design
    public var expressive: Font.Design

    public init() {
        standard = .default
        accent = .serif
        expressive = .rounded
    }
}

public struct TypeScale: Sendable {
    public var size: TypeSizeScale
    public var weight: TypeWeightScale
    public var design: TypeDesignScale

    public init(
        size: TypeSizeScale = TypeSizeScale(),
        weight: TypeWeightScale = TypeWeightScale(),
        design: TypeDesignScale = TypeDesignScale()
    ) {
        self.size = size
        self.weight = weight
        self.design = design
    }
}

public struct ElevationScale: Sendable {
    public var e0: CGFloat
    public var e1: CGFloat
    public var e2: CGFloat
    public var e3: CGFloat

    public init() {
        e0 = 0
        e1 = 2
        e2 = 6
        e3 = 10
    }
}

public struct DurationScale: Sendable {
    public var instant: Double
    public var fast: Double
    public var standard: Double
    public var slow: Double
    public var tooltipDelay: Double
    public var bannerAutoDismiss: Double

    public init() {
        instant = 0
        fast = 0.15
        standard = 0.3
        slow = 0.6
        tooltipDelay = 0.28
        bannerAutoDismiss = 4.0
    }
}

public struct EasingScale: Sendable {
    public var standard: Animation
    public var emphasized: Animation

    public init() {
        standard = .easeInOut(duration: 0.3)
        emphasized = .spring(response: 0.42, dampingFraction: 0.9)
    }
}

public struct Primitives: Sendable {
    public var palette: Palette
    public var space: SpaceScale
    public var sizing: SizingScale
    public var radius: RadiusScale
    public var type: TypeScale
    public var elevation: ElevationScale
    public var duration: DurationScale
    public var easing: EasingScale

    public init(
        palette: Palette,
        space: SpaceScale = SpaceScale(),
        sizing: SizingScale = SizingScale(),
        radius: RadiusScale = RadiusScale(),
        type: TypeScale = TypeScale(),
        elevation: ElevationScale = ElevationScale(),
        duration: DurationScale = DurationScale(),
        easing: EasingScale = EasingScale()
    ) {
        self.palette = palette
        self.space = space
        self.sizing = sizing
        self.radius = radius
        self.type = type
        self.elevation = elevation
        self.duration = duration
        self.easing = easing
    }
}

public extension Primitives {
    static var standard: Primitives {
        Primitives(
            palette: Palette(
                blue: ColorRamp(
                    tone50: Color(red: 0.90, green: 0.95, blue: 1.0),
                    tone100: Color(red: 0.84, green: 0.91, blue: 0.99),
                    tone300: Color(red: 0.53, green: 0.73, blue: 0.95),
                    tone500: Color.blue,
                    tone700: Color(red: 0.08, green: 0.31, blue: 0.72),
                    tone900: Color(red: 0.03, green: 0.16, blue: 0.43)
                ),
                green: ColorRamp(
                    tone50: Color(red: 0.91, green: 1.0, blue: 0.93),
                    tone100: Color(red: 0.82, green: 0.97, blue: 0.86),
                    tone300: Color(red: 0.52, green: 0.86, blue: 0.62),
                    tone500: Color.green,
                    tone700: Color(red: 0.10, green: 0.51, blue: 0.21),
                    tone900: Color(red: 0.03, green: 0.26, blue: 0.10)
                ),
                red: ColorRamp(
                    tone50: Color(red: 1.0, green: 0.92, blue: 0.92),
                    tone100: Color(red: 1.0, green: 0.84, blue: 0.84),
                    tone300: Color(red: 0.94, green: 0.55, blue: 0.55),
                    tone500: Color.red,
                    tone700: Color(red: 0.72, green: 0.15, blue: 0.15),
                    tone900: Color(red: 0.40, green: 0.05, blue: 0.08)
                ),
                yellow: ColorRamp(
                    tone50: Color(red: 1.0, green: 0.98, blue: 0.90),
                    tone100: Color(red: 1.0, green: 0.95, blue: 0.76),
                    tone300: Color(red: 0.97, green: 0.85, blue: 0.43),
                    tone500: Color.yellow,
                    tone700: Color(red: 0.76, green: 0.58, blue: 0.03),
                    tone900: Color(red: 0.45, green: 0.33, blue: 0.02)
                ),
                neutral: ColorRamp(
                    tone50: Color(red: 0.97, green: 0.97, blue: 0.98),
                    tone100: Color(red: 0.94, green: 0.95, blue: 0.96),
                    tone300: Color(red: 0.80, green: 0.82, blue: 0.85),
                    tone500: Color(red: 0.47, green: 0.50, blue: 0.55),
                    tone700: Color(red: 0.23, green: 0.25, blue: 0.30),
                    tone900: Color(red: 0.10, green: 0.11, blue: 0.13)
                )
            )
        )
    }
}
