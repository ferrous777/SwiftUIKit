import SwiftUI

public protocol SemanticRadius: Sendable {
    var control: CGFloat { get }
    var surface: CGFloat { get }
    var pill: CGFloat { get }
}
