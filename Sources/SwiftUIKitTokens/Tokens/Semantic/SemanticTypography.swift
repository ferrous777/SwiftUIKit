import SwiftUI

public struct SemanticFontToken: Sendable {
    public let familyName: String?
    public let size: CGFloat
    public let weight: Font.Weight
    public let design: Font.Design

    public init(familyName: String? = nil, size: CGFloat, weight: Font.Weight, design: Font.Design) {
        self.familyName = familyName
        self.size = size
        self.weight = weight
        self.design = design
    }

    public var font: Font {
        guard let familyName else {
            return .system(size: size, weight: weight, design: design)
        }
        return .custom(familyName, size: size)
            .weight(weight)
    }
}

public enum SemanticTypographyPurpose: Sendable {
    case display
    case heading
    case title
    case body
    case label
    case caption
    case warning
    case action
    case meta
    case code
    case iconSymbol
}

public enum SemanticTypographyEmphasis: Sendable {
    case `default`
    case subtle
    case strong
}

public enum SemanticTypographyProminence: Sendable {
    case `default`
    case quiet
    case loud
}

public enum SemanticTypographySizeContext: Sendable {
    case compact
    case regular
    case large
}

public struct SemanticTypographyFamilies: Sendable {
    public let displayFamily: String?
    public let titleFamily: String?
    public let bodyFamily: String?
    public let labelFamily: String?
    public let actionFamily: String?
    public let codeFamily: String?
    public let iconSymbolFamily: String?

    public init(
        displayFamily: String? = nil,
        titleFamily: String? = nil,
        bodyFamily: String? = nil,
        labelFamily: String? = nil,
        actionFamily: String? = nil,
        codeFamily: String? = nil,
        iconSymbolFamily: String? = nil
    ) {
        self.displayFamily = displayFamily
        self.titleFamily = titleFamily
        self.bodyFamily = bodyFamily
        self.labelFamily = labelFamily
        self.actionFamily = actionFamily
        self.codeFamily = codeFamily
        self.iconSymbolFamily = iconSymbolFamily
    }
}

public struct SemanticTypographyWeights: Sendable {
    public let regular: Font.Weight
    public let medium: Font.Weight
    public let semibold: Font.Weight
    public let bold: Font.Weight
    public let heavy: Font.Weight

    public init(
        regular: Font.Weight = .regular,
        medium: Font.Weight = .medium,
        semibold: Font.Weight = .semibold,
        bold: Font.Weight = .bold,
        heavy: Font.Weight = .heavy
    ) {
        self.regular = regular
        self.medium = medium
        self.semibold = semibold
        self.bold = bold
        self.heavy = heavy
    }
}

public struct SemanticTypographySizes: Sendable {
    public let text75: CGFloat
    public let text88: CGFloat
    public let text100: CGFloat
    public let text113: CGFloat
    public let text125: CGFloat
    public let text138: CGFloat
    public let text150: CGFloat
    public let text163: CGFloat
    public let text175: CGFloat
    public let text188: CGFloat
    public let text200: CGFloat
    public let actionCompact: CGFloat
    public let actionRegular: CGFloat
    public let actionLarge: CGFloat

    public init(
        text75: CGFloat = 12,
        text88: CGFloat = 14,
        text100: CGFloat = 16,
        text113: CGFloat = 18,
        text125: CGFloat = 20,
        text138: CGFloat = 22,
        text150: CGFloat = 24,
        text163: CGFloat = 26,
        text175: CGFloat = 28,
        text188: CGFloat = 30,
        text200: CGFloat = 32,
        actionCompact: CGFloat = 12,
        actionRegular: CGFloat = 14,
        actionLarge: CGFloat = 16
    ) {
        self.text75 = text75
        self.text88 = text88
        self.text100 = text100
        self.text113 = text113
        self.text125 = text125
        self.text138 = text138
        self.text150 = text150
        self.text163 = text163
        self.text175 = text175
        self.text188 = text188
        self.text200 = text200
        self.actionCompact = actionCompact
        self.actionRegular = actionRegular
        self.actionLarge = actionLarge
    }

}

public struct SemanticTypographyLineHeights: Sendable {
    public let text75: CGFloat
    public let text88: CGFloat
    public let text100: CGFloat
    public let text113: CGFloat
    public let text125: CGFloat
    public let text138: CGFloat
    public let text150: CGFloat
    public let text163: CGFloat
    public let text175: CGFloat
    public let text188: CGFloat
    public let text200: CGFloat
    public let actionCompact: CGFloat
    public let actionRegular: CGFloat
    public let actionLarge: CGFloat

    public init(
        text75: CGFloat = 16,
        text88: CGFloat = 20,
        text100: CGFloat = 22,
        text113: CGFloat = 24,
        text125: CGFloat = 26,
        text138: CGFloat = 28,
        text150: CGFloat = 30,
        text163: CGFloat = 32,
        text175: CGFloat = 34,
        text188: CGFloat = 36,
        text200: CGFloat = 40,
        actionCompact: CGFloat = 16,
        actionRegular: CGFloat = 20,
        actionLarge: CGFloat = 22
    ) {
        self.text75 = text75
        self.text88 = text88
        self.text100 = text100
        self.text113 = text113
        self.text125 = text125
        self.text138 = text138
        self.text150 = text150
        self.text163 = text163
        self.text175 = text175
        self.text188 = text188
        self.text200 = text200
        self.actionCompact = actionCompact
        self.actionRegular = actionRegular
        self.actionLarge = actionLarge
    }

}

