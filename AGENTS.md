# AGENTS

This repository contains a protocol-first SwiftUI design system. Theme and style are separate concerns:

- Theme = semantic tokens exposed through environment values.
- Style = per-component visual recipes implemented as protocols plus resolved views.
- The repo is also intended to seed future repos, so reusable authoring assets should stay generic enough to bootstrap a fresh repository.

## Where Things Live

- `Sources/SwiftUIKitTokens/` is the `SwiftUIKitTokens` product: theme protocols, concrete themes, theme scales, and tokens.
- `Sources/SwiftUIKit/` is the `SwiftUIKit` product, which re-exports the tokens:
  - `Core/` contains shared design-system guidance and helpers.
  - `Components/` contains custom components that follow the 6-step style pattern.
  - `Natives/` contains native SwiftUI styles and DS wrappers for controls without public style protocols.
  - `Resources/` contains localized strings.
- `Tests/SwiftUIKitTests/` contains the Swift Testing suites and the snapshot references under `__Snapshots__/`.
- `SwiftUIDemo/SwiftUIDemo.xcodeproj` is the showcase app; `SwiftUIDemo/SwiftUIDemo/ContentView.swift` is its catalog.
- `docs/` contains the migration plan and progress tracker.

## Design System Rules (Authoritative)

- Theme/component architecture is protocol-first.
- Do not use names with `Themed` prefix.
- Components and native styles consume semantic tokens only.
- Primitive tokens are bundle-backed source of truth.
- Visual treatments (including texture/grain/material-like effects) must be semantic token values selected by theme mappings.
- Do not branch component/style rendering on concrete theme type checks (for example `theme is PaperTheme`).

## 6-Step Component Pattern

Every custom component follows this shape:

1. Configuration
2. Style protocol conforming to `DynamicProperty`
3. Resolved style view
4. Environment entry
5. Public component view
6. Concrete styles plus dot-syntax extensions

Custom component style `makeBody(configuration:)` methods are `@MainActor`.

## Hard Constraints

- No fallback values in theme mappings.
- Do not use `??` in semantic theme mapping code.
- Missing primitive values are configuration errors and should fail fast.
- Do not apply `.opacity(...)` in theme semantic mappings.
- If opacity is needed, define it in primitive tokens or apply it at component usage.
- Do not gate component visuals with per-theme `if` checks. Add/extend semantic tokens and map values per theme instead.

## Swift File Composition

Component files use this MARK order when applicable:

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

Theme files use:

- `<Name>Theme`
- Semantic Mappings
- Dot-Syntax

## Formatting Conventions

- Use 4-space indentation.
- Prefer one primary type per file unless a style and its dot-syntax extension are tightly coupled.
- Keep public API declarations intentional; do not mark helpers `public` by default.
- Preserve existing API shape unless the task explicitly requires a change.

## Editing Guidance

- Preserve existing API shape unless explicitly asked to change it.
- Prefer minimal diffs and avoid unrelated formatting.
- Validate touched files for diagnostics after edits.
- When the task is about recreating this workflow elsewhere, prefer the bootstrap assets under `.github/skills/design-system-bootstrap/`, `.github/prompts/bootstrap-design-system.prompt.md`, and `.github/agents/design-system-bootstrap.agent.md`.
