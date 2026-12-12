# Plan: SwiftUI Design System

> **Status, December 2026:** every phase below is done. The package is now SwiftUIKit: this design system merged with DailyGrind's Core (as the Washi theme), psion-core and SwiftUIWithStyles, and split into `SwiftUIKitTokens` and `SwiftUIKit`. Paths below that start with `Tokens/`, `Themes/` or `Theme.swift` live under `Sources/SwiftUIKitTokens/`; `Core/`, `Components/` and `Natives/` live under `Sources/SwiftUIKit/`. `design-system-progress.json` records the evidence for each item. The architecture and rules here still apply to new work.

Build a scalable SwiftUI design system that strictly separates **Theme** (design tokens via `@Environment`) from **Style** (per-component visual presentation via protocol + `Configuration` + resolver pattern). The system covers 8 new custom components, design-system styles for 9 native SwiftUI components, 3 concrete themes, and protocol-based **theme scales**. Every component follows the same 6-step structural rule (Configuration → Style protocol w/ DynamicProperty → Resolved* view → @Entry env value → Component view → concrete styles + dot-syntax). Async hooks are wired into each custom component. **Every component is themed by default — there is no "themed" vs "unthemed" axis, so no type or file name uses the word "Themed".**

## Architecture Summary

**Theme** = a **protocol** exposing **semantic** design-token namespaces. Two strict tiers:

- **Primitive tokens** — raw scale values: percentage-key ramps (`space.key25…space.key200` with `key100` baseline), strongly typed color ramps (`palette.blue.tone50...tone900`), and split typography primitives (`type.size.*`, `type.weight.*`, `type.design.*`), plus radius/elevation/duration scales. **No UI meaning.** Never imported by components. Live in `Tokens/Primitive/` and are hydrated from bundle resources (asset catalogs + token config files), not hardcoded literals.
- **Semantic tokens** — purpose-named values that *reference* primitives: `colors.surface.primary`, `colors.text.onDanger`, `spacing.inset.compact`, `typography.title.medium`, `radius.control`, `elevation.overlay`, `motion.emphasized`. **Self-documenting by use case.** Components consume *only* these. Live in `Tokens/Semantic/`.

`Theme` protocol surface is **semantic-only**: `var colors: any SemanticColors`, `var spacing: any SemanticSpacing`, `var typography: any SemanticTypography`, `var radius: any SemanticRadius`, `var elevation: any SemanticElevation`, `var motion: any SemanticMotion`. Concrete themes (`StandardTheme`, `PaperTheme`, …) wire their semantic tokens to primitives — that mapping is the theme's identity. Primitives are *not* exposed on `Theme` (a theme may also expose `var primitives: Primitives` for power-user escape-hatch reads, but components must not use it — enforced by lint convention + doc).

**Bundle-sourcing rule (strict):** colors and reusable token values should come from bundle-backed token sources, with explicit exceptions for platform semantic system colors used by `StandardTheme` and centralized visual-effect helpers (for example paper texture treatment in core modifiers).
**No fallback rule (strict):** theme mappings must not use fallback operators (`??`) or ad-hoc defaults for token identity values. Missing bundle token values are treated as configuration errors and must fail fast.
**Opacity rule (strict):** theme authors must not apply `.opacity(...)` while defining semantic token mappings. Opacity belongs in primitive token definitions or at component usage sites only.

Propagated via `@Environment(\.theme) var theme: any Theme` using `@Entry`. Dot-syntax (`.paper`, `.standard`, …) via constrained static extensions. No enums.

**Style** = per-component visual recipe. A `[Component]Style` protocol inherits `DynamicProperty`, exposes `makeBody(configuration:)`. Concrete styles read `@Environment(\.theme)` to consume tokens, so swapping the theme cascades into every style without changing style code. Resolved via `Resolved[Component]Style` to open the existential and keep environment updates flowing.

**Native components** (Button, Toggle, etc.) get concrete style types conforming to SwiftUI's existing style protocols (`ButtonStyle`, `ToggleStyle`, etc.) that read the theme. `NavigationLink` and any native without a public style protocol are wrapped as DS views following the full 6-step pattern. **Naming rule**: native styles are named by *intent or variant* (e.g. `PrimaryButtonStyle`, `OutlinedTextFieldStyle`, `BarProgressViewStyle`), never by "themed-ness". Components/files never carry a `Themed` prefix — theming is implicit and universal.

## Phases

