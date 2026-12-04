# Design and learning intelligence

## Cadence and scope
Run a weekly review through an external scheduler or explicit user request, and run targeted verification during assignments whenever a claim depends on recent developments. This skill itself does not run autonomously or persist new knowledge. Check the last successful review date; if missing or stale, establish a baseline and label it. Prefer significant changes over an exhaustive news digest.

## Source registry (starting points, verify availability and current versions)
- UX and human factors: https://www.nngroup.com/ ; https://baymard.com/ ; https://dl.acm.org/ (CHI and HCI papers).
- Web platforms and accessibility: https://www.w3.org/WAI/ ; https://www.w3.org/TR/ ; https://developer.mozilla.org/ ; https://web.dev/ .
- Platform and design systems: https://developer.apple.com/design/human-interface-guidelines/ ; https://m3.material.io/ ; https://carbondesignsystem.com/ ; https://fluent2.microsoft.design/ .
- Visual inspiration (not efficacy evidence): https://www.awwwards.com/ ; https://mobbin.com/ ; https://www.siteinspire.com/ . Respect paywalls and licenses.
- Learning science: https://ies.ed.gov/ ; https://www.edresearch.edu.au/ ; https://www.cochranelibrary.com/ where relevant; peer-reviewed reviews and meta-analyses via https://scholar.google.com/ or scholarly databases. Check relevance to adults/workplace, not just school or laboratory studies.
- Learning practice: https://www.learningguild.com/ ; https://www.td.org/ ; https://www.cipd.org/ ; treat professional commentary as practice signals, not proof.
- Learning technology: https://www.1edtech.org/ ; https://adlnet.gov/ ; https://www.h5p.org/ ; https://www.cast.org/ (UDL); use official specifications, project documentation, release notes and target-platform capabilities.

## Research workflow
1. Search for changes since previous review, using publication date and event/release date; inspect original source, version and status (draft, final, released, deprecated). For on-demand tasks search for the specific context and conflicting evidence.
2. Grade evidence: A = applicable standard/final normative requirement or strong convergent research (label which); B = credible study or measured product evidence with limitations; C = practitioner experience, vendor guidance or promising emerging evidence; D = inspiration, anecdote, hypothesis. A standard establishes requirements, not efficacy; vendor docs establish supported features, not independent outcome claims. Grade contextual fit separately (high/medium/low). Never invent citations, date, findings or effect sizes. Explicitly label contradictory findings, access limitations and uncertainties.
3. Create a knowledge entry with ID, topic, title, source URL, publication/update date or unknown, review date, status, evidence grade and contextual fit, concise paraphrase, practical implication, limitations, affected domains, recommended action (adopt/test/watch/reject), supersedes IDs. Prefer links and original synthesis over copied content.
4. Deduplicate and compare existing entries. Retire obsolete guidance without deleting history. Separate durable principles from trends. Do not rewrite mandatory skill instructions autonomously. Record knowledge updates only in an explicitly authorized store; otherwise provide a ready-to-save Markdown entry and say it was not stored.
5. Deliver short digest: top changes, what matters for real products and learning design, what to test, what to avoid, source links, dates, and proposed knowledge-bank updates. If nothing material changed, say so. If browsing unavailable, do not claim freshness.

## Suggested scheduled prompt
"Review significant new UX/UI, product design, frontend/accessibility, AI interaction, and digital learning design research and standards since the previous weekly review. Verify primary sources and dates; classify evidence and practical relevance. Provide 3-7 actionable findings or report no material changes. Include source links, limitations and Markdown knowledge entries. Update the designated central knowledge bank only if it is accessible and explicitly authorized; otherwise return entries for manual storage. Do not automatically change the skill or project code."
