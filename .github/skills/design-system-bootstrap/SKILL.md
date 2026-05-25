# Design System Bootstrap Skill

See [AGENTS.md](../../../AGENTS.md) for the authoritative architecture and naming rules.

## Purpose

Use this skill when recreating this design-system process in a fresh repository, porting the system to another app, or standing up a new repo that should follow the same theme/style separation, component pattern, native wrapper pattern, and authoring workflow.

## When To Use

- Start a new repo that should inherit this design-system architecture.
- Port these patterns into another SwiftUI package or app.
- Rebuild the workflow from scratch with new components, themes, and prompts.
- Audit a new repo for missing bootstrap pieces before component work begins.

## Desired End State

A fresh repo should end up with:

- protocol-first theme infrastructure
- semantic-token-only component/style consumption
- primitive-to-semantic theme mapping
- the 6-step custom component pattern
- native style wrappers where SwiftUI lacks public style protocols
- a showcase/catalog surface
- slash prompts, skills, and instructions that allow the process to repeat without re-reading the full original plan

## Bootstrap Order

Work in this order. Do not start custom component implementation before the theme and authoring foundations exist.

1. Theme foundation
2. Core style infrastructure
3. One custom component reference slice
4. Native style reference slice
5. Showcase/demo wiring
6. Authoring assets and prompts
7. Verification automation

## Phase 1: Theme Foundation

Create:

- `Sources/Theme/Theme.swift`
- `Sources/Theme/ThemeScale.swift`
- `Sources/Theme/Tokens/Primitive/Primitives.swift`
- semantic token protocols under `Sources/Theme/Tokens/Semantic/`
- concrete themes under `Sources/Theme/Themes/`
- optional platform bridge helpers under `Sources/Theme/Platform/`

Rules:

- primitives are bundle-backed source of truth
- semantic tokens are the only theme surface components may read
- theme files map semantic tokens to primitives or approved platform semantic colors
- no `??`, no inline literal token identity values, no `.opacity(...)` in theme mappings
- `Theme` and scale environment entries should be in place before component implementation starts

## Phase 2: Core Style Infrastructure

Create:

- `Sources/Core/StylePattern.swift`
- one reference component style file that demonstrates resolved-style opening
- composed-style support for the reference component protocol

Rules:

- custom style protocols conform to `DynamicProperty`
- style `makeBody(configuration:)` is `@MainActor`
- composition preserves `some <Component>Style` shape rather than collapsing to `AnyView` at API boundaries
- document the MARK ordering and section layout before scaling component count

## Phase 3: Reference Components

Before generating many components, build one or two reference slices that demonstrate the full pattern end-to-end.

Recommended first pair:

- `Card`
- `Banner`

Each reference slice should include:

- configuration
- style protocol
- resolved style
- environment entry
- public view
- two concrete styles
- dot-syntax extensions
- optional async hook if the component category needs one

## Phase 4: Native Reference Styles

Establish the native-style conventions early with one control that has a public style protocol and one that does not.

Recommended reference pair:

- `ButtonStyle`-based variants
- DS wrapper for a control without a public style protocol

This locks in naming, dot-syntax expectations, and wrapper structure before scaling across more native controls.

## Phase 5: Showcase And Demo

Add a catalog or showcase view that proves:

- theme cascade works through nested components
- style overrides remain local to the relevant component type
- async hooks are visible and testable
- theme and scale switching can be exercised from a single screen

## Phase 6: Authoring Assets

Create these repo-level files early enough that future work uses them rather than diverging from them:

- `AGENTS.md`
- `.github/copilot-instructions.md`
- `.github/instructions/design-system.instructions.md`
- `.github/skills/design-system-component/SKILL.md`
- `.github/skills/design-system-token/SKILL.md`
- prompts for new component, update component, add style, and new theme
- optional bootstrap-specific prompt and agent when the repo is intended to seed future repos

## Fresh-Repo Checklist

Before declaring the bootstrap complete, confirm the new repo has:

- no `Themed` identifiers
- at least one concrete theme and one scale
- semantic-only component/style usage
- one reference custom component with two styles
- one reference native style set
- showcase wiring
- repo instructions and prompts
- a verification checklist or scripts for discipline rules

## Reuse Guidance

When creating a new repo from this one:

- copy the authoring assets first
- copy the reference component and native-style slices second
- rename only the product/app layer, not the design-system architecture concepts
- keep the prompts and skills generic enough to survive product renaming

## Anti-Patterns

- Do not start by generating many components before the theme/token model exists.
- Do not let components read primitives directly just because the new repo is smaller.
- Do not skip the showcase; it is the fastest way to validate cascade and style override behavior.
- Do not create repo-specific prompts that hardcode a single product unless the repo truly cannot be reused.
- Do not leave the bootstrap knowledge only in a plan text file; encode it in prompts, skills, and instructions.

## Output Expectations

When using this skill, return:

1. Which bootstrap phase the repo is in.
2. Which files already satisfy the architecture.
3. The next smallest bootstrap slice to implement.
4. Any gaps that would block scaling to new components or new themes.