### Phase 1 — Theme foundation *(blocks everything)*
1. **Primitive layer** (`Tokens/Primitive/`) — define plain `Sendable` structs (no protocols needed; primitives are *fixed* scales, not pluggable per theme):
	 - Source of truth is bundle resources. Add a lightweight token loader (`TokenBundleLoader`) that reads from `Bundle.module`.
	 - Colors come from named color assets (or a palette JSON loaded from bundle and converted once).
	 - Other useful values (spacing, radius, typography sizes, elevation, durations, easing) come from bundle token config (JSON/plist).
	 - Themes/components consume in-memory primitive structs, but those structs are initialized from bundle resources.
	 - `Palette` — typed color families (`blue`, `red`, `green`, `yellow`, `neutral`) where each family is a `ColorRamp` struct with required non-optional properties (`tone50`, `tone100`, `tone300`, `tone500`, `tone700`, `tone900`).
	 - `PaletteTone` enum + `switch`-based accessor (`ColorRamp.color(for:)`) for tone addressing.
	 - No dictionary-based color ramps (`[Int: Color]`) in primitive model types.
	 - `SpaceScale` — percentage-key values (`key25`, `key50`, `key75`, `key100`, `key125`, `key150`, `key200`) with `key100` baseline.
	 - `RadiusScale` — `none, xs, sm, md, lg, xl, pill`.
	 - `TypeScale` — separated typography primitives: `TypeSizeScale` (`xs…xxl`), `TypeWeightScale` (`regular/semibold/bold/heavy`), and `TypeDesignScale` (`standard/accent/expressive`).
	 - `ElevationScale` — `e0…e5` (shadow specs).
	 - `DurationScale` — `instant, fast, standard, slow, deliberate`.
	 - `EasingScale` — `standard, emphasized, decelerated, accelerated`.
	 - Bundled into one `Primitives` aggregate struct.
2. **Semantic layer** (`Tokens/Semantic/`) — define one **protocol per concern**, each requiring purpose-named accessors. Components depend only on these:
	 - `SemanticColors`: global color groups for `background` (`canvas`, `raised`, `overlay`), `surface` (`primary`, `secondary`, `inverse`), `overlay` (`primary`, `secondary`) for full-app overlay layers, `fill` (`primary`, `secondary`, `tertiary`), `text` (`primary`, `secondary`, `disabled`, `onPrimary`), `icon` (`primary`, `secondary`, `disabled`, `onPrimary`), `border` (`subtle`, `strong`, `focus`), and `feedback` (`danger`, `success`, `warning`, `info`, each with `surface` + `on` pairs).
	 - `SemanticSpacing`: `inset.compact/regular/spacious`, `stack.tight/regular/loose`, `inline.tight/regular/loose`, `gutter`.
	 - `SemanticTypography`: semantic font tokens with explicit `size`, `weight`, and `design` plus derived `font`; includes `display`, `title`, `body`, `label`, and `buttonLabel`.
	 - `SemanticSizing`: control heights, minimum widths, icon sizes.
	 - `SemanticRadius`: `control`, `surface`, `pill`, `none`.
	 - `SemanticElevation`: `flat`, `raised`, `overlay`, `modal`.
	 - `SemanticMotion`: `subtle`, `standard`, `emphasized`, `tooltipDelay`, `bannerAutoDismiss`.
	 - **Interactive state completeness rule**: when a view is interactive, semantic tokens must provide explicit values for every supported interactive state used by that view (for example `rest`, `pressed`, `hovered`, `focused`, `disabled`, `selected`) for all visual channels it controls (foreground, background, border, and any state-specific overlay where applicable).
3. **`Theme` protocol** exposes only the semantic namespaces (see Architecture). All requirements `Sendable`.
4. **Concrete themes** (`Themes/`) — each is a struct that:
	 - Holds (or references the shared) `Primitives`.
	 - Provides one nested struct per semantic protocol, mapping semantic slots → primitive values. The mapping *is* the theme's personality (e.g. `PaperTheme.colors.surface.primary = primitives.palette.neutral[50]`; `ColorfulTheme.colors.surface.primary = primitives.palette.blue[100]`).
	 - Does **not** declare ad-hoc raw literal token values inline. Theme files map semantic slots to bundle-loaded primitives or approved platform semantic colors.
	 - `StandardTheme` uses Apple semantic system colors for core surfaces/text/feedback (for example system background/label/separator families).
	 - `PaperTheme` uses warm paper-like semantic mappings and paper texture treatment on paper surfaces in component styles.
	 - Typography identity is also theme-mapped: `StandardTheme` uses standard design + bold button labels, `PaperTheme` uses accent design + semibold button labels, and `ColorfulTheme` uses expressive design + heavy button labels.
	- Ships `StandardTheme`, `PaperTheme`, `ColorfulTheme`.