public struct SemanticTypographyTrackings: Sendable {
    public let display: CGFloat
    public let title: CGFloat
    public let body: CGFloat
    public let label: CGFloat
    public let action: CGFloat
    public let code: CGFloat
    public let meta: CGFloat

    public init(
        display: CGFloat = 0,
        title: CGFloat = 0,
        body: CGFloat = 0,
        label: CGFloat = 0,
        action: CGFloat = 0,
        code: CGFloat = 0,
        meta: CGFloat = 0
    ) {
        self.display = display
        self.title = title
        self.body = body
        self.label = label
        self.action = action
        self.code = code
        self.meta = meta
    }
}

public struct SemanticTypographyAxes: Sendable {
    public let families: SemanticTypographyFamilies
    public let weights: SemanticTypographyWeights
    public let sizes: SemanticTypographySizes
    public let lineHeights: SemanticTypographyLineHeights
    public let trackings: SemanticTypographyTrackings

    public init(
        families: SemanticTypographyFamilies = .init(),
        weights: SemanticTypographyWeights = .init(),
        sizes: SemanticTypographySizes = .init(),
        lineHeights: SemanticTypographyLineHeights = .init(),
        trackings: SemanticTypographyTrackings = .init()
    ) {
        self.families = families
        self.weights = weights
        self.sizes = sizes
        self.lineHeights = lineHeights
        self.trackings = trackings
    }
}

private let semanticTypographyWeightLadder: [Font.Weight] = [
    .regular,
    .medium,
    .semibold,
    .bold,
    .heavy
]

private func semanticTypographyAdjustedWeight(
    _ base: Font.Weight,
    emphasis: SemanticTypographyEmphasis,
    prominence: SemanticTypographyProminence
) -> Font.Weight {
    guard let index = semanticTypographyWeightLadder.firstIndex(of: base) else {
        return base
    }

    let emphasisOffset: Int = switch emphasis {
    case .default: 0
    case .subtle: -1
    case .strong: 1
    }
    let prominenceOffset: Int = switch prominence {
    case .default: 0
    case .quiet: -1
    case .loud: 1
    }
    let next = min(max(index + emphasisOffset + prominenceOffset, 0), semanticTypographyWeightLadder.count - 1)
    return semanticTypographyWeightLadder[next]
}

public struct SemanticTypographySet: Sendable {
    public let display: SemanticFontToken
    public let heading: SemanticFontToken
    public let title: SemanticFontToken
    public let body: SemanticFontToken
    public let label: SemanticFontToken
    public let caption: SemanticFontToken
    public let warning: SemanticFontToken
    public let action: SemanticFontToken
    public let meta: SemanticFontToken
    public let code: SemanticFontToken
    public let iconSymbol: SemanticFontToken

    public init(
        display: SemanticFontToken,
        heading: SemanticFontToken? = nil,
        title: SemanticFontToken,
        body: SemanticFontToken,
        label: SemanticFontToken,
        caption: SemanticFontToken? = nil,
        warning: SemanticFontToken? = nil,
        action: SemanticFontToken,
        meta: SemanticFontToken? = nil,
        code: SemanticFontToken? = nil,
        iconSymbol: SemanticFontToken? = nil
    ) {
        self.display = display
        self.heading = heading ?? title
        self.title = title
        self.body = body
        self.label = label
        self.caption = caption ?? label
        self.warning = warning ?? label
        self.action = action
        self.meta = meta ?? label
        self.code = code ?? body
        self.iconSymbol = iconSymbol ?? label
    }

    public func token(
        for purpose: SemanticTypographyPurpose,
        emphasis: SemanticTypographyEmphasis = .default,
        prominence: SemanticTypographyProminence = .default,
        sizeContext: SemanticTypographySizeContext = .regular
    ) -> SemanticFontToken {
        let base: SemanticFontToken = switch purpose {
        case .display: display
        case .heading: heading
        case .title: title
        case .body: body
        case .label: label
        case .caption: caption
        case .warning: warning
        case .action: action
        case .meta: meta
        case .code: code
        case .iconSymbol: iconSymbol
        }

        let contextSize: CGFloat = switch (purpose, sizeContext) {
        case (.action, .compact): max(1, base.size * 0.86)
        case (.action, .regular): base.size
        case (.action, .large): base.size * 1.14
        default: base.size
        }

        return SemanticFontToken(
            familyName: base.familyName,
            size: contextSize,
            weight: semanticTypographyAdjustedWeight(base.weight, emphasis: emphasis, prominence: prominence),
            design: base.design
        )
    }
}

public protocol SemanticTypography: Sendable {
    var app: SemanticTypographySet { get }
    var axes: SemanticTypographyAxes { get }
}

public extension SemanticTypography {
    var axes: SemanticTypographyAxes { .init() }

    func token(
        for purpose: SemanticTypographyPurpose,
        emphasis: SemanticTypographyEmphasis = .default,
        prominence: SemanticTypographyProminence = .default,
        sizeContext: SemanticTypographySizeContext = .regular
    ) -> SemanticFontToken {
        app.token(for: purpose, emphasis: emphasis, prominence: prominence, sizeContext: sizeContext)
    }
}
