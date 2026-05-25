# Design System Token Skill

See [AGENTS.md](../../../AGENTS.md) for the repository-level rules.

## Purpose

Rules for editing primitive/semantic tokens and theme mappings.

If the repo does not yet have the design-system foundation, use `../design-system-bootstrap/SKILL.md` first to establish the expected file layout and sequencing.

## When To Use

- Add a new semantic slot used by components or native styles.
- Add a new primitive token to the bundle-backed token surface.
- Update theme mappings for an existing semantic slot.
- Refactor token ownership so components stop reaching for primitives.

## Required Rules

- Primitive tokens are the source of truth and are bundle-backed.
- Semantic mappings reference primitive values only.
- No fallback operators (`??`) in theme mapping code.
- No inline literal token identity values in theme mappings.
- No `.opacity(...)` in theme mapping code.
- Missing primitive token values are configuration errors and should fail fast.
- Visual treatment variants (for example texture styles) are semantic token values mapped by themes.
- Components/styles must never detect concrete themes directly; they must consume the semantic token value.

## Semantic Slot Workflow

When adding a semantic slot:

1. Extend the relevant semantic protocol in `Sources/Theme/Tokens/Semantic/`.
2. Prefer a protocol extension default implementation that references an existing semantic slot when backward compatibility is useful.
3. Override the slot in each concrete theme where the new semantic meaning needs a distinct mapping.
4. Update consuming components/styles to read the semantic slot instead of any ad hoc value.

## Primitive Workflow

When adding a primitive token:

1. Add it only under `Sources/Theme/Tokens/Primitive/`.
2. Keep it bundle-backed.
3. Surface it through semantic mappings rather than consuming it from component code.

## Theme Mapping Rules

- Theme files map semantic tokens to primitive tokens or approved platform semantic colors.
- Theme mapping code must not use `??`.
- Theme mapping code must not use inline literal token identity values.
- Theme mapping code must not apply `.opacity(...)`.
- Missing primitive values are configuration errors, not invitation points for local defaults.

## Allowed Opacity Locations

- Primitive token definitions (if the design token itself encodes alpha).
- Component usage sites (contextual visual treatment).

## Disallowed Opacity Locations

- Theme semantic mapping files (`Themes/*.swift`) while assigning semantic token values.

## Anti-Patterns

- Do not add a primitive and then consume it directly from a component.
- Do not branch component visuals on theme identity instead of extending semantic tokens.
- Do not hide missing token configuration with fallback logic.
- Do not encode theme personality with raw inline literals inside theme files.