5. **Theme scale protocol** — define `Scale` with scaling properties for **spacing, sizing, typography size, typography weight offset, and radius**, and provide protocol-conforming scales: `CompactScale`, `BalancedScale`, and `MegaScale`. Scales are orthogonal to theme identity and are injected separately (`@Entry var appScale`).
6. `@Entry var theme: any Theme = StandardTheme()` and `@Entry var appScale: any Scale = BalancedScale()` on `EnvironmentValues`.
7. Dot-syntax via constrained static extensions: `extension Theme where Self == PaperTheme { static var paper: PaperTheme { .init() } }`, one per concrete type.
8. `View.theme(_ theme: any Theme)`, `View.theme(_ theme: any Theme, scale: any Scale)`, and `View.scale(_ scale: any Scale)` modifiers.
9. **Platform bridge separation rule** — platform sync logic (for example mapping scale into native control sizing / dynamic type policies) must stay outside concrete theme and scale implementations. Current implementation keeps that mapping in `Theme.swift` helper functions invoked by `theme(..., scale:)` and `.scale(...)`; a dedicated `Sources/Theme/Platform/` helper remains the target shape as this area stabilizes.
10. **Enforcement**: a single `// MARK: — Components MUST read only from semantic accessors` doc-comment in `StylePattern.swift` plus a one-line note at the top of each component style file. No primitives import in any `Components/**` or `Natives/**` file (verified by a grep step in Phase 5). Theme files must not contain inline literal color/value definitions for tokens, must not use `??` fallbacks, and must not apply `.opacity(...)` in token mappings. Interactive components must read their state visuals from semantic interactive-state tokens rather than ad-hoc literals. App-level chrome (screens, list/scroll backgrounds, fills, icon tint, text/border colors) must consume these semantic global color groups so theme switches propagate consistently.

### Phase 2 — Shared style infrastructure *(blocks Phases 3 & 4)*
1. Document the canonical pattern in a single `StylePattern.swift` placeholder (comment-only reference) describing the 6-step contract.
2. No shared base protocol — each component keeps its own `[Component]Style` for clarity, but all follow identical shape. (Considered a generic `ComponentStyle` parent; rejected because `Configuration` typealias would conflict and Swift's associatedtype variance makes it noisier than it's worth.)
3. **Parameter-pack style composition** — for *each* component's style protocol, add a generic `Composed[Component]Style<each S: [Component]Style>` that stores `(repeat each S)` and folds `makeBody` by applying each style's `makeBody` to the configuration in declaration order (later styles wrap earlier ones via a small reduce-over-views helper). Add a protocol extension `func then<each Other: [Component]Style>(_ others: repeat each Other) -> some [Component]Style` so users write `.cardStyle(.elevated.then(.bordered, .compact))` with **zero `AnyView` erasure** and full type preservation. Generated once per component (8 custom + DS-wrapped natives) via copy-paste — no macro needed for v1.
	 - Implementation note: the fold helper takes the configuration and returns a `some View` built by walking the pack with `for-in repeat`. Each style's output becomes the next style's "base" via an `EnvironmentValues`-injected `\.composedBase` passthrough, OR more simply: render all in a `ZStack`/`Group` with a documented "last wins for layout, all run for side effects" rule. **Recommended: last-wins layered render** — keeps semantics obvious; users compose by intent, not order-sensitivity.

### Phase 3 — Custom components *(8 in parallel after Phase 2)*
For each, build: `Configuration` struct, `Style` protocol (`: DynamicProperty`), `Resolved[Component]Style`, `resolve(configuration:)` extension, `@Entry` env value, component view, and 2 concrete styles per component (one minimal/default, one richer variant) plus dot-syntax extensions.

**Multi-slot components use parameter packs at the component-init layer**, lowering to `AnyView` only at the `Configuration` boundary. This preserves view identity / diffing / animations through `@ViewBuilder` slot closures while keeping `Configuration` non-generic so style protocols stay clean. Pattern:

```
public init<each S: View>(@ViewBuilder slots: () -> (repeat each S)) { … }
// internally tuples are erased to AnyView when stored on Configuration
```

