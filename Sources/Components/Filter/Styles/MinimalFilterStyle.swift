import SwiftUI

// MARK: - MinimalFilterStyle

public struct MinimalFilterStyle: FilterStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            if configuration.isLoading {
                ProgressView()
                    .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, theme.spacing.inset.spacious)
            } else {
                optionsGrid(configuration: configuration, spacing: theme.spacing.stack.tight)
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

    @MainActor
    private func optionsGrid(configuration: Configuration, spacing: CGFloat) -> some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: theme.sizing.app.controlMinWidth), spacing: spacing)], spacing: spacing) {
            ForEach(configuration.options) { option in
                let isSelected = configuration.selection.contains(option.id)
                let states = theme.colors.interactive.secondaryButton
                let palette = isSelected ? states.selected : states.rest

                Button {
                    configuration.onToggle(option.id)
                } label: {
                    Text(option.title)
                        .font(theme.typography.app.action.font)
                        .foregroundStyle(palette.foreground)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: theme.sizing.app.controlHeight)
                        .padding(.horizontal, theme.spacing.inset.regular)
                        .background(palette.background)
                        .clipShape(RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: theme.radius.control, style: .continuous)
                                .stroke(palette.border, lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
                .animation(theme.motion.subtle, value: configuration.selection)
            }
        }
    }
}

public struct PillFilterStyle: FilterStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            if configuration.isLoading {
                ProgressView()
                    .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, theme.spacing.inset.spacious)
            } else {
                optionsGrid(configuration: configuration, spacing: theme.spacing.stack.tight)
            }
        }
        .padding(theme.spacing.inset.regular)
        .background(theme.colors.surface.secondary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }

    @MainActor
    private func optionsGrid(configuration: Configuration, spacing: CGFloat) -> some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: theme.sizing.app.controlMinWidth), spacing: spacing)], spacing: spacing) {
            ForEach(configuration.options) { option in
                let isSelected = configuration.selection.contains(option.id)
                let states = theme.colors.interactive.ghostButton
                let palette = isSelected ? states.selected : states.rest

                Button {
                    configuration.onToggle(option.id)
                } label: {
                    Text(option.title)
                        .font(theme.typography.app.action.font)
                        .foregroundStyle(palette.foreground)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: theme.sizing.app.controlHeight)
                        .padding(.horizontal, theme.spacing.inset.regular)
                        .background(palette.background)
                        .clipShape(Capsule())
                        .overlay(
                            Capsule()
                                .stroke(palette.border, lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
                .animation(theme.motion.standard, value: configuration.selection)
            }
        }
    }
}

// MARK: - Dot-Syntax

public extension FilterStyle where Self == MinimalFilterStyle {
    static var minimal: MinimalFilterStyle { .init() }
}

public extension FilterStyle where Self == PillFilterStyle {
    static var pill: PillFilterStyle { .init() }
}