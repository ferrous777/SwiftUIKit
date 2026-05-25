---
name: "New Theme"
description: "Create a new design-system theme for this repo. Use when adding a semantic-token mapping theme under Sources/Theme/Themes with dot-syntax and the existing no-fallback, no-opacity, bundle-backed token rules."
argument-hint: "Theme name and mapping identity"
agent: "agent"
---
Create a new theme from the user input.

Inputs are expected to include:
- theme name
- a short description of which primitive-backed semantic mappings define the theme identity

Follow these sources of truth:
- [AGENTS.md](../../AGENTS.md)
- [design-system-bootstrap skill](../skills/design-system-bootstrap/SKILL.md)
- [design-system-token skill](../skills/design-system-token/SKILL.md)
- [design-system.instructions.md](../instructions/design-system.instructions.md)

Requirements:
- Create the theme file under `Sources/Theme/Themes/`.
- Provide semantic mappings and matching dot-syntax.
- Map semantic tokens to primitive tokens or approved platform semantic colors only.
- Do not use `??`, inline literal token identity values, or `.opacity(...)` in theme mappings.
- Do not add component-specific logic to the theme.
- Keep naming free of `Themed`.

Return:
1. The theme file created.
2. The theme identity summary.
3. Any semantic slots that required new token surface area.
