---
name: "New Component"
description: "Create a new design-system component in this repo. Use when adding a SwiftUI component that must follow the 6-step configuration/style/environment pattern, semantic-token rules, async hook conventions, and no-Themed naming."
argument-hint: "Component name, slot shape (single/multi/collection), and async hook shape"
agent: "agent"
---
Create a new design-system component from the user input.

Inputs are expected to include:
- component name
- slot shape: single, multi-slot, or collection
- async hook shape

Follow these sources of truth:
- [AGENTS.md](../../AGENTS.md)
- [design-system-bootstrap skill](../skills/design-system-bootstrap/SKILL.md)
- [design-system-component skill](../skills/design-system-component/SKILL.md)
- [design-system.instructions.md](../instructions/design-system.instructions.md)

Requirements:
- Scaffold files under `Sources/Components/<Name>/`.
- Follow the canonical 6-step structure: configuration, style protocol, resolved style, environment entry, public view, concrete styles plus dot-syntax.
- Create two concrete styles named by visual variant or intent.
- Use semantic tokens only in component and style code.
- Do not introduce `Themed` names.
- Keep async closures `@Sendable` and custom style `makeBody(configuration:)` as `@MainActor`.
- Add or update showcase/localization only when the user explicitly asks for demo wiring.

Return:
1. The files created.
2. Any assumptions taken from the user input.
3. Any follow-up demo or localization work still needed.
