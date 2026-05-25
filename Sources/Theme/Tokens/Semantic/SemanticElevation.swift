import SwiftUI

public protocol SemanticElevation: Sendable {
    var flat: CGFloat { get }
    var raised: CGFloat { get }
    var overlay: CGFloat { get }
}
