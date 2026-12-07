import SwiftUI

@MainActor
public struct DSNavigationLink<Label: View, Destination: View>: View {
    @Environment(\.dsNavigationLinkStyle) private var style

    private let destination: Destination
    private let label: Label

    public init(
        @ViewBuilder destination: () -> Destination,
        @ViewBuilder label: () -> Label
    ) {
        self.destination = destination()
        self.label = label()
    }

    public var body: some View {
        let configuration = DSNavigationLinkConfiguration(
            destination: AnyView(destination),
            label: AnyView(label)
        )

        style.resolve(configuration: configuration)
    }
}
