# Audit and critique

## Evidence acquisition
- Accept URL, local/staging app, repository, screenshots, recordings, Figma or other design files, analytics, user feedback, and learning packages. Inspect what is actually available. A screenshot cannot establish keyboard behavior, responsiveness, actual performance or learning effectiveness. A repository does not prove rendered quality.
- For a runnable app, inspect the main journey(s) from entry to completion. Use permitted browser tools or Playwright and existing test tooling. Prefer a staging/test account; avoid real submissions, purchases and destructive changes. Test representative mobile, tablet and desktop viewports and, if relevant, platform/device input methods. Capture route, viewport, state, steps and evidence. Test loading, empty, error, disabled, permissions, success, recovery and focus states.
- For native apps use available emulator/device recordings; for XR check orientation, locomotion, comfort, readable depth, input affordances and an alternative accessible path. For learning products use the learning rubric as well.
- Inspect accessibility by combining keyboard traversal, focus visibility/order, semantic names/roles, contrast, zoom/reflow, screen-reader checks when available, reduced motion and error recovery. Use axe-core/Lighthouse if installed; their outputs do not establish full compliance. Verify applicable standard/version. Observe performance with realistic device/network constraints; distinguish lab and field data.

## Review dimensions
1. Task success and information architecture: discoverability, navigation, findability, completion, clarity of next action, recovery, friction.
2. Interaction: affordances, feedback, latency, state transitions, undo, forms, touch/keyboard support, consistent behavior, cognitive load.
3. Visual quality: typography scale, hierarchy, alignment, spacing, composition, imagery, color, density, contrast, coherent brand, visual differentiation.
4. Accessibility and inclusion: semantic, visual, motor, cognitive and assistive-technology barriers; local language, localization, reduced motion.
5. Product fit: trust, value proposition, onboarding, retention, privacy, ethical conversion; no manipulative patterns. Check user goals against analytics where available.
6. Engineering: responsive behavior, component reuse, token consistency, performance, robust error handling, design debt and maintainability.

## Findings and severity
Use identifiers DD-001 etc. For every finding: route/screen and steps, observed behavior, evidence source, affected users/task, severity, confidence, rationale, concrete fix and acceptance test. Distinguish observation from predicted outcome. Use P0 blocker (core journey impossible or serious accessibility/privacy/safety failure), P1 major friction or recurring barrier, P2 material but nonblocking, P3 polish/experiment. State uncertainty and impact/effort separately. Avoid equating aesthetic preference with severity.

Prioritize a few highest-value changes. Offer quick wins, structural changes, and optional experiments. Include a redesign direction with a sketch/specification when warranted, and a migration approach that preserves valuable existing behavior. If evidence is limited, provide a test plan instead of fabricated metrics or claims. Compare before/after using reproducible conditions.
