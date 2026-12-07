import SwiftUI

public protocol SemanticMotion: Sendable {
    var subtle: Animation { get }
    var standard: Animation { get }
    var emphasized: Animation { get }
    var tooltipDelay: Duration { get }
    var bannerAutoDismiss: Duration { get }
}
