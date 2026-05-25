---
name: "Bootstrap Design System"
description: "Bootstrap this design-system process in a fresh repository or new app target. Use when recreating the theme/style architecture, component workflow, native wrapper conventions, showcase, prompts, skills, and instructions from scratch."
argument-hint: "Repo/app context, deployment target, and whether this is a fresh repo or a port"
agent: "agent"
---
Bootstrap the design-system process in a fresh repository or port it into a new target.

Follow these sources of truth:
- [AGENTS.md](../../AGENTS.md)
- [design-system-bootstrap skill](../skills/design-system-bootstrap/SKILL.md)
- [design-system-component skill](../skills/design-system-component/SKILL.md)
- [design-system-token skill](../skills/design-system-token/SKILL.md)

Expected inputs:
- target repo or app context
- whether this is a fresh repo or a port into an existing repo
- deployment target or platform constraints
- whether showcase/demo wiring should be included immediately

Requirements:
- identify the current bootstrap phase first
- create the smallest coherent bootstrap slice next instead of generating the entire system blindly
- establish theme/tokens before scaling components
- create or update authoring assets early enough that future work can reuse them
- keep prompts, skills, and instructions reusable for future repos
- do not introduce `Themed` naming or primitive access from component/style code

Return:
1. The current bootstrap phase.
2. Files created or changed.
3. What the repo can now generate or support that it could not before.
4. The next bootstrap slice to implement.
