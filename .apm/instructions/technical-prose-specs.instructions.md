---
description: "Tier 3 technical prose standard: strict ASD-STE100 Issue 9 + aligned IETF BCP 14 + portable RFC 7322 for RFCs, ADRs, security policies, and specs"
applyTo: "**/rfcs/**/*.md, **/rfc/**/*.md, **/adrs/**/*.md, **/adr/**/*.md, **/decisions/**/*.md, **/specs/**/*.md, **/spec/**/*.md, **/policies/**/*.md, **/security/**/*.md, **/standards/**/*.md, **/RFC-*.md, **/ADR-*.md, **/SPEC*.md, **/SECURITY.md, **/*-spec.md, **/*-rfc.md, **/*-adr.md, **/*-policy.md"
---

## Technical Prose — Tier 3 (Strict STE + BCP 14 + Portable RFC 7322)

For normative engineering specs, RFCs, ADRs, and security policies (supersedes Tier 2):

- **Prose base:** Full ASD-STE100 Issue 9 (2025-01-15) in American English — ≤20 words/procedural sentence, ≤25 words/descriptive sentence, ≤6 sentences/paragraph, ≤3 consecutive nouns, simple tenses, conditions first, zero contractions/idioms/metaphors/semicolons/filler, GR-7 inclusive language, GR-8 minimal possessives. Never mix with attributed personal voice.
- **BCP 14 (RFC 2119 + RFC 8174) and IESG Statement 2025-03-17:**
  - Include the RFC 8174 boilerplate verbatim. Only ALL-CAPS key words carry normative meaning.
  - Restricted set: use only `MUST`, `MUST NOT`, `SHOULD`, `SHOULD NOT`, and `MAY`. Omit `SHALL`, `SHALL NOT`, `REQUIRED`, `RECOMMENDED`, `NOT RECOMMENDED`, and `OPTIONAL` outside external quotes.
  - Plain declarative statements remain normative when unambiguous.
  - Every `SHOULD` / `SHOULD NOT` MUST state the trade-off, consequence of deviation, or backward-compatibility rationale.
  - Every BCP 14 sentence MUST use active voice with an explicit actor and put conditions first.
  - Prohibit BCP 14 key words in procedures, abstracts, summaries, examples, diagrams, figure captions, and non-normative appendices.
- **Portable RFC 7322 / `rfc7322bis`:** Punctuation outside quotation marks for literal strings; Oxford comma; expand abbreviations on first use and in titles (no verbing); bracketed no-space citations (`[RFC2119]`) with matching references; cross-reference by section number, not page number; self-contained abstracts (no citations, section refs, or BCP 14 key words); exclude IETF stream boilerplate.
- **Preservation:** Keep code blocks, CLI commands, API identifiers, file paths, UI labels, and direct quotations verbatim. Preserve genuine confidence hedges.
- **Full reference:** Load the `technical-prose` skill for the RFC 8174 boilerplate, full rules, and lint checklist.
