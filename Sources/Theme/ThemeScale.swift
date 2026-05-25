import SwiftUI

public protocol Scale: Sendable {
    var spacingScale: CGFloat { get }
    var sizingScale: CGFloat { get }
    var typographyScale: CGFloat { get }
    var radiusScale: CGFloat { get }
    var typographyWeightOffset: Int { get }
}

public struct BalancedScale: Scale {
    public init() {}
    public let spacingScale: CGFloat = 1.0
    public let sizingScale: CGFloat = 1.0
    public let typographyScale: CGFloat = 1.0
    public let radiusScale: CGFloat = 1.0
    public let typographyWeightOffset: Int = 0
}

public struct CompactScale: Scale {
    public init() {}
    public let spacingScale: CGFloat = 0.84
    public let sizingScale: CGFloat = 0.9
    public let typographyScale: CGFloat = 0.94
    public let radiusScale: CGFloat = 0.9
    public let typographyWeightOffset: Int = -1
}

public struct MegaScale: Scale {
    public init() {}
    public let spacingScale: CGFloat = 1.25
    public let sizingScale: CGFloat = 1.18
    public let typographyScale: CGFloat = 1.12
    public let radiusScale: CGFloat = 1.08
    public let typographyWeightOffset: Int = 1
}

public extension Scale where Self == BalancedScale {
    static var balanced: BalancedScale { .init() }
}

public extension Scale where Self == CompactScale {
    static var compact: CompactScale { .init() }
}

public extension Scale where Self == MegaScale {
    static var mega: MegaScale { .init() }
}
