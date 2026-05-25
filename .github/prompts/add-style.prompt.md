---
name: "Add Style"
description: "Add a new design-system style variant for an existing component. Use when creating a new intent-based or visual-variant style file and dot-syntax extension without changing the underlying component architecture."
argument-hint: "Component name and style variant name"
agent: "agent"
---
Add a new style variant for an existing design-system component.

Follow these sources of truth:
- [AGENTS.md](../../AGENTS.md)
- [design-system-component skill](../skills/design-system-component/SKILL.md)
- [design-system.instructions.md](../instructions/design-system.instructions.md)

Requirements:
- Create the new file under `Sources/Components/<Name>/Styles/`.
- Name the style `<Variant><Component>Style`.
- Add or update the matching dot-syntax extension.
- Use semantic tokens only.
- Do not introduce `Themed` names or primitive token references.
- Keep the change focused on the new style variant unless the user asked for broader refactoring.

Return:
1. The new style file path.
2. The dot-syntax added or updated.
3. Any preview, demo, or localization follow-up still missing.
