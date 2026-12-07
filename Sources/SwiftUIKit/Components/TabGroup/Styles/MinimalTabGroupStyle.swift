import SwiftUI

// MARK: - MinimalTabGroupStyle

public struct MinimalTabGroupStyle: TabGroupStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            tabsRow(configuration: configuration)

            Group {
                if configuration.isLoading {
                    ProgressView()
                        .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, theme.spacing.inset.spacious)
                } else {
                    configuration.content
                }
            }
            .padding(theme.spacing.inset.regular)
            .background(theme.colors.surface.primary)
            .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                    .stroke(theme.colors.border.subtle, lineWidth: 1)
            )
        }
    }

    @MainActor
    private func tabsRow(configuration: Configuration) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: theme.spacing.stack.tight) {
                ForEach(configuration.tabs) { tab in
                    let isSelected = configuration.selection == tab.id
                    let states = theme.colors.interactive.secondaryButton
                    let palette = isSelected ? states.selected : states.rest

                    Button {
                        configuration.onSelect(tab.id)
                    } label: {
                        HStack(spacing: theme.spacing.stack.tight) {
                            if let symbol = tab.symbol {
                                Image(systemName: symbol)
                            }
                            Text(tab.title)
                        }
                        .font(theme.typography.app.action.font)
                        .foregroundStyle(palette.foreground)
                        .padding(.horizontal, theme.spacing.inset.regular)
                        .padding(.vertical, theme.spacing.inset.compact)
                        .frame(minHeight: theme.sizing.app.controlHeight)
                        .background(palette.background)
                        .overlay(
                            RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                                .stroke(palette.border, lineWidth: 1)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .animation(theme.motion.subtle, value: configuration.selection)
                }
            }
            .padding(.vertical, 1)
        }
    }
}

public struct SegmentedTabGroupStyle: TabGroupStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            HStack(spacing: theme.spacing.stack.tight) {
                ForEach(configuration.tabs) { tab in
                    let isSelected = configuration.selection == tab.id

                    Button {
                        configuration.onSelect(tab.id)
                    } label: {
                        VStack(spacing: theme.spacing.stack.tight) {
                            HStack(spacing: theme.spacing.stack.tight) {
                                if let symbol = tab.symbol {
                                    Image(systemName: symbol)
                                }
                                Text(tab.title)
                            }
                            .font(theme.typography.app.action.font)
                            .frame(maxWidth: .infinity)

                            Rectangle()
                                .fill(isSelected ? theme.colors.border.focus : .clear)
                                .frame(height: 2)
                        }
                        .foregroundStyle(isSelected ? theme.colors.text.primary : theme.colors.text.secondary)
                        .padding(.horizontal, theme.spacing.inset.compact)
                        .padding(.top, theme.spacing.inset.compact)
                    }
                    .buttonStyle(.plain)
                }
            }

            Group {
                if configuration.isLoading {
                    ProgressView()
                        .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, theme.spacing.inset.spacious)
                } else {
                    configuration.content
                }
            }
            .animation(theme.motion.standard, value: configuration.isLoading)
        }
        .padding(theme.spacing.inset.regular)
        .background(theme.colors.surface.primary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

// MARK: - Dot-Syntax

public extension TabGroupStyle where Self == MinimalTabGroupStyle {
    static var minimal: MinimalTabGroupStyle { .init() }
}

public extension TabGroupStyle where Self == SegmentedTabGroupStyle {
    static var segmented: SegmentedTabGroupStyle { .init() }
}