Applied to: **Card** (header / body / footer), **Banner** (icon / message / action), **SpeechBubble** (avatar / bubble / timestamp). Single-slot components (Nudge, ToolTip, ProgressIndicator) take a normal `Label: View` generic. Collection-style components (TabGroup, Filter) keep `[Item]` with content builder per item — packs rejected here because runtime selection-by-id can't subscript a pack.

1. **Card** — content slot + optional header/footer slots; async hook: `loader: (@Sendable () async -> Void)?` triggered in `.task` for content hydration; configuration exposes `isLoading`.
2. **Banner** — leading icon, message, action slot, dismissible; async auto-dismiss via `Task.sleep` honoring `theme.animation`; configuration exposes `severity: Severity` (maps to semantic tokens).
3. **Nudge** — small floating hint anchored to a target; async impression-tracking hook `onImpression: (@Sendable () async -> Void)?`; configuration exposes `isPresented` binding state and `placement`.
4. **TabGroup** — tab strip + content area; async per-tab `contentLoader` keyed by tab id; configuration exposes `selection`, `tabs: [TabItem]`, `isLoading`.
5. **Filter** — chip/list of selectable options; async option source via `AsyncSequence` or `(@Sendable () async -> [Option])`; configuration exposes `selection: Set<ID>`, `options`, `isLoading`.
6. **ProgressIndicator** — determinate/indeterminate; async progress source `AsyncStream<Double>`; configuration exposes `progress`, `isIndeterminate`, `label`.
7. **ToolTip** — overlay anchored to a host view; async show/hide delays from `theme.animation.tooltipDelay`; configuration exposes `isVisible`, `placement`, `label`.
8. **SpeechBubble** — chat bubble with tail; async typewriter reveal `typewriter: Bool` driving a `Task` that paces character reveal; configuration exposes `sender: Sender`, `text`, `isTyping`.

### Phase 4 — Native component design-system styles *(parallel with Phase 3)*
For each native, produce concrete style types conforming to the native's SwiftUI style protocol, reading `@Environment(\.theme)`. Names describe **intent or visual variant** — never "themed". Each style gets a dot-syntax extension keyed to its variant.

1. **Button** → `PrimaryButtonStyle`, `SecondaryButtonStyle`, `DangerButtonStyle`, `GhostButtonStyle` (all `: ButtonStyle`). Dot-syntax: `.buttonStyle(.primary)`, `.secondary`, `.danger`, `.ghost`.
2. **Toggle** → `SwitchToggleStyle`, `CheckboxToggleStyle` (both `: ToggleStyle`). Dot-syntax: `.toggleStyle(.switch)`, `.checkbox`.
3. **TextField** → `OutlinedTextFieldStyle`, `UnderlinedTextFieldStyle`, `FilledTextFieldStyle` (`: TextFieldStyle`, uses `_body(configuration:)`). Dot-syntax: `.textFieldStyle(.outlined)`, etc.
4. **ProgressView** → `BarProgressViewStyle`, `CircularProgressViewStyle` (`: ProgressViewStyle`). Dot-syntax: `.progressViewStyle(.bar)`, `.circular`.
5. **Picker** → `MenuPickerStyle`-backed wrapper exposed as `DropdownPickerStyle` *(note: `PickerStyle` is effectively closed — we apply `.pickerStyle(.menu)` under the hood plus theme tint; document the limitation).* Dot-syntax: `.pickerStyle(.dropdown)`.
6. **Slider** — no public style protocol → build DS `DSSlider` + `DSSliderStyle` (6-step pattern). Concrete styles: `TrackSliderStyle`, `SegmentedSliderStyle`. Dot-syntax: `.dsSliderStyle(.track)`, `.segmented`.
7. **Stepper** — no public style protocol → `DSStepper` + `DSStepperStyle`. Concrete styles: `InlineStepperStyle`, `SegmentedStepperStyle`. Dot-syntax: `.dsStepperStyle(.inline)`, `.segmented`.
8. **Label** → `IconLeadingLabelStyle`, `IconTrailingLabelStyle`, `StackedLabelStyle` (`: LabelStyle`). Dot-syntax: `.labelStyle(.iconLeading)`, etc.
9. **NavigationLink** — no style protocol → `DSNavigationLink` + `DSNavigationLinkStyle`. Concrete styles: `RowNavigationLinkStyle`, `CardNavigationLinkStyle`. Dot-syntax: `.dsNavigationLinkStyle(.row)`, `.card`.

