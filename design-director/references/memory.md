# Central knowledge and project memory

Prefer one private version-controlled repository for general knowledge and a design directory in each product repository. Keep knowledge separate from the installed skill, since copying a skill creates a snapshot. Do not assume cross-platform persistence, shared memory or write access. If the central store is unavailable, say so and use verified sources or supply a proposed entry. Never put secrets, private user data, proprietary screenshots or client details in a shared knowledge repository.

Suggested central layout (outside the skill folder):

```text
knowledge/
  INDEX.md
  entries/YYYY/MM/<id>.md
  digests/YYYY-MM-DD.md
  decisions/knowledge-policy.md
```

Entry template: ID; topic; title; source URL; published/updated date; reviewed date; status; evidence grade; context fit; summary; implications; limits; action; supersedes. Keep an index by domain and last verified date. Record what was actually checked and use commits for history. Add dated entries and review updates instead of silently replacing claims.

Suggested per-project layout, adapt to existing conventions:

```text
design/
  DESIGN.md                  # audience, goals, visual direction, constraints
  DESIGN_SYSTEM.md           # component rules and semantic tokens
  USER_JOURNEYS.md            # flows, states, accessibility
  DESIGN_DECISIONS.md         # dated decision, rationale, evidence, status
  design-tokens.json          # only if project needs this file
  LEARNING_DESIGN.md          # learning objectives, activities, transfer, evaluation
  audits/                     # dated findings, coverage, verification
```

Read applicable files before recommendations. When authorized, append decisions with date, context, options, selected direction, reason, evidence, owner if known, and status; record superseded decisions. Never overwrite user decisions silently. Use project-specific constraints over general advice. Keep artifacts small and avoid scaffolding unused files. Templates live in templates.md.
