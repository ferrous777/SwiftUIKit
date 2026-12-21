import CoreGraphics
import Foundation
import ImageIO
import SwiftUI
import Testing
import UniformTypeIdentifiers
@testable import SwiftUIKit

/// One of every component, laid out on the theme's canvas.
@MainActor
private struct Gallery: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.stack.regular) {
            DSLabel.headline("Headline")
            DSLabel.title("Title")
            DSLabel.body("Body text")
            DSLabel.caption("Caption")

            HStack {
                DSButton("Primary") {}
                DSButton("Secondary", kind: .secondary) {}
            }
            HStack {
                DSButton("Accent", kind: .accent, size: .small) {}
                DSButton("Delete", kind: .destructive, size: .small) {}
                DSButton("Outlined", kind: .outlined, size: .small) {}
                DSButton("Text", kind: .text, size: .small) {}
            }
            HStack {
                Button("Native primary") {}.buttonStyle(.primary)
                Button("Ghost") {}.buttonStyle(.ghost)
                DSButton.icon("plus", label: "Add", kind: .secondary) {}
            }
            HStack {
                ToggleButton("On", systemImage: "checkmark", isOn: .constant(true))
                ToggleButton("Off", systemImage: "xmark", isOn: .constant(false))
            }
            HStack {
                Icon.success()
                Icon.error()
                Icon.warning()
                Icon.info()
                Icon("star.fill", semantic: .primary)
            }

            Card {
                DSLabel.body("Elevated card")
            }
            Card(header: { DSLabel.title("Header") }, content: { DSLabel.body("Paper card") }, footer: { DSLabel.caption("Footer") })
                .cardStyle(.paper)
            Text("Minimal card").textStyle().frame(maxWidth: .infinity, alignment: .leading)
                .paperCard(density: .compact, showsShadow: false)

            ProgressDisplay(current: 3, total: 10, label: "Progress")
            ProgressIndicator(progress: 0.6).progressIndicatorStyle(.ring)

            Banner(isVisible: .constant(true), icon: { Icon.info() }, message: { Text("Banner message") })
            SpeechBubble(sender: .incoming, text: "Incoming bubble")
            SpeechBubble(sender: .outgoing, text: "Outgoing bubble")
            Filter(selection: .constant(["a"]), options: [.init(id: "a", title: "One"), .init(id: "b", title: "Two")])
        }
        .padding(theme.spacing.inset.spacious)
        .frame(width: 390, alignment: .leading)
        .background(theme.colors.background.canvas)
    }
}

/// Renders the gallery in every theme, in light and dark mode, and compares each image with
/// the stored reference.
///
/// References live in `__Snapshots__/<platform><major version>/`, because text rendering
/// shifts between OS releases. Where no reference exists for the running OS, the test writes
/// one and passes, so a new OS needs one recording run before these tests check anything.
@MainActor
struct SnapshotTests {
    @Test(arguments: allThemes.map(\.name), [ColorScheme.light, .dark])
    func galleryMatchesItsReference(themeName: String, scheme: ColorScheme) throws {
        let image = try render(themeName: themeName, scheme: scheme)
        #expect(image.width == 780)
        #expect(image.height > 800)

        let name = "gallery-\(themeName)-\(scheme == .dark ? "dark" : "light")"
        let url = Self.snapshotDirectory.appendingPathComponent("\(name).png")

        guard let reference = Self.loadPNG(url) else {
            try Self.writePNG(image, to: url)
            return
        }
        let difference = try #require(Self.fractionOfPixelsThatDiffer(image, reference),
                                      "\(name) changed size: delete the reference to record it again")
        #expect(difference < 0.002, "\(name) differs from its reference in \(difference * 100)% of pixels")
    }

    @Test func washiLooksDifferentInDarkMode() throws {
        let light = try render(themeName: "washi", scheme: .light)
        let dark = try render(themeName: "washi", scheme: .dark)
        let difference = try #require(Self.fractionOfPixelsThatDiffer(light, dark))
        #expect(difference > 0.5)
    }

    @Test func themesLookDifferentFromEachOther() throws {
        let standard = try render(themeName: "standard", scheme: .light)
        let washi = try render(themeName: "washi", scheme: .light)
        // Different fonts and radii can change the height, which is a difference in itself.
        if let difference = Self.fractionOfPixelsThatDiffer(standard, washi) {
            #expect(difference > 0.1)
        }
    }

    /// No theme is another one under a new name: every pair of galleries differs visibly.
    @Test func everyThemeLooksDifferentFromEveryOther() throws {
        let images = try allThemes.map { (name: $0.name, image: try render(themeName: $0.name, scheme: .light)) }
        for (index, one) in images.enumerated() {
            for other in images[(index + 1)...] {
                // Different fonts and radii can change the height, which is a difference in itself.
                if let difference = Self.fractionOfPixelsThatDiffer(one.image, other.image) {
                    #expect(difference > 0.1, "\(one.name) and \(other.name) differ in only \(difference * 100)% of pixels")
                }
            }
        }
    }

    // MARK: - Rendering

    private func render(themeName: String, scheme: ColorScheme) throws -> CGImage {
        let theme = try #require(allThemes.first { $0.name == themeName }).make(BalancedScale())
        let renderer = ImageRenderer(
            content: Gallery()
                .theme(theme)
                .environment(\.colorScheme, scheme)
        )
        renderer.scale = 2
        return try #require(renderer.cgImage)
    }

    // MARK: - Reference images

    private static var snapshotDirectory: URL {
        let version = ProcessInfo.processInfo.operatingSystemVersion.majorVersion
        #if os(macOS)
        let platform = "macOS"
        #else
        let platform = "iOS"
        #endif
        return URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .appendingPathComponent("__Snapshots__/\(platform)\(version)")
    }

    private static func loadPNG(_ url: URL) -> CGImage? {
        guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
        return CGImageSourceCreateImageAtIndex(source, 0, nil)
    }

    private static func writePNG(_ image: CGImage, to url: URL) throws {
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        let destination = try #require(
            CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil))
        CGImageDestinationAddImage(destination, image, nil)
        #expect(CGImageDestinationFinalize(destination))
    }

    private static func pixels(_ image: CGImage) -> [UInt8]? {
        var data = [UInt8](repeating: 0, count: image.width * image.height * 4)
        let drawn = data.withUnsafeMutableBytes { buffer -> Bool in
            guard let context = CGContext(
                data: buffer.baseAddress, width: image.width, height: image.height,
                bitsPerComponent: 8, bytesPerRow: image.width * 4,
                space: CGColorSpace(name: CGColorSpace.sRGB)!,
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
            ) else { return false }
            context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
            return true
        }
        return drawn ? data : nil
    }

    /// The share of pixels where any channel differs by more than a small tolerance.
    /// `nil` when the images are different sizes.
    private static func fractionOfPixelsThatDiffer(_ a: CGImage, _ b: CGImage) -> Double? {
        guard a.width == b.width, a.height == b.height, let left = pixels(a), let right = pixels(b) else {
            return nil
        }
        var differing = 0
        for pixel in stride(from: 0, to: left.count, by: 4) {
            for channel in 0..<4 where abs(Int(left[pixel + channel]) - Int(right[pixel + channel])) > 6 {
                differing += 1
                break
            }
        }
        return Double(differing) / Double(left.count / 4)
    }
}