Every concrete style above reads `@Environment(\.theme)` and consumes **only semantic tokens** per the Phase 1 enforcement rule.

Custom style protocol requirements (`CardStyle`, `BannerStyle`, and future DS style protocols) should annotate `makeBody(configuration:)` with `@MainActor` for explicit actor isolation consistency with SwiftUI style rendering.

### Phase 5 — Demo & verification *(after 3 & 4)*
1. Update `Demo/Sources/ContentView.swift` so the main screen is a component catalog list; tapping a component navigates to a dedicated demo page that shows that component's implemented style/intention variants.
2. Add a global top-right appearance **Menu** (paint-palette icon) that switches Theme + Scale from one control and propagates globally through environment values.
3. Move theme/scale state out of `Demo/Sources/ContentView.swift` into an app-level observable object (`AppearanceStore`) instantiated in `Demo/Sources/MyApp.swift`; apply `.theme(appearance.selectedTheme, scale: appearance.selectedScale)` at app root.
4. Localize user-facing strings by moving hardcoded copy into `Demo/Resources/en.lproj/Localizable.strings` and referencing localization keys from `Demo/Sources/ContentView.swift` and appearance option labels.
5. Add a small "concurrency demo" section that wires real async sources (`AsyncStream`, `Task.sleep`) into ProgressIndicator, TabGroup, and SpeechBubble.

### Phase 6 — Skills, agents, and authoring guidelines *(can begin alongside Phase 1)*
Goal: make the design-system rules executable by Copilot for both new-component creation and existing-component edits, so contributions stay consistent without re-reading the whole plan.

Deliverables (all under workspace root for VS Code skill/agent discovery):

1. **`AGENTS.md`** at workspace root — short authoritative project guide. Covers: what the design system is, where things live, the **Themed-prefix prohibition**, the two-tier token rule, the 6-step style pattern, where to put new code, and Swift formatting conventions. Linked from every skill/instruction file.

2. **`.github/copilot-instructions.md`** — terse, always-on instructions for AI agents working in this repo:
	 - Use semantic tokens only (`theme.colors.*`, `theme.spacing.*`, …).
	 - Never write `Themed*` identifiers, types, files, or comments.
	 - Every new component MUST follow the 6-step pattern; styles MUST conform with `: DynamicProperty`.
	 - Concurrency: `Sendable` everywhere; async hooks are `@Sendable () async -> Void` or `AsyncStream`/`AsyncSequence`.
	 - File header format, MARK section ordering, public API rules.

3. **`.github/instructions/design-system.instructions.md`** with `applyTo: "**/Sources/**/*.swift"` — scoped enforcement: the file header template, required MARK sections (see §Code Composition Rules below), and a one-line reminder of the token-tier rule. Loads automatically when editing any DS file.

4. **`.github/prompts/new-component.prompt.md`** — invocable via `/new-component`. Inputs: component name, slot shape (single/multi/collection), async hook shape. Output: scaffolds the 7 files (Component, Configuration, Style protocol, Resolved view, env entry, 2 concrete styles, dot-syntax extensions) into `Sources/Components/<Name>/` following the canonical layout. Body of the prompt references the skill below for the structural rules.

5. **`.github/prompts/update-component.prompt.md`** — invocable via `/update-component`. Inputs: component name, change description. Output: locates the existing files for that component, applies the change while preserving section ordering, never introduces `Themed` prefixes, never references primitives directly from components.

6. **`.github/prompts/add-style.prompt.md`** — invocable via `/add-style`. Inputs: component name, style variant name (intent-based). Output: a new file under `Sources/Components/<Name>/Styles/<Variant><Name>Style.swift` + appends a dot-syntax extension.

7. **`.github/prompts/new-theme.prompt.md`** — invocable via `/new-theme`. Inputs: theme name + identity (which primitives drive its semantic mappings). Output: a new `Themes/<Name>Theme.swift` with full semantic-protocol conformance and dot-syntax extension.

