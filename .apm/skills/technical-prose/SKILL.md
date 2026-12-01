---
name: "technical-prose"
description: "Unified technical-prose standard combining ASD-STE100 Issue 9, aligned IETF BCP 14, and portable RFC 7322 mechanics across a 3-tier adaptive ladder for unattributed engineering artifacts (READMEs, runbooks, docstrings, ADRs, RFCs, security policies, specs). Never mix with attributed personal voice."
license: MIT
---

# Technical Prose Standard

Use this skill for unattributed engineering artifacts: READMEs, runbooks, guides, docstrings, tool descriptions, ADRs, RFCs, security policies, and technical specifications.

## Mode Separation (Non-Negotiable)

Never mix attributed personal voice with engineering prose in the same document.

- **Use a dedicated personal-voice skill** for attributed personal writing: emails, letters, social posts, stories, talks, interview answers, and personal or leadership memos.
- **Use `technical-prose`** for unattributed engineering artifacts: READMEs, runbooks, guides, docstrings, ADRs, RFCs, security policies, and specs.

## 3-Tier Adaptive Ladder

Select one tier for each artifact:

| Tier | Scope | Standard | BCP 14 Key Words |
| --- | --- | --- | --- |
| **Tier 1 — Pragmatic STE** | Chat, debugging, PRs, commit messages | ~80% STE: active voice, short direct sentences, one term per concept, zero filler or marketing adjectives. Contractions and modern technical terms allowed. | Prohibited unless quoting an external spec. |
| **Tier 2 — Strict STE** | READMEs, runbooks, guides, docstrings, tool descriptions | Full ASD-STE100 Issue 9 (2025-01-15) in American English. Imperative mood for procedures. | Prohibited outside direct external quotes. |
| **Tier 3 — Strict STE + BCP 14 + RFC 7322** | RFCs, ADRs, security policies, normative specs | Full ASD-STE100 Issue 9 + aligned IETF BCP 14 (RFC 2119 + RFC 8174) with IESG Statement 2025-03-17 + portable RFC 7322 / `rfc7322bis` mechanics. | Restricted set (`MUST`, `MUST NOT`, `SHOULD`, `SHOULD NOT`, `MAY`) in normative requirements only. |

## Universal Exemptions (All Tiers)

Preserve these items verbatim:

- Code blocks and inline code
- CLI commands, flags, and environment variables
- API identifiers, types, and field names
- File paths and URLs
- Exact UI labels and error messages
- Direct quotations from external sources

## Core Rewrite Guardrails

1. **Preserve genuine confidence hedges (modality-preservation rule):** Never drop epistemic hedges (`may fail`, `typically takes`, `appears to indicate`) just to meet a sentence length ceiling. If a hedged sentence exceeds the word limit, split the sentence instead of overstating certainty.
2. **Do not strip BCP 14 modals:** Never apply modal-stripping rules (such as `JAICHANGPARK/ASD-STE100`) that remove `should` or `may` from normative text. Those rules break BCP 14 semantics.
3. **Run the 6-point LLM anti-pattern scan:** Before finalizing any Tier 2 or Tier 3 document, scan for synonym rotation, hedge stacking, nominalization, marketing adjectives, run-on sentences, and soft phrasal verbs.

## Workflow

1. **Classify the document** as Tier 1, Tier 2, or Tier 3. Confirm the document is unattributed.
2. **Draft or rewrite** using the tier's rules:
   - Tier 2 & 3 prose rules: [references/asd-ste100-issue9.md](references/asd-ste100-issue9.md)
   - Tier 3 normative and structural rules: [references/bcp14-rfc7322.md](references/bcp14-rfc7322.md)
3. **Verify before delivery** using the deterministic lint checklist: [references/lint-checklist.md](references/lint-checklist.md)
