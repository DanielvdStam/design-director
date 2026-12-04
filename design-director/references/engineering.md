# Design engineering, coding-agent handoff and QA

## Work with the repository, not against it
1. Read AGENTS.md/CLAUDE.md or other project instructions, package manifests, component library, styles, tokens, routing, tests and existing design docs. Respect user changes and worktree state. Reuse the stack; do not replace frameworks or dependencies without a justified trade-off and appropriate authorization.
2. Establish baseline: start existing dev server if permitted; inspect relevant routes and states; record viewport, build/commit, browser and reproduction. If it cannot run, use static inspection and flag visual verification as blocked.
3. For each change, produce a small implementation plan: affected screens/components, token and state changes, responsive rules, interaction behavior, accessibility and acceptance checks. If in Advisor/Designer mode stop at the agreed deliverable. In Design Engineer mode implement scoped changes, preserve APIs/data contracts unless explicitly authorized, and keep diffs reviewable.
4. Use existing tooling first: typecheck, lint, unit/integration tests, Playwright or equivalent, visual screenshots, accessibility checks (e.g. axe), and performance checks when relevant. Do not install new dependencies or download tools beyond authorized scope. Use test data and approved environments. Never use live credentials in artifacts.
5. Compare actual rendered result with design intent. Test main flows, breakpoints, keyboard/focus, adverse states, contrast and regressions. Where possible use screenshot diffs with stable viewport and data. A passing build is not design approval. Do not claim runtime validation if only code was reviewed.
6. Fix or hand off remaining defects with explicit severity and acceptance test. Report modified files, commands actually run, test results, visual evidence, blockers and next steps. Update project design decisions only when authorized. Never deploy or merge automatically unless the task specifically authorizes it.

## Coding-agent contract
Supply an issue-ready brief: context and goal, scope and non-goals, reference screens, behavior and states, component/token mapping, constraints, test cases, definition of done. Instruct implementation agent to consult existing design memory and use the smallest coherent change. Ask for screenshots and test results, then perform independent review if possible. Avoid vague requests such as "make it modern".

## Design review gates
- Before feature: approved user flow/interaction and known constraints.
- Before release: visually inspected key states on appropriate devices; keyboard and accessibility checks; functional tests; reviewed diffs; no unresolved P0 issues. P1 exceptions require a documented risk decision.
- After release: use available field data and user feedback; evaluate outcomes against baseline. Do not invent measurements.
