---
description: "Use when editing SwiftUI design-system files under DesignSystem. Enforces file composition, MARK ordering, semantic-token usage, and naming rules for components, styles, themes, and native wrappers."
applyTo: "**/Sources/**/*.swift"
---
# Design System File Rules

See [AGENTS.md](../../AGENTS.md), [design-system-component skill](../skills/design-system-component/SKILL.md), and [design-system-token skill](../skills/design-system-token/SKILL.md).

## Required Rules

- Use semantic token accessors only in components and styles.
- Do not reference primitive token structs outside theme/token files.
- Do not introduce `Themed` identifiers, file names, or comments.
- Do not branch component or style rendering on concrete theme types.
- Keep diffs minimal and preserve existing API shape unless the task requires otherwise.

## File Composition

Use the existing file header and MARK layout already present in neighboring design-system files. Preserve the current file's style when editing.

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

## Concurrency And Style Rules

- Custom style protocols conform to `DynamicProperty`.
- Annotate custom style `makeBody(configuration:)` with `@MainActor`.
- Keep async hooks `@Sendable`.
- Do not start detached tasks from style bodies; use view lifecycle hooks such as `.task`.

## Token-Tier Reminder

- Components and native styles consume semantic tokens.
- Theme files map semantic tokens to primitive tokens.
- Theme mappings must not use `??`, inline literal token identity values, or `.opacity(...)`.
