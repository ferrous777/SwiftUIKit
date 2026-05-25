# Copilot Instructions

- Use semantic token accessors in components/styles (`theme.colors.*`, `theme.spacing.*`, etc.).
- Do not reference primitive token structs from component/style code.
- Do not introduce `Themed*` type/file/identifier names.
- Every new component must follow the 6-step pattern: configuration, style protocol, resolved style, environment entry, public view, concrete styles plus dot-syntax.
- Custom style protocols must conform to `DynamicProperty`.
- Custom style `makeBody(configuration:)` methods should be `@MainActor`.
- Do not branch component/style rendering based on concrete theme types.
- Visual treatment variants (texture/grain/material-like effects) must come from semantic token values mapped in themes.

## Theme Mapping Rules

- Theme mappings must not use fallback operators (`??`).
- Theme mappings must not use inline literal color/value identity definitions.
- Theme mappings must not apply `.opacity(...)` transforms.
- Missing primitive token values should fail fast at primitive lookup boundaries.

## Concurrency / General

- Keep token/theme/config types `Sendable` where required.
- Async hooks should use `@Sendable () async -> Void`, `AsyncStream`, or `AsyncSequence` as appropriate.
- Do not spawn detached tasks from style bodies; attach async work from the rendered view layer.
- Preserve MARK ordering and existing file structure in `Sources/**`.
- Keep file-local helpers non-public unless they are intentional API.
- Keep changes minimal and verify diagnostics on touched files.
- When the goal is to recreate this process in another repo, use the bootstrap-specific skill, prompt, and agent instead of treating the task as a normal component addition.
