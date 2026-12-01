# Technical Prose Lint Checklist

Run this deterministic checklist before finalizing any **Tier 2** or **Tier 3** engineering document.

## 1. Mode and Exemption Check (All Tiers)

- [ ] **No voice blending:** The document contains zero personal-voice traits (no first-person anecdotes, no regional spelling variation, no rhetorical asides, no `"shall"` GRC control style).
- [ ] **Literals preserved verbatim:** Code blocks, inline code, CLI commands, API identifiers, file paths, UI labels, and direct quotations match source text exactly.
- [ ] **Modality preserved:** Genuine confidence hedges were kept (not deleted to meet a word cap).

## 2. Six-Point LLM Anti-Pattern Scan (from `danyuchn/asd-ste100-skill`)

Scan the draft for these six common LLM writing defects and fix every match:

1. **Synonym rotation:** Multiple verbs or nouns refer to the same concept (`start` / `initiate` / `launch`). Pick one approved term and use it everywhere.
2. **Hedge stacking:** Redundant qualifiers (`might potentially be able to`, `typically tends to`). Collapse to one accurate qualifier.
3. **Nominalization:** Verbs disguised as nouns (`perform a validation of`, `conduct an assessment of`, `make a modification to`). Replace with the direct verb (`validate`, `assess`, `modify`).
4. **Marketing adjectives:** Empty praise (`seamless`, `robust`, `powerful`, `intuitive`, `effortless`, `cutting-edge`, `comprehensive`). Delete or replace with measurable facts.
5. **Run-on sentences:** Multi-clause sentences exceeding 20 words (procedural) or 25 words (descriptive). Split into short sentences or a vertical list.
6. **Soft phrasal verbs:** Weak or ambiguous multi-word verbs (`set up`, `spin up`, `figure out`, `carry out`, `bring up`). Replace with precise verbs (`configure`, `start`, `determine`, `run`, `raise`).

## 3. ASD-STE100 Issue 9 Check (Tier 2 and Tier 3)

- [ ] **American English:** All prose uses American spelling.
- [ ] **Procedural ceiling:** Every procedural sentence has ≤ 20 words, uses imperative mood, and contains one instruction.
- [ ] **Descriptive ceiling:** Every descriptive sentence has ≤ 25 words and uses active voice (passive only if the actor is unknown).
- [ ] **Paragraph ceiling:** Every paragraph has ≤ 6 sentences.
- [ ] **Noun-cluster ceiling:** No stack exceeds 3 consecutive nouns unless it is an established technical noun.
- [ ] **Conditions first:** `If` / `When` clauses appear before the action.
- [ ] **Simple tenses only:** No progressive `-ing` verb forms outside approved non-verbs and technical nouns.
- [ ] **Banned constructs absent:** Zero contractions, idioms, metaphors, semicolons, rhetorical questions, or filler phrases.
- [ ] **GR-7 & GR-8:** Inclusive language throughout; unnecessary `'s` possessives on inanimate systems removed.

## 4. BCP 14 and Portable RFC 7322 Check (Tier 3 Only)

*(For Tier 2, verify instead that zero uppercase BCP 14 key words appear outside direct external quotes.)*

- [ ] **RFC 8174 boilerplate:** Included verbatim in the conventions/terminology section.
- [ ] **Restricted BCP 14 set:** Only `MUST`, `MUST NOT`, `SHOULD`, `SHOULD NOT`, and `MAY` appear in authored prose. Zero `SHALL`, `SHALL NOT`, `REQUIRED`, `RECOMMENDED`, `NOT RECOMMENDED`, or `OPTIONAL` outside external quotes.
- [ ] **Rationale on `SHOULD` / `SHOULD NOT`:** Every `SHOULD` and `SHOULD NOT` states the trade-off, consequence of deviation, or backward-compatibility rationale.
- [ ] **Active actor + condition first:** Every BCP 14 sentence names the actor in active voice and places conditions first.
- [ ] **Prohibited zones clean:** Zero BCP 14 key words in procedures, abstracts, summaries, examples, diagrams, figure captions, or non-normative appendices.
- [ ] **No modal stripping:** Normative `SHOULD` and `MAY` statements were not stripped or flattened into `MUST`.
- [ ] **Logical punctuation:** Periods and commas sit outside quotation marks for literal strings.
- [ ] **Oxford comma:** Serial commas appear in all lists of three or more items.
- [ ] **Abbreviations:** Expanded on first use (and in titles); no verbed abbreviations.
- [ ] **Citations and references:** Bracketed, no-space tags (`[RFC2119]`) with matching entries in the references section.
- [ ] **Cross-references:** Use section numbers (`Section 2.1`), never page numbers.
- [ ] **Self-contained abstract:** Zero citations, section references, or BCP 14 key words in the abstract.
- [ ] **No IETF stream boilerplate:** No `Status of This Memo`, `ISSN`/`DOI`, or unnecessary `IANA Considerations`.

## 5. Optional Automated Check (`ste-lint.py`)

You can run `ste-lint.py` from `danyuchn/asd-ste100-skill` as a mechanical first pass:

```bash
python ste-lint.py path/to/doc.md
python ste-lint.py --json path/to/doc.md
```

The linter checks structural rules only. It never flags modality or hedges, so valid Tier 3 BCP 14 `SHOULD` and `MAY` requirements do not need special flags. Run it without `--disable` flags, and fix the prose instead of silencing a finding. The linter does not check contractions, so verify contractions with the manual checklist.
