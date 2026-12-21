# SwiftUIKit

A SwiftUI design system: tokens, swappable themes, components and styles for the built-in controls. It runs on iOS 18 and macOS 15 or later and has no dependencies.

Theme and style are separate. A theme is a set of semantic tokens (colours, spacing, type, radius, motion) read from the environment. A style is one component's visual recipe. Any component works in any theme.

## Install

```swift
dependencies: [
    .package(url: "https://github.com/ferrous777/SwiftUIKit.git", from: "1.0.0")
]
```

| Product | Use it for |
| --- | --- |
| `SwiftUIKit` | Components and styled native controls. Includes the tokens. |
| `SwiftUIKitTokens` | Tokens and themes only, when the app draws its own components. |

## Use

```swift
import SwiftUIKit

struct ContentView: View {
    @State private var name = ""

    var body: some View {
        VStack {
            DSLabel.headline("Welcome")
            InputField("Name", text: $name)
            DSButton("Continue") { }
            Card {
                ProgressDisplay(current: 3, total: 10, label: "Chapter progress")
            }
            .cardStyle(.paper)
        }
        .paperBackground()
        .theme(.washi)
    }
}
```

Read tokens anywhere with `@Environment(\.theme)`:

```swift
@Environment(\.theme) private var theme
// theme.colors.text.primary, theme.spacing.inset.regular, theme.typography.app.title.font
```

## Themes

| Theme | Look |
| --- | --- |
| `.standard` | Neutral default |
| `.paper` | Warm neutrals with a paper texture |
| `.colorful` | Saturated accents |
| `.washi` | DailyGrind's look: cream paper, sage ink, terracotta, serif headings, light and dark |
| `.sumi` | Ink on night, for long reading and Japanese text: cool rice paper and indigo by day, deep indigo night after dark, serif reading text, square-cut corners |
| `.sepia` | An old book: tan pages, walnut leather and book-cloth blue, lamplit coffee brown in dark mode, serif throughout, paper texture |
| `.felt` | A card table: felt green, cream cards and brass, rounded type, card corners |
| `.market` | A bright kitchen or market stall: white with basil, tomato, aubergine and saffron, rounded headings, heavy actions, generous corners |

Each theme takes a scale (`.compact`, `.balanced`, `.mega`) that resizes spacing, controls, type and radius together: `.theme(WashiTheme(scale: .compact))`. `WashiPalette` exposes the Washi pigments that have no semantic role, such as `accentOlive`.

## Components

- **Custom components:** `Card`, `Banner`, `Nudge`, `TabGroup`, `Filter`, `ProgressIndicator`, `ProgressDisplay`, `ToolTip`, `SpeechBubble`. Each has a style protocol, so you can write your own style and set it with a modifier such as `.cardStyle(_:)`.
- **Wrappers:** `DSButton`, `ToggleButton`, `DSLabel`, `Icon`, `InputField`, `DSSlider`, `DSStepper`, `DSNavigationLink`.
- **Styles for built-in controls:** buttons (`.primary`, `.secondary`, `.danger`, `.ghost`, `.kind(_:size:)`), labels, text fields, toggles, progress views and pickers.
- **Surfaces:** `.paperBackground()`, `.paperCard()`, `.surfaceTexture(_:cornerRadius:)`, `.textStyle(_:color:)`.

## Demo

Open `SwiftUIDemo/SwiftUIDemo.xcodeproj` and run the `SwiftUIDemo` scheme. It shows every component and lets you switch theme and scale.

## Tests

```sh
swift test                                   # macOS
xcodebuild -scheme SwiftUIKit-Package \
  -destination 'platform=iOS Simulator,name=iPhone 17' test
```

The suites cover the tokens of every theme and scale, WCAG AA contrast for the colour pairs the components draw (the four themes that predate the check are exempt until issue #6), each component's state and colour logic, and a snapshot of a component gallery in every theme, in light and dark mode.

Snapshot references are stored per platform and OS major version under `Tests/SwiftUIKitTests/__Snapshots__/`, because text rendering shifts between OS releases. On an OS with no references, the snapshot tests record new ones and pass; commit them to start checking on that OS. To accept an intended visual change, delete the affected references and run the tests again.

## Contributing

`AGENTS.md` holds the design rules: the six-step component pattern, token-only styling, and naming.
