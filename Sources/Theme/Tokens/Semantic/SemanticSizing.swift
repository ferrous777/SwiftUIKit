import SwiftUI

public struct SemanticSizingSet: Sendable {
    public let controlHeight: CGFloat
    public let controlMinWidth: CGFloat
    public let icon: CGFloat

    public init(controlHeight: CGFloat, controlMinWidth: CGFloat, icon: CGFloat) {
        self.controlHeight = controlHeight
        self.controlMinWidth = controlMinWidth
        self.icon = icon
    }
}

public protocol SemanticSizing: Sendable {
    var app: SemanticSizingSet { get }
}