8. **`.github/skills/design-system-component/SKILL.md`** — the canonical, deeply-detailed skill file the prompts above all read. Contains:
	 - **Code Composition Rules** (full templates with placeholders for Configuration, Style protocol, Resolved view, env entry, Component view, concrete style, dot-syntax extension, composed-style with parameter packs, multi-slot pack init).
	 - **Layout Rules** — directory structure for `Components/<Name>/` and `Natives/<Native>/`.
	 - **Section Rules** — required `// MARK: -` order inside each file type (Imports → Configuration → Style Protocol → Resolved View → Environment → Public View → Async Hooks → Previews).
	 - **Formatting Rules** — 4-space indent, trailing commas off, one type per file unless tightly coupled (style + dot-syntax extension permitted in same file), `public` only where the API is intentional.
	 - **Naming Rules** — no `Themed*`; native styles by variant intent; component styles named `<Variant><Component>Style` (e.g. `ElevatedCardStyle`); dot-syntax slug = lowercased variant.
	 - **Token Rules** — semantic-only inside `makeBody`; primitives only inside `Themes/<Name>Theme.swift`.
	 - **Concurrency Rules** — `Sendable` on every config/token/theme; custom style protocol `makeBody(configuration:)` is `@MainActor`; async closures `@Sendable`; never spawn detached tasks from `makeBody` — use `.task` on the body view.
	 - **Anti-patterns** — explicit "DO NOT" list with examples (AnyView in style outputs, primitives in components, enums for variants, `Themed` prefix, side-effect ordering in `Composed*Style`).

9. **`.github/skills/design-system-token/SKILL.md`** — companion skill for editing tokens. Rules: how to add a new semantic slot (1) extend the semantic protocol with a default implementation referencing an existing slot, (2) override per theme as needed; how to add a new primitive (only inside `Tokens/Primitive/`); never reference primitives from a component.

**Code Composition Rules summary (also captured in the skill)**

Every component file must use this MARK order:

```
// MARK: - Imports
// MARK: - Configuration
// MARK: - Style Protocol
// MARK: - Resolved Style
// MARK: - Environment
// MARK: - Public View
// MARK: - Async Hooks       (if any)
// MARK: - Previews          (DEBUG-gated)
```

Concrete style files use:

```
// MARK: - <Variant><Component>Style
// MARK: - Dot-Syntax
// MARK: - Previews
```

Theme files use:

```
// MARK: - <Name>Theme
// MARK: - Semantic Mappings  (one nested struct per semantic protocol)
// MARK: - Dot-Syntax
```

## File Layout

```
SwiftUI Testing.swiftpm/
	Demo/
		Showcase/
			Sources/
				ContentView.swift                (showcase)
				MyApp.swift                      (demo app entry)
			Resources/
				en.lproj/
					Localizable.strings          (localized UI strings)
	AGENTS.md                                  (project guide for AI agents)
	.github/
		copilot-instructions.md                  (always-on rules)
		instructions/
			design-system.instructions.md          (scoped to DesignSystem/**)
		prompts/
			new-component.prompt.md                (/new-component)
			update-component.prompt.md             (/update-component)
			add-style.prompt.md                    (/add-style)
			new-theme.prompt.md                    (/new-theme)
		skills/
			design-system-component/SKILL.md       (composition + layout + section + format rules)
			design-system-token/SKILL.md           (primitive/semantic rules)
	Sources/
		DesignSystem/
		Theme/
			Theme.swift                            (Theme protocol + @Entry + .theme(_:) modifier)
			ThemeScale.swift                       (Scale protocol + Compact/Balanced/Mega)
			Platform/
				ThemePlatformBridge.swift            (optional extracted bridge helper; currently not wired by root modifiers)
			Themes/
				StandardTheme.swift                  (+ .standard dot-syntax extension)
				PaperTheme.swift                     (+ .paper)
				ColorfulTheme.swift                  (+ .colorful)
			Tokens/
				Primitive/
					Primitives.swift                   (palette, space keys, sizing keys, radius, type size/weight/design, elevation, duration, easing)
				Semantic/
					SemanticColors.swift               (protocol)
					SemanticSpacing.swift              (protocol)
					SemanticSizing.swift               (protocol)
					SemanticTypography.swift           (protocol)
					SemanticRadius.swift               (protocol)
					SemanticElevation.swift            (protocol)
					SemanticMotion.swift               (protocol)
		Core/
			StylePattern.swift                     (doc-comment of the 6-step rule)
			PaperTexture.swift                     (paper texture visual treatment helper)
		Components/
			Card/{Card.swift, CardStyle.swift, Styles/MinimalCardStyle.swift, Styles/ElevatedCardStyle.swift}
			Banner/{Banner.swift, BannerStyle.swift, Styles/...}
			Nudge/{...}
			TabGroup/{...}
			Filter/{...}
			ProgressIndicator/{...}
			ToolTip/{...}
			SpeechBubble/{...}
		Natives/
			Button/{ButtonStyles.swift}                         (PrimaryButtonStyle, SecondaryButtonStyle, DangerButtonStyle, GhostButtonStyle + dot-syntax)
			Toggle/{ToggleStyles.swift}                         (SwitchToggleStyle, CheckboxToggleStyle)
			TextField/{TextFieldStyles.swift}                   (OutlinedTextFieldStyle, UnderlinedTextFieldStyle, FilledTextFieldStyle)
			ProgressView/{ProgressViewStyles.swift}             (BarProgressViewStyle, CircularProgressViewStyle)
			Picker/{PickerStyles.swift}                         (DropdownPickerStyle)
			Slider/{DSSlider.swift, DSSliderStyle.swift, Styles/{TrackSliderStyle.swift, SegmentedSliderStyle.swift}}
			Stepper/{DSStepper.swift, DSStepperStyle.swift, Styles/{InlineStepperStyle.swift, SegmentedStepperStyle.swift}}
			Label/{LabelStyles.swift}                           (IconLeadingLabelStyle, IconTrailingLabelStyle, StackedLabelStyle)
			NavigationLink/{DSNavigationLink.swift, DSNavigationLinkStyle.swift, Styles/{RowNavigationLinkStyle.swift, CardNavigationLinkStyle.swift}}
	docs/
		design-system-plan.md                  (this plan)
		design-system-progress.json            (progress tracker)
```

