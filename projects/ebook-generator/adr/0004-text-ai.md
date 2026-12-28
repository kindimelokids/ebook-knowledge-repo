---
id: 0004
title: Route every text-AI purpose and tier to DeepSeek deepseek-flash for local use, chosen by setting behind the ai-text port; no paying tier runs on a model until it clears this ADR's release bar (the validator's F4 checks, N6, N7)
status: accepted
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-dedd060d (author), amit (accepts or rejects at the Phase 4 gate)
modules: [ai-text]   # also constrains app (reads the settings), metering (cost per call), writer and validator (what they send)
supersedes:
---

# ADR-0004 — Route every text-AI purpose and tier to DeepSeek `deepseek-flash` for local use, chosen by setting behind the `ai-text` port; no paying tier runs on a model until it clears this ADR's release bar (the validator's F4 checks, N6, N7)

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [Each tier, measured](#each-tier-measured) — cost per book and quality from `p4-08`, against N1 and ₹20
3. [The release bar, and what must change to clear it](#the-release-bar-and-what-must-change-to-clear-it) — before any paying tier
4. [Settings](#settings) — when running locally or switching provider
5. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
6. [Consequences](#consequences) — costs, constraints, follow-ups, risks for the gate packet
7. [Context](#context) — the forces
8. [Evidence](#evidence) — every fact, with its source and date
9. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: "local first", DeepSeek as the text AI for now with any provider by setting, and other models measured
when keys exist are the owner's (2026-12-28, `board/HANDOFF.md` §Decisions, E1). The `ai-text` module and its port are
the module map's (E2). The release bar is the author's: its thresholds (90% at the first judge
call, 98% after one retry) are `p4-08`'s, committed before its run (E3); its checks are the product validator's, F4
with N6 and N7 (E16), **not** `p4-08`'s rubric ([The release bar](#the-release-bar-and-what-must-change-to-clear-it)). **It and every other choice
not attributed above are the author's**, owner-delegated 2026-12-28: recommended option, for the owner's bulk review at the `p4-12` gate.
`E<n>`: [Evidence](#evidence). Figures follow `prototypes/ai-cost/known-issues-ai-cost.md` (corrected counts only).

## Decision

1. **The routing table, now.** `ai-text`'s routing table (module map: purpose × tier → model, E2) sends **every purpose**
   (outline, write, rewrite, judge, topic check) **in every tier** (Basic, Standard, Premium) to DeepSeek
   `deepseek-flash`, thinking off, JSON output. This is for local development and test books only, provisional (E1).
2. **Two adapters inside `ai-text`, nothing outside it.** An OpenAI-format adapter (DeepSeek, OpenAI and the many APIs
   that copy it) and an Anthropic-format adapter, as the demo has (E4). Vendor request and response types, keys, base
   URLs and model names live only in `src/modules/ai-text/adapters/`. Callers see the port's `complete({purpose, tier,
   prompt, schema, costRef}) → {json, usage}` and nothing else; `usage` is vendor-neutral: input (cache hit, cache
   miss), output, reasoning, and the model id the provider reports it served, where it reports one.
3. **Chosen by setting.** One row of settings per purpose and tier may name another provider, model, thinking mode and
   price ([Settings](#settings)); changing a tier's model is a settings change, never a code change (the boundary
   test: "the text model used by Basic" touches `ai-text` only, E2).
4. **The schema rides the port.** `complete` takes the JSON Schema the answer must meet; the adapter uses the
   provider's strongest schema mode it has (for DeepSeek, strict tool calls, beta, E5) or JSON mode plus a parse, and
   returns either valid JSON matching the schema or a typed `invalid-answer` failure with the raw text kept for the
   caller's retry. Callers never learn which mode ran.
5. **No paying tier on any model until it clears the release bar** below, measured for that tier. `deepseek-flash` as
   prompted in `p4-08` does not clear it: it misses even `p4-08`'s looser rubric (67–71% against 90% and 98%, E6), and
   was never scored against N6's ≥ 4 for simplicity. A tier's production model is recorded then,
   in a new ADR that leaves this one standing as the local default.
6. **The judge must be able to differ from the writer.** The routing table keeps `judge` a purpose of its own. Locally
   it is the same model (only one key exists); for a paying tier the judge is a different model from the writer
   (KICKOFF: an "independent LLM judge", E7), part of the bar.

## Each tier, measured

`p4-08`, 2026-12-28, `deepseek-flash` thinking off, writing and judging; ₹ at the **peak** price (E8) and ₹93.50 = $1
(E9). Off-peak is half, but orders arrive at any hour and N2 gives 30 minutes, so peak is the planning price (author).

| Tier (pages) | Books measured | Text ₹ per book, peak | Off-peak | Full pass on `p4-08`'s rubric (not the bar), first call / after retry, of planned chapters | Against the price points |
|---|---|---|---|---|---|
| Basic (50) | 8: 4 types × en, hi | ₹0.58–11.35, mean ₹5.79 (en mean ₹4.13, hi ₹7.45) | ₹0.29–5.67 | **69% / 71%** (40 / 41 of 58) | ₹20 price: text fits for all 8. N1 ≤ ₹10 for text, images and rendering: over on text alone at peak for 2 of 8 (hi course ₹11.13, hi case ₹11.35); 3 of 8 if missing chapters were written (₹15.34, ₹12.98, ₹12.97) |
| Standard (between 50 and 300) | none: its maximum length is not set (SPEC §Left to Phase 4, E10) | — | — | — | No price point set |
| Premium (300) | 6: 4 en, hi course and picture book | en ₹3.35–50.82 (mean ₹28.77); hi course ₹62.00, picture book ₹6.01; hi case ≈ ₹73 and how-to ≈ ₹39 `UNVERIFIED` (projected, not run) | half | **67% / 69%** (186 / 191 of 277) | "Higher tiers cost more" (E11); no number yet |

**Quality.** Against `p4-08`'s own rubric (every criterion ≥ 3, mean ≥ 3.5, E3) the measured shortfall is format and
length: of chapters that passed the code checks, that judge passed 98% (Basic) and 97% (Premium) at the first call,
mean scores 4.14–4.59 of 5 (E6). **That rubric is looser than the product's validator** (N6: simplicity ≥ 4 per
chapter; F4 also judges repetition and topic fit and finds sensitive content, N7; E16), and `p4-08` kept only each
chapter's mean score, not its scores per criterion. So whether `deepseek-flash` meets N6, or F4's other checks, is
**unknown**: the writing is not shown to be good enough, only not shown to fail. 103 of 335 planned chapters
failed the code checks: 73 kept although still failing (71 for length), and 30 missing. Of the 22 missing Premium ones,
only **6 never gave valid JSON**; 16 gave valid answers that failed the checks and were discarded by the prototype's
retry rule (E6). Retries were 16–62% of each book's cost.

**N1 for Basic, with images.** N1 counts images and rendering too. Ten of the cheapest images cost ₹6.5 (research
C5.4, at ₹92.31, E12); rendering is near zero (`p4-04`: $0.0004–0.0045 per 1,000 pages, `UNVERIFIED` off this Mac, E13).
So Basic's text budget is about ₹3.5 if a Basic book carries ten images (its image count is still open, E10). At peak
only the picture books (₹0.58, ₹1.17) fit that today; at off-peak 5 of 8 do (all but hi course, hi case, en case). This is arithmetic, `UNVERIFIED` until
`p4-11` (cost model) fixes the image count.

**Time (N2, 30 minutes).** With 12 calls at a time shared by a stage's books, every 300-page book finished writing and
judging within 7 minutes (case Premium English 5.2, how-to 6.7, longest call 39 s), every 50-page one within 3 (E6).

## The release bar, and what must change to clear it

**The bar** (the thresholds from E3, the checks from the SPEC, E16): for one tier and one model, on at least that tier's
`p4-08` book set (4 types × en, hi), counting every planned chapter, a chapter **passes** only if it passes what the
product's validator (F4) will apply at run time: the free checks (schema, counts, length, readability, answers) and the
AI judge on every F4 criterion, **simplicity ≥ 4 out of 5 at the reader level (N6)**, accuracy, repetition and topic
fit, each scored and kept per criterion. ≥ 90% must pass at the first judge call and ≥ 98% after one retry. Also:
the judge's sensitive-content finding is right on a labelled sample with N7's cases (an unticked medical topic, an
unflagged topic with a medical chapter), 100%; the judge is a different model from the writer (Decision 6); text
cost within that tier's budget from `p4-11` (for Basic, N1 less images and rendering). `p4-08`'s rubric (≥ 3 each,
mean ≥ 3.5) is **not** the bar: it was a first proxy, and no model is cleared on it. Each change below is what the measurements point to; none is tested. Costs at today's prices.

| # | Change | Module | Why, from `p4-08` | What settles it, and its cost |
|---|---|---|---|---|
| B1 | Schema-enforced output: DeepSeek strict tool calls (beta), or each provider's equivalent; the book schema's `oneOf` written as `anyOf`, all keys required, as strict mode demands (E5) | `ai-text` adapter | 94 Premium answers were not valid JSON although DeepSeek's JSON mode promises valid JSON (E5, E6) | Rerun the 8 Basic books: ≈ $0.25 billed off-peak (`p4-08` Basic stage $0.2477, E6). Deferred: no paid calls now |
| B2 | Keep the best valid answer, not only the last; retry with the check's own message | `writer` | 16 of 22 missing Premium chapters had a valid answer discarded (E6) | Same rerun as B1; no extra cost |
| B3 | Length control: ask per section or per case, count words in code, trim or extend the one part that misses | `writer`, `generation` | Case and how-to books ran 34–76% over the words asked; 249 of 269 failed Premium checks were for length (E6) | Same rerun; counts already logged |
| B4 | Smaller units for case books: one call per case, not six | `writer` | The nested `parts` (7 arrays of blocks) produced most bracket errors: 64 of the 94 invalid answers were the case book's (E6) | Same rerun |
| B5 | An independent judge: a second model family for `judge` | `ai-text` routing | KICKOFF needs it (E7); the same-model judge passed 97–98% | Needs a second provider's key (owner). Judging the 305 `p4-08` chapters again costs about their judge share, ≈ 6–36% of a book's cost on that model's prices `UNVERIFIED` |
| B6 | Other models per tier (Claude, OpenAI, Gemini) on the same book set | `ai-text` settings | Only DeepSeek measured (E1) | Owner's keys. Price × `p4-08`'s measured tokens (1.78 M output, 1.11 M input for 14 books): Haiku 5.5 ≈ $1.0, Sonnet 5.5 ≈ $20 at list price `UNVERIFIED` (Claude counts ~30% more tokens per character, E14) |
| B7 | Human blind scoring of chapters from the candidate models | — | Research row 21; the AI judge is no substitute | People's time, no API cost |
| B9 | Score per F4 criterion, N6's threshold, and N7's labelled sample in every bar run | `validator` judge prompt, the run's records | `p4-08` recorded only mean scores against a ≥ 3 rubric (E3, E6) | Part of the B1 rerun: no extra calls, a longer judge answer (judge answers were 54,173 of 1,859,360 output tokens, 2.9%, `calls.csv`) |
| B8 | Hindi word counts at Hindi's words per page | `writer` targets | `p4-08` asked Hindi books for English words per page; `p4-03` measured 590 against 492 (E15), so Hindi costs are likely ~20% low `UNVERIFIED` | Arithmetic once `layout` fixes Hindi's figures |

Thinking stays off by default: on one chapter, thinking on scored 5.0 against 4.8 in English and, for `deepseek-v4-pro`,
raised Hindi from 4.6 to 4.8, but one chapter cannot separate them, and it cost 1.29× to 6.37× within one language (E6).
A setting may turn it on per purpose when a measured run shows the gain.

## Settings

The demo's shape (E4): read by `app` from `ebook-app/.env.local` or the shell (the shell wins); `ai-text` sees only the
resolved routing table.

| Setting | Meaning | Default |
|---|---|---|
| `AI_PROVIDER` | `deepseek`, `anthropic`, `openai`, or any name for an OpenAI-format API | `deepseek` |
| `<NAME>_API_KEY` or `AI_API_KEY` | the key; never logged, printed or committed | none: start-up stops naming the setting to add |
| `AI_MODEL`, `AI_BASE_URL`, `AI_FORMAT`, `AI_THINKING` | model, address, `openai` or `anthropic`, on or off | the provider's preset: `deepseek-flash`, `https://api.deepseek.com`, `openai`, off |
| `AI_PRICE_INPUT`, `AI_PRICE_CACHED`, `AI_PRICE_OUTPUT` | USD per million tokens, for metering | the preset's list price with its source URL; unknown → cost shown as unknown |
| `AI_<PURPOSE>_<TIER>_*` | the same keys for one row, e.g. `AI_JUDGE_PREMIUM_MODEL` | the global value |

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Claude Sonnet 5.5 as the local default (the demo's other preset) | The owner has no Anthropic API budget (E1). List output price $10 against DeepSeek's $1.20 per million (E8, E14): ~8× for the same tokens, more since Claude counts more tokens per character | The owner adds a key with a cap; B6 shows it clears the bar where `deepseek-flash` does not |
| `deepseek-v4-pro`, or thinking on, for Premium now | No measured quality gain on `p4-08`'s rubric (one chapter, 4.6–5.0 against 4.8; N6 not scored) at 1.29×–6.37× the cost; the failures are format and length, which a larger model or thinking does not address by itself (pro, thinking off, still needed a code retry in Hindi) (E6) | A measured run where it clears the bar and `deepseek-flash` with B1–B4 does not |
| An open-weight model on this Mac (no account at all) | This Mac is an Intel i7-8850H with 16 GB (E13); speed and quality of a local model on it are unmeasured and N2 is 30 minutes. Installing and serving one is new work for a provisional choice | A measured local run that meets N2 and the bar; or the owner wants no outside text service at all |
| Call a vendor SDK from `writer` and `validator` directly, no port | Puts vendor types in core modules (module map rule, E2) and makes a model change touch several modules, failing the boundary test | None: the port costs one module |
| Decide DeepSeek as the production model for every tier now | It fails even `p4-08`'s looser rubric (E6) and was never scored against N6 (E16); its judge is not independent (E7); its terms for users' content are not researched (`UNVERIFIED`) | B1–B5 pass on DeepSeek, and its terms are checked |
| Decide nothing until other keys exist | Blocks the owner's "end to end on this Mac" (E1); the port and settings are needed whatever the model | — |

## Consequences

**Accepted costs**
- Local and test books are written by a model that misses the release bar: about 3 in 10 chapters fail a code check
  as prompted in `p4-08`. Phase 6 builds B1–B4 into `ai-text` and `writer` from the start, so local books exercise them.
- The judge is the writer's own model locally; its scores are labelled same-model in the report until B5.
- A provider swap still needs a measured run of the book set (B6), about $1–20 per provider at list prices `UNVERIFIED`.

**Constraints this imposes**
- No module but `ai-text` names a provider, model or vendor type; no caller branches on provider or schema mode.
- `usage` carries the model id the provider served: DeepSeek serves `deepseek-flash` from whatever model it currently
  maps to (now V4.1-Flash-1214, E8), so metering and the validator report can tell a silent model change.
- Every call's tokens and cost reach `metering` through `costRef`, at the row's price, as `p4-08` recorded them.
- `catalog` may not open a paying tier whose routing row has not cleared the bar (Decision 5).
- ADR 0005 Decision 7 sends the judge's image checks through `ai-text`: the `judge` row must name a vision-capable
  model; DeepSeek's page lists vision for `deepseek-flash` (E8), so the local routing meets it.

**Follow-ups**
- `p4-11` (cost model): use [Each tier, measured](#each-tier-measured) at peak, with B8's Hindi correction and the image count.
- B1–B4 measurement: a new prototype card (≈ $0.25), not yet carded; run when the owner allows new spend.
- B5, B6: when the owner adds keys (deferred by the owner, E1). B7: before launch, with N8's people.
- The gate packet (`p4-12`): this ADR is provisional for local use; R3 stays open for paying tiers.

## Context

- **Owner, 2026-12-28** (E1): local first; DeepSeek for now, any provider by setting; other models when keys exist.
- **NFRs:** N1 (Basic ≤ ₹10 to make, sells at ≈ ₹20), N2 (≤ 30 minutes per book), KICKOFF's two-layer validator with an
  independent LLM judge (E7). C8: prices from measured costs.
- **Measured:** `p4-08` wrote 14 books with the judge and retries, 1,028 calls, $1.33 billed (E6). It is the only text
  measurement; research C5's per-book figures were arithmetic on a sample paragraph (E12).
- **Module map:** `ai-text` (rank 2) holds the text-AI port and the routing table; `writer`, `validator` and
  `content-policy` call it (E2).

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Local first; DeepSeek for now, any provider by setting; other models when the owner adds keys; no Anthropic API budget | `board/HANDOFF.md` §Decisions, rows 2026-12-28 | 2026-12-28 |
| E2 | `ai-text`: one responsibility, `complete(...) → {json, usage}`, routing table purpose × tier → model; boundary test row "the text model used by Basic"; vendor types stay in adapters | `architecture/module-map.md` rows `ai-text`, §Ports, §Boundary test | 2026-12-29 |
| E3 | `p4-08`'s thresholds (90% first call, 98% after one retry) and its rubric (each criterion ≥ 3, mean ≥ 3.5: a first proxy, not this ADR's bar), committed before the run | app `card/p4-08-ai-cost` `d562c15` `prototypes/ai-cost/QUESTION.md` | 2026-12-28 |
| E4 | The demo's provider settings and adapters (OpenAI format, Anthropic format) | `ebook-app/demo/src/ai-config.js`, `openai-client.js`, app `master` `9260ef4` | 2026-12-28 |
| E5 | DeepSeek JSON Output "to ensure the model outputs valid JSON strings" (vendor promise); strict mode (Beta) for tool calls: base URL `/beta`, `strict: true`, types object, string, number, integer, boolean, array, enum, anyOf; all properties required, `additionalProperties: false`; `minLength`/`maxLength` unsupported | https://api-docs.deepseek.com/guides/json_mode · https://api-docs.deepseek.com/guides/tool_calls | 2026-12-29 |
| E6 | Every `p4-08` figure here: ₹ per book, pass rates, missing 6 / 16 split, 249 of 269 failed checks for length, retry share, comparison scores and ratios, wall times, tokens | `prototypes/ai-cost/README.md` (as corrected by `p4-08-ai-cost.m1-gathered`), `calls.csv`, `units-codeok.csv`, `known-issues-ai-cost.md` | 2026-12-28 |
| E7 | Validator: programmatic checks plus an "independent LLM judge" | `KICKOFF.md` §3, Content validator row | 2026-12-19 |
| E8 | DeepSeek prices, peak per million: flash $0.006 hit, $0.30 miss, $1.20 out; v4-pro $0.044, $1.32, $3.96; off-peak half; `deepseek-flash` now served by DeepSeek-V4.1-Flash-1214 | https://api-docs.deepseek.com/quick_start/pricing | 2026-12-28 |
| E9 | ₹93.50 = $1 (ECB) | https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR | 2026-12-28 |
| E10 | Open: Standard's maximum length; image counts per tier | `specs/SPEC.md` §Left to Phase 4 (AI models per tier, image counts per tier, Standard's maximum length) | 2026-12-23 |
| E11 | "Basic ≈ ₹20/book, higher tiers cost more"; N1 ≤ ₹10 to make a 50-page Basic book | `KICKOFF.md` §3 Pricing; `specs/SPEC.md` N1, C8 | 2026-12-22 |
| E12 | Ten cheapest images ₹6.5 (Recraft V4.1 Flash V2); C5 text figures are arithmetic, `UNVERIFIED` | `research/ai-cost.md` C5.4, C5.1–C5.3 (verified in `verification-ai-cost.md`) | 2026-12-21 |
| E13 | Render cost per 1,000 pages $0.0004–0.0045, `UNVERIFIED` off this Mac; this Mac: Intel i7-8850H, 16 GB | `prototypes/renderer-bench/README.md` §Answers, `machine.json` | 2026-12-25 |
| E14 | Claude Sonnet 5.5 $2 / $10, Haiku 5.5 $0.10 / $0.50 per million; current Claude models make ~30% more tokens for the same text | `research/ai-cost.md` C1.1, C3.2 | 2026-12-19 |
| E16 | N6: each chapter ≥ 4 of 5 for simplicity at the reader level, by the AI judge (F4); N7: 100% of sensitive cases carry the disclaimer, checked in Phase 7 on an unticked medical topic and an unflagged topic with a medical chapter; F4: free checks then the AI judge on accuracy, simplicity, repetition, topic fit and sensitive content | `specs/SPEC.md` §Non-functional requirements N6, N7; §Core flows F4 | 2026-12-23 |
| E15 | Words per page: 492 English, 590 Hindi in the same workbook column | `prototypes/page-fit/README.md` row 1 | 2026-12-26 |

## Revisit when

- The owner adds another provider's key (B5, B6): measure it on the book set, then write the tier's production ADR.
- A rerun with B1–B4 and B9 on `deepseek-flash` clears the bar, or still misses it: decide whether DeepSeek can carry Basic.
- DeepSeek changes the model behind `deepseek-flash` (the `usage` model id changes), its prices, or retires the name.
- `p4-11` sets Basic's image count, making the text budget a number (today ≈ ₹3.5 `UNVERIFIED`).
- Before any paying tier opens, at the latest at the Phase 7 launch check.
