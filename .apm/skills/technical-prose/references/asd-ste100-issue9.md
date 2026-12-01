# ASD-STE100 Issue 9 (2025-01-15) Reference

This reference defines the Simplified Technical English (STE) prose rules for **Tier 2 (Strict STE)** and the prose baseline for **Tier 3 (Strict STE + BCP 14 + RFC 7322)**.

## 1. Vocabulary and Terminology

- **One word, one meaning, one part of speech:** Use each approved word only in its approved grammatical category and meaning. Do not rotate synonyms for stylistic variety (for example, do not alternate among `start`, `initiate`, `launch`, and `commence`).
- **Technical nouns (TN) and technical verbs (TV):** Define domain-specific terms once and use them consistently across the document (for example, `container`, `webhook`, `lint`, `serialize`).
- **American English:** Standardize spelling on American English (`color`, `behavior`, `initialize`, `canceled`). Never mix regional spelling variants into engineering artifacts.

### Common Unapproved-to-Approved Substitutions

| Avoid (Unapproved / Filler) | Use Instead (STE) |
| --- | --- |
| utilize, leverage, employ | use |
| commence, initiate | start |
| terminate | stop, end |
| assist, facilitate | help |
| ensure, ascertain | make sure |
| prior to | before |
| subsequent to | after |
| in order to | to |
| due to the fact that | because |
| verify whether | check if |
| perform a restart of | restart |
| carry out an analysis of | analyze |
| provide support for | support |
| seamless, robust, intuitive, powerful | *(delete or state the measurable property)* |

## 2. Sentence and Paragraph Ceilings

| Unit | Ceiling | Notes |
| --- | --- | --- |
| Procedural sentence | ≤ 20 words | One instruction per sentence. Split multi-step actions into separate numbered steps. |
| Descriptive sentence | ≤ 25 words | Split long explanations into two short sentences or a vertical list. |
| Paragraph | ≤ 6 sentences | Start a new paragraph for each new topic or condition group. |
| Noun cluster | ≤ 3 consecutive nouns | Exception: an established technical noun (for example, `Transport Layer Security handshake`). Rewrite longer stacks with prepositions (`the timeout for the database connection pool`). |

## 3. Grammar, Mood, and Voice

- **Procedures use imperative mood:** Start procedural steps with a base-form action verb (`Run the migration script.`, `Set the timeout to 30 seconds.`).
- **Descriptions use active voice:** Name the actor that performs the action (`The proxy forwards the request.`, not `The request is forwarded.`). Use passive voice only when the actor is genuinely unknown or irrelevant to the system behavior.
- **Conditions before actions:** Place `If` or `When` clauses at the start of the sentence so the reader evaluates the condition before acting (`If the check fails, stop the deployment.`, not `Stop the deployment if the check fails.`).
- **Simple tenses only:** Use simple present, simple past, or simple future. Avoid progressive (`-ing`) verb forms and complex auxiliary chains (`has been running` → `runs` or `ran`). Approved non-verbs and technical nouns ending in `-ing` (such as `warning`, `setting`, `routing`, `logging`) remain allowed.

## 4. Prohibited Constructs (Tier 2 and Tier 3)

- **Zero contractions:** Write `do not`, `cannot`, `it is` instead of `don't`, `can't`, `it's`.
- **Zero idioms and metaphors:** Replace figurative phrases (`under the hood`, `out of the box`, `silver bullet`, `deep dive`) with literal descriptions.
- **Zero semicolons:** Split into two sentences or use a bulleted list.
- **Zero rhetorical questions:** State facts and headings directly (`How the cache invalidates entries` → `Cache invalidation`).
- **Zero filler and marketing adjectives:** Cut `simply`, `just`, `easily`, `basically`, `note that`, `it is worth noting`, `seamless`, `robust`, `next-generation`.

## 5. General Rules GR-7 and GR-8 (Issue 9)

- **GR-7 — Inclusive language:** Avoid gendered pronouns (`he/she`) and non-inclusive technical terms. Use plural subjects, second person (`you`), role nouns (`the operator`, `the caller`), or singular `they` when necessary. Prefer neutral terms (`primary/replica`, `allowlist/denylist`, `placeholder`).
- **GR-8 — Avoid unnecessary possessives:** Prefer `of` or noun-modifier phrasing over `'s` for inanimate objects and systems (`the configuration of the server` or `the server configuration`, not `the server's configuration`).

## 6. Modality Preservation (Rewrite Guardrail)

Shortening a sentence must never distort epistemic certainty.

- **Keep genuine confidence hedges:** If a statement reflects real uncertainty (`This query can time out under heavy write load.`), keep the hedge. Do not rewrite it as an unqualified fact (`This query times out under heavy write load.`) to save words.
- **Remove stacked hedges only:** Replace double hedges (`might possibly tend to fail`) with a single accurate qualifier (`can fail`).

## 7. Universal Exemptions

Never alter these literals to satisfy STE rules:

- Code blocks, inline code, and regexes
- CLI commands, flags, and environment variable names
- API identifiers, function names, and schema fields
- File paths, URIs, and hostnames
- Exact UI labels and verbatim error strings
- Direct quotations from external specifications or logs
