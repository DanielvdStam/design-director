# Setup and portability

This bundle is an Agent Skill, not a hosted autonomous service. All three hosts can use the same SKILL.md and references, but their tools, authentication, permissions, context and installation behavior differ. Verify against current official docs. The folder contains no executable scripts or credentials.

## ChatGPT
Use Plugins > Skills > Add > Upload from your computer and select skill.zip, if skill uploading is available. Review/approve the scan if required. Invoke Design Director by name or use a relevant task. URLs/screenshots and connected project sources work subject to environment access. A local app or repository requires a compatible connected tool/environment; do not assume access. See https://help.openai.com/en/articles/20001066-skills-in-chatgpt .

## Codex and Claude Code
Extract skill.zip and copy the full design-director directory (not merely SKILL.md) into the appropriate skill directory. Current documented manual paths:

| Host | Project-scoped | User-scoped |
|---|---|---|
| Codex | .agents/skills/design-director/ | ~/.agents/skills/design-director/ |
| Claude Code | .claude/skills/design-director/ | ~/.claude/skills/design-director/ |

Restart/reopen agent session if needed. Invoke by name in a design task and confirm it loaded the references. For example: "Use Design Director in Advisor mode to inspect the running application and give prioritized findings." For implementation: "Use Design Director in Design Engineer mode to implement the approved navigation change, run tests and visually inspect desktop and mobile." Consult https://developers.openai.com/api/reference/cli and https://code.claude.com/docs/en/skills for current host details. Tool access must be configured separately. Prefer existing local Playwright, test tools and browser access; use MCP connectors only as authorized.

## Private GitHub repository
Suggested repository name: design-director. Keep the unpacked skill source under design-director/ and general knowledge in knowledge/ at repository root; add a README at root. Keep project-specific memory in each product repository. Do not upload private project data or credentials. If the GitHub CLI is authenticated and you have repository creation rights, initialize a separate directory and use a private repository:

```sh
mkdir design-director-repo
cd design-director-repo
unzip /path/to/skill.zip
mkdir knowledge
printf '# Design Director knowledge index\n' > knowledge/INDEX.md
printf '# Design Director\n\nPortable design and digital learning skill.\n' > README.md
git init
git add README.md design-director knowledge
git commit -m 'Add Design Director skill and knowledge index'
gh repo create design-director --private --source=. --remote=origin --push
```

Review staged content and account/organization before publishing. If a repository already exists, use a separate branch and review changes instead; do not overwrite unrelated work. If creation is unavailable, create a private repository manually then add the source. User-scoped installations are snapshots; copy updated skill files after reviewing changes. Keep knowledge access location explicit per project or task (repository URL or local path). Do not treat GitHub as configured until verified.

## Research scheduling
Configure a weekly task in a scheduler supporting web access using the prompt in research.md. A scheduler can deliver a digest without GitHub access. To maintain a shared bank automatically, authorize a narrowly scoped write path, verify it in the scheduled execution environment, and prefer reviewed changes/PRs. No unattended self-modification, automatic deployments or secret handling. Until access is verified, return proposed entries for manual saving.

## Smoke tests
1. Audit a screenshot: label untested behavior and output reproducible, prioritized suggestions.
2. Audit a running web app: check actual interaction and viewport evidence, and disclose missing tools.
3. Design a new feature: create flow, states, accessibility and acceptance criteria.
4. Implement approved frontend changes: report real tests, screenshots and unverified checks.
5. Design an e-learning scenario: map objectives, practice, feedback, assessment and transfer; recommend modality based on the problem.
6. Research a recent change: verify date and primary source, evidence grade, practical implications and whether knowledge was actually saved.
