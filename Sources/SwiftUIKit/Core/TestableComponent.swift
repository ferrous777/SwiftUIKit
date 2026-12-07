import SwiftUI

/// A component that exposes the values it was built with, so tests can check them
/// without rendering the view.
@MainActor
public protocol TestableComponent {
    associatedtype TestableState
    var testableState: TestableState { get }
}
