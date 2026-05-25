import SwiftUI

public struct SemanticInsetSpacing: Sendable {
    public let compact: CGFloat
    public let regular: CGFloat
    public let spacious: CGFloat

    public init(compact: CGFloat, regular: CGFloat, spacious: CGFloat) {
        self.compact = compact
        self.regular = regular
        self.spacious = spacious
    }
}

public struct SemanticStackSpacing: Sendable {
    public let tight: CGFloat
    public let regular: CGFloat
    public let loose: CGFloat

    public init(tight: CGFloat, regular: CGFloat, loose: CGFloat) {
        self.tight = tight
        self.regular = regular
        self.loose = loose
    }
}

public protocol SemanticSpacing: Sendable {
    var inset: SemanticInsetSpacing { get }
    var stack: SemanticStackSpacing { get }
    var gutter: CGFloat { get }
}
