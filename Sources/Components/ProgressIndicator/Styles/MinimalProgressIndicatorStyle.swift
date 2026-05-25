import SwiftUI

// MARK: - MinimalProgressIndicatorStyle

public struct MinimalProgressIndicatorStyle: ProgressIndicatorStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.tight) {
            if let label = configuration.label {
                label
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.secondary)
            }

            if configuration.isIndeterminate {
                ProgressView()
                    .progressViewStyle(.linear)
                    .tint(theme.colors.fill.primary)
                    .frame(minHeight: theme.sizing.app.controlHeight)
            } else {
                GeometryReader { proxy in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                            .fill(theme.colors.fill.tertiary)
                            .frame(height: 10)

                        RoundedRectangle(cornerRadius: theme.radius.pill, style: .continuous)
                            .fill(theme.colors.fill.primary)
                            .frame(width: proxy.size.width * configuration.progress, height: 10)
                    }
                }
                .frame(height: 10)
                .animation(theme.motion.standard, value: configuration.progress)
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

public struct RingProgressIndicatorStyle: ProgressIndicatorStyle {
    @Environment(\.theme) private var theme

    public init() {}

    @MainActor
    public func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: theme.spacing.stack.tight) {
            ZStack {
                Circle()
                    .stroke(theme.colors.fill.tertiary, lineWidth: 8)

                if configuration.isIndeterminate {
                    ProgressView()
                        .progressViewStyle(SwiftUI.CircularProgressViewStyle())
                        .tint(theme.colors.fill.primary)
                } else {
                    Circle()
                        .trim(from: 0, to: configuration.progress)
                        .stroke(
                            theme.colors.fill.primary,
                            style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .animation(theme.motion.standard, value: configuration.progress)

                    Text("\(Int(configuration.progress * 100))%")
                        .font(theme.typography.app.label.font)
                        .foregroundStyle(theme.colors.text.primary)
                }
            }
            .frame(width: 64, height: 64)

            if let label = configuration.label {
                label
                    .font(theme.typography.app.label.font)
                    .foregroundStyle(theme.colors.text.secondary)
            }
        }
        .padding(theme.spacing.inset.regular)
        .frame(maxWidth: .infinity)
        .background(theme.colors.surface.secondary)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: theme.radius.surface, style: .continuous)
                .stroke(theme.colors.border.subtle, lineWidth: 1)
        )
    }
}

// MARK: - Dot-Syntax

public extension ProgressIndicatorStyle where Self == MinimalProgressIndicatorStyle {
    static var minimal: MinimalProgressIndicatorStyle { .init() }
}

public extension ProgressIndicatorStyle where Self == RingProgressIndicatorStyle {
    static var ring: RingProgressIndicatorStyle { .init() }
}
