# Design System Component Skill

See [AGENTS.md](../../../AGENTS.md) for the repository-level rules.

## Purpose

Use this skill when creating or updating custom components or DS wrapper controls in this repository.

If the real task is standing up the architecture in a fresh repository, use `../design-system-bootstrap/SKILL.md` first and come back here once the repo has the theme/style foundation in place.

## Layout Rules

- Custom components live in `Sources/Components/<Name>/`.
- Native wrappers live in `Sources/Natives/<Native>/`.
- Custom component directories contain the public view, the style protocol file, and a `Styles/` folder.
- Native wrappers without public SwiftUI style protocols mirror the same structure as custom components.

## Code Composition Rules

Every custom component follows this 6-step structure:

1. Configuration
2. Style protocol conforming to `DynamicProperty`
3. Resolved style view that opens the existential style
4. Environment entry on `EnvironmentValues`
5. Public component view
6. Concrete styles plus dot-syntax extensions

### Canonical Component Shape

```swift
// MARK: - Imports
import SwiftUI

// MARK: - Configuration
public struct ExampleConfiguration {
	// Sendable-friendly configuration surface
}

// MARK: - Style Protocol
public protocol ExampleStyle: DynamicProperty {
	associatedtype Body: View
	@MainActor @ViewBuilder func makeBody(configuration: Configuration) -> Body
	typealias Configuration = ExampleConfiguration
}

// MARK: - Resolved Style
private struct ResolvedExampleStyle<S: ExampleStyle>: View {
	let style: S
	let configuration: ExampleConfiguration

	var body: some View {
		style.makeBody(configuration: configuration)
	}
}

public extension ExampleStyle {
	@MainActor
	func resolve(configuration: ExampleConfiguration) -> AnyView {
		AnyView(ResolvedExampleStyle(style: self, configuration: configuration))
	}
}

// MARK: - Environment
public extension EnvironmentValues {
	@Entry var exampleStyle: any ExampleStyle = MinimalExampleStyle()
}

// MARK: - Public View
public struct Example<Content: View>: View {
	@Environment(\.exampleStyle) private var style

	public var body: some View {
		style.resolve(configuration: ExampleConfiguration())
	}
}
```

### Composed Style Pattern

For each custom style protocol, provide a composed style that preserves type information:

```swift
public struct ComposedExampleStyle<Base: ExampleStyle, each Layer: ExampleStyle>: ExampleStyle {
	private var base: Base
	private var layers: (repeat each Layer)

	@MainActor
	public func makeBody(configuration: Configuration) -> some View {
		ZStack {
			ForEach(Array(renderedLayerViews(configuration: configuration).enumerated()), id: \.offset) { entry in
				entry.element
			}
		}
	}
}

public extension ExampleStyle {
	func then<each Other: ExampleStyle>(_ others: repeat each Other) -> some ExampleStyle {
		ComposedExampleStyle(base: self, layers: repeat each others)
	}
}
```

### Multi-Slot Initialization Rule

- Use pack-friendly public initializers at the component boundary when multiple slots are required.
- Keep `Configuration` non-generic by erasing stored slots there only.
- Do not expose `AnyView` in the public call site when the component can accept typed `@ViewBuilder` closures.

## Component Rules

- Components consume semantic tokens only.
- Do not reference primitive token structs in component/style files.
- Do not use `Themed*` naming.

## Section Rules

Component files use this MARK order:

- Imports
- Configuration
- Style Protocol
- Resolved Style
- Environment
- Public View
- Async Hooks
- Previews

Concrete style files use:

- `<Variant><Component>Style`
- Dot-Syntax
- Previews

## Formatting Rules

- Use 4-space indentation.
- Avoid trailing commas unless the surrounding file already uses them.
- Prefer one primary type per file.
- It is acceptable to keep a style and its dot-syntax extension in the same file.
- Mark APIs `public` only when they are intended to be consumed outside the defining file/module surface.

## Naming Rules

- Component styles are named `<Variant><Component>Style`.
- Native styles are named by intent or visual variant.
- Dot-syntax names are lowercased variant names.
- Never introduce `Themed` prefixes in types, files, extensions, or comments.

## Token Rules

- `makeBody(configuration:)` reads semantic tokens only.
- Primitive access is allowed only in theme/token files.
- If a component needs a new visual concept, add semantic token surface area instead of checking theme types.

## Theme Interaction Rules

- Assume semantic tokens are non-optional at usage boundaries.
- Do not implement per-component fallback defaults for theme token identity values.
- Opacity adjustments belong in component usage behavior, not theme mapping definitions.
- Do not branch style/component view code on concrete theme type checks.
- Any visual treatment variant (texture, grain, material effect, etc.) must be read from semantic tokens, with each theme mapping its own value.

## Concurrency Rules

- Config, token, and theme-adjacent value types should be `Sendable` where required.
- Custom style protocol `makeBody(configuration:)` methods are `@MainActor`.
- Async closures are `@Sendable`.
- Do not spawn detached tasks from `makeBody`; use `.task` or other view lifecycle hooks on the rendered body.

## Anti-Patterns

- Do not return `AnyView` from style `makeBody(configuration:)` implementations.
- Do not reference primitive token models from components or native styles.
- Do not use enums to model style variants when dot-syntax types are expected.
- Do not add `Themed` naming to imply themed vs unthemed modes.
- Do not rely on composition order side effects beyond the documented layered render behavior.
