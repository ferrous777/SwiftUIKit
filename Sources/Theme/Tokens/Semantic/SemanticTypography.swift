import SwiftUI

public struct SemanticFontToken: Sendable {
    public let size: CGFloat
    public let weight: Font.Weight
    public let design: Font.Design

    public init(size: CGFloat, weight: Font.Weight, design: Font.Design) {
        self.size = size
        self.weight = weight
        self.design = design
    }

    public var font: Font {
        .system(size: size, weight: weight, design: design)
    }
}

public struct SemanticTypographySet: Sendable {
    public let display: SemanticFontToken
    public let title: SemanticFontToken
    public let body: SemanticFontToken
    public let label: SemanticFontToken
    public let buttonLabel: SemanticFontToken

    public init(
        display: SemanticFontToken,
        title: SemanticFontToken,
        body: SemanticFontToken,
        label: SemanticFontToken,
        buttonLabel: SemanticFontToken
    ) {
        self.display = display
        self.title = title
        self.body = body
        self.label = label
        self.buttonLabel = buttonLabel
    }
}

public protocol SemanticTypography: Sendable {
    var app: SemanticTypographySet { get }
}
