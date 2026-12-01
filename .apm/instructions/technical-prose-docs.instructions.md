---
description: "Tier 2 technical prose standard: strict ASD-STE100 Issue 9 for engineering docs, runbooks, READMEs, guides, and tool descriptions"
applyTo: "**/README*.md, **/CONTRIBUTING*.md, **/CHANGELOG*.md, **/docs/**/*.md, **/runbooks/**/*.md, **/guides/**/*.md, **/manuals/**/*.md, **/how-to/**/*.md, **/*runbook*.md, **/*guide*.md, **/*manual*.md"
---

## Technical Prose — Tier 2 (Strict ASD-STE100 Issue 9)

For unattributed engineering docs, READMEs, runbooks, guides, and tool descriptions (excluding normative specs/RFCs/ADRs, which escalate to Tier 3):

- **Standard:** Full ASD-STE100 Issue 9 (2025-01-15) in American English. Never mix with attributed personal voice.
- **Word choice:** Use approved words in one meaning and part of speech; keep technical nouns and technical verbs consistent.
- **Ceilings:** ≤20 words per procedural sentence (one instruction each), ≤25 words per descriptive sentence, ≤6 sentences per paragraph, ≤3 consecutive nouns (unless an established technical noun).
- **Grammar:** Imperative mood for procedures; active voice for descriptions (passive only when the actor is unknown); conditions before actions; simple tenses only (avoid `-ing` verbs outside approved non-verbs/technical nouns).
- **Prohibitions:** Zero contractions, idioms, metaphors, semicolons, rhetorical questions, or filler. Apply inclusive language (GR-7); avoid unnecessary possessives (GR-8).
- **No BCP 14:** Do not use uppercase BCP 14 key words (`MUST`, `SHOULD`, `MAY`, etc.) outside direct quotes of external specs.
- **Preservation:** Keep code blocks, CLI commands, API identifiers, file paths, UI labels, and direct quotations verbatim. Preserve genuine confidence hedges (never drop epistemic hedges to meet word caps).
- **Full reference:** Load the `technical-prose` skill for complete STE rules, substitution tables, and the lint checklist.
