---
name: "Update Component"
description: "Update an existing design-system component while preserving the established file layout, section ordering, semantic-token rules, and no-Themed naming. Use when modifying components or their styles under Sources/Components."
argument-hint: "Component name and requested change"
agent: "agent"
---
Update an existing design-system component from the user input.

Follow these sources of truth:
- [AGENTS.md](../../AGENTS.md)
- [design-system-component skill](../skills/design-system-component/SKILL.md)
- [design-system.instructions.md](../instructions/design-system.instructions.md)

Requirements:
- Locate the existing component files under `Sources/Components/<Name>/`.
- Preserve file and MARK-section ordering unless the requested change requires a structural adjustment.
- Keep styles `DynamicProperty`-based and semantic-token-only.
- Do not introduce primitive token references into component or style files.
- Do not introduce `Themed` identifiers.
- Preserve public API shape unless the user explicitly requests an API change.
- Update related dot-syntax, localization, or showcase wiring only if the requested change needs it.

Return:
1. Files changed.
2. The behavioral change made.
3. Any adjacent files that still need user approval before changing.