## Relevant files
- `Demo/Sources/ContentView.swift` — component catalog home, per-component demo navigation, localized strings, global appearance menu, and current `AppearanceStore` implementation.
- `Demo/Sources/MyApp.swift` — instantiates `AppearanceStore`, injects `.environmentObject`, and applies global `.theme(..., scale: ...)` at root.
- `Sources/Core/PaperTexture.swift` — reusable paper texture helper used when the active theme is `PaperTheme`.
- `Demo/Resources/en.lproj/Localizable.strings` — localization keys for app/demo UI.
- `Package.swift` — confirm iOS 18 deployment target so `@Entry` macro is available; bump if needed.
- All new files under `Sources/` per layout above.

## Verification
1. **Builds clean** on iOS 18 simulator from the `.swiftpm` package (Swift 6 language mode if enabled — otherwise Swift 5 with strict concurrency warnings).
2. **Theme cascade test**: in the showcase, wrapping a subtree in `.theme(.paper)` visibly changes nested components (Card → Banner → Button) without re-specifying styles.
3. **Style override test**: setting `.environment(\.cardStyle, .elevated)` on a parent flips only Card visuals; Theme remains active.
4. **DynamicProperty test**: a concrete style with `@Environment(\.isEnabled)` re-renders when parent toggles `.disabled(true)`. Confirms the resolver opens the existential correctly.
5. **Async hook test**: ProgressIndicator advances from an `AsyncStream<Double>`; SpeechBubble typewriter reveals over time; Banner auto-dismisses; TabGroup shows loading state on tab switch.
6. **Dot-syntax autocomplete**: `.cardStyle(.` shows `.minimal`, `.elevated`; `.buttonStyle(.` shows `.primary`, `.secondary`, `.danger`, `.ghost`.
7. **Sendable**: `Theme` and all token structs compile under `-strict-concurrency=complete` without warnings.
8. **Parameter-pack composition test**: `.cardStyle(.elevated.then(.bordered, .minimal))` compiles, renders, and the resulting type is `some CardStyle` (not `AnyView`). Confirm via `print(type(of: …))` in a debug helper.
9. **Multi-slot pack test**: `Card { header } body: { … } footer: { … }` accepts heterogeneous view types in each slot without explicit type erasure at the call site.
10. **Token-tier discipline**: `grep -rE "primitives\.|Palette|SpaceScale|RadiusScale|TypeScale|ElevationScale|DurationScale" Sources/Components Sources/Natives` returns **zero matches**. Components and styles may only reference `theme.colors.*`, `theme.spacing.*`, etc. — never primitives.
11. **Bundle-source discipline**: theme/token files contain no inline literal token identity values (`Color(red:`, `UIColor(`, hardcoded hex literals). Verify with grep checks and code review.
12. **No fallback discipline**: theme files contain no `??` operators in semantic token mapping paths; missing values fail fast at primitive lookup boundaries.
13. **No theme opacity discipline**: theme files contain no `.opacity(` calls in semantic mapping code.
14. **Theme identity test**: swapping themes changes the *mapping* — e.g. `StandardTheme.colors.surface.primary` and `PaperTheme.colors.surface.primary` resolve to different bundle-backed primitive entries, verifiable in a unit-style assertion at app startup.
15. **No "Themed" prefix**: `grep -rE "Themed[A-Z]" Sources/` returns **zero matches**. Type names, file names, and identifiers never use the word "Themed" — theming is universal and implicit.
16. **Skills & prompts wired**: `/new-component`, `/update-component`, `/add-style`, `/new-theme` appear in VS Code's slash-command picker; `AGENTS.md` and `.github/instructions/design-system.instructions.md` load automatically when editing files under `Sources/`.
17. **Scaffold round-trip test**: invoking `/new-component` for a throwaway "Pill" component produces a directory with all 7 required files, correct MARK ordering, no `Themed` references, no primitive imports, and the showcase view compiles after the new component is added.

