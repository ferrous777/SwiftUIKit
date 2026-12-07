import SwiftUI

private struct SurfaceTextureModifier: ViewModifier {
    let style: SemanticTextureStyle
    let cornerRadius: CGFloat

    @ViewBuilder
    private var paperTextureOverlay: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 0.93, green: 0.90, blue: 0.84).opacity(0.08),
                        Color(red: 0.99, green: 0.98, blue: 0.94).opacity(0.04),
                        Color(red: 0.90, green: 0.86, blue: 0.78).opacity(0.07)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .blendMode(.multiply)
            .allowsHitTesting(false)
    }

    @ViewBuilder
    private var paperGrainOverlay: some View {
        Canvas { context, size in
            let spacing: CGFloat = 11
            let dotSize: CGFloat = 1
            for x in stride(from: CGFloat(0), through: size.width, by: spacing) {
                for y in stride(from: CGFloat(0), through: size.height, by: spacing) {
                    let alpha = ((Int(x + y) / Int(spacing)) % 3 == 0) ? 0.018 : 0.009
                    let rect = CGRect(x: x, y: y, width: dotSize, height: dotSize)
                    context.fill(Path(ellipseIn: rect), with: .color(.black.opacity(alpha)))
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        .allowsHitTesting(false)
    }

    func body(content: Content) -> some View {
        switch style {
        case .none:
            content
        case .paper:
            content
                .overlay { paperTextureOverlay }
                .overlay { paperGrainOverlay }
        case .washi:
            content
                .overlay {
                    PaperGrainOverlay(strength: 0.07)
                        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                }
        }
    }
}

extension View {
    public nonisolated func surfaceTexture(_ style: SemanticTextureStyle, cornerRadius: CGFloat) -> some View {
        modifier(SurfaceTextureModifier(style: style, cornerRadius: cornerRadius))
    }
}
