import CoreGraphics
import Foundation
import SwiftUI

/// Procedurally generated washi-style grain, tiled across paper surfaces.
///
/// The tile holds only an alpha channel of fine speckles and occasional fibre flecks. It is
/// drawn as a template image, so the same tile reads as dark ink flecks on light paper and
/// as pale fibres on dark paper.
public enum PaperGrain {
    /// A deterministic tile, identical on every launch and device.
    public static let tile: Image = makeTile(pixelSize: 256, scale: 2, seed: 0x5EED_5EED)

    private static func makeTile(pixelSize: Int, scale: CGFloat, seed: UInt64) -> Image {
        var generator = SplitMix64(seed: seed)
        let pixelCount = pixelSize * pixelSize
        var pixels = [UInt8](repeating: 0, count: pixelCount * 4)

        for index in 0..<pixelCount {
            let noise = generator.nextUnit()
            // Cubing keeps most of the sheet clean and leaves sparse, soft speckles.
            var alpha = noise * noise * noise * 150
            // Rare, stronger flecks read as fibres pressed into the pulp.
            if generator.nextUnit() > 0.988 {
                alpha += 110
            }
            pixels[index * 4 + 3] = UInt8(clamping: Int(alpha))
        }

        guard let provider = CGDataProvider(data: Data(pixels) as CFData),
              let image = CGImage(
                width: pixelSize,
                height: pixelSize,
                bitsPerComponent: 8,
                bitsPerPixel: 32,
                bytesPerRow: pixelSize * 4,
                space: CGColorSpaceCreateDeviceRGB(),
                bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
                provider: provider,
                decode: nil,
                shouldInterpolate: false,
                intent: .defaultIntent
              ) else {
            return Image(systemName: "square")
        }
        return Image(decorative: image, scale: scale)
            .renderingMode(.template)
            .interpolation(.none)
    }

    /// A small deterministic generator, so the grain never depends on the system RNG.
    private struct SplitMix64 {
        private var state: UInt64

        init(seed: UInt64) {
            state = seed
        }

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var z = state
            z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
            z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
            return z ^ (z >> 31)
        }

        mutating func nextUnit() -> Double {
            Double(next() >> 11) / Double(1 << 53)
        }
    }
}

/// Tiles the paper grain over whatever sits beneath it, tinted with the text colour.
public struct PaperGrainOverlay: View {
    @Environment(\.theme) private var theme
    private let strength: Double

    public init(strength: Double) {
        self.strength = strength
    }

    public var body: some View {
        PaperGrain.tile
            .resizable(resizingMode: .tile)
            .foregroundStyle(theme.colors.text.primary)
            .opacity(strength)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}

/// A full-bleed canvas: the theme's canvas colour, a faint light falloff, and the theme's
/// surface texture. Themes with no texture get the plain canvas with the falloff.
public struct PaperBackground: View {
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    public init() {}

    public var body: some View {
        ZStack {
            theme.colors.background.canvas

            LinearGradient(
                colors: [
                    Color.white.opacity(colorScheme == .dark ? 0.035 : 0.22),
                    .clear,
                    Color.black.opacity(colorScheme == .dark ? 0.18 : 0.04)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .surfaceTexture(theme.colors.texture.surface, cornerRadius: 0)
        .ignoresSafeArea()
    }
}

public extension View {
    /// Puts the theme's textured canvas behind the view in place of a flat colour.
    func paperBackground() -> some View {
        background { PaperBackground() }
    }
}