## Decisions
- **No "Themed" prefix anywhere.** Every component is themed by default; naming styles "Themed*" would falsely imply some aren't. Native styles are named by intent or visual variant (`PrimaryButtonStyle`, `OutlinedTextFieldStyle`, `BarProgressViewStyle`). Enforced by a grep check in verification.
- **Two-tier token architecture (primitive ↔ semantic).** Primitives are fixed scales (`palette.blue[500]`, `space.key100`) with no UI meaning and are loaded from bundle resources. Semantic tokens (`colors.surface.primary`, `spacing.inset.regular`) are purpose-named and reference primitives. **Components consume semantic tokens only.** Themes differ by *how they map* semantic → primitive — that mapping is the theme's identity. Matches Material 3 / Spectrum / Primer conventions.
- **Platform bridge is isolated from theme identity.** Native platform synchronization belongs in `Theme/Platform` and is composed at view-modifier boundaries (`theme(..., scale:)`, `.scale(...)`), not in concrete theme/scale types.
- **Bundle-first token sourcing is mandatory.** Colors and other reusable token values (spacing/radius/typography/elevation/motion constants) originate from bundle assets/config, not inline literals in theme files.
- **No fallback semantics in themes.** Theme mappings use required primitive token access (fail fast if missing) instead of per-value fallback defaults.
- **No theme-level opacity transforms.** Opacity is encoded in primitive tokens or applied by component usage, not by semantic mapping authors.
- **Primitives are structs, not protocols.** A scale is fixed; pluggability lives at the semantic layer.
- **Semantic tokens are protocols.** Each theme provides its own mapping. Easy to add new semantic slots without breaking existing themes (via protocol default implementations referencing existing slots).
- **Theme is a protocol, not a struct or enum.** Mirrors the Style pattern: a `Theme` protocol with concrete conforming types (`StandardTheme`, `PaperTheme`, …) and constrained static extensions for `.standard` / `.paper` dot-syntax. No enum wrapping. Style protocols stay protocol-based per the user's spec.
- **Concrete native styles consume `@Environment(\.theme)` directly** rather than receiving a token argument — preserves SwiftUI-idiomatic style call sites.
- **`Picker` and `NavigationLink` limitations called out**: native style protocols for these are effectively closed/non-existent; provide best-effort native style for Picker and a DS wrapper for NavigationLink.
- **No shared parent style protocol** — keeps each component's `Configuration` typealias unambiguous.
- **Excluded from scope**: dark/light auto-switching beyond what tokens provide; accessibility audits beyond `@Environment(\.isEnabled)` reactivity; snapshot tests; localization; macOS/tvOS variants.

## Further Considerations
1. **Style + Theme override precedence** — when a parent sets both `\.cardStyle` and `\.theme`, the style wins for visual recipe but still reads the new theme's tokens. Recommend documenting this in `StylePattern.swift`. *(Recommended: keep as designed; styles call into theme tokens.)*
2. **Swift 6 concurrency strictness** — `@Entry` env values must be `Sendable`. Should I gate this with `-strict-concurrency=complete` from the start, or leave default? *(Recommended: enable strict concurrency from day one to avoid retrofitting.)*
3. **Async hook shape** — `@Sendable () async -> Void` closures vs. `AsyncStream`/`AsyncSequence` parameters. Mixed in the plan above per component fit. *(Recommended: keep mixed — Streams for progress/data, closures for fire-and-forget like impression tracking.)*
