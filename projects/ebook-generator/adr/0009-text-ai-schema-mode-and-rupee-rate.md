---
id: 0009
title: ADR 0004's settings table gains AI_SCHEMA_MODE (json by default, strict by setting) and AI_USD_INR (₹93.50 = $1 by default), the rate that turns a call's dollar cost into the paise metering records
status: proposed
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-29c28627 (architect, `p6-f02-map-sync`, author), amit (accepts or rejects at the next gate)
modules: [ai-text]   # also constrains metering (the paise it records) and app (reads the settings)
supersedes:          # none: amends ADR 0004 §Settings and the default of its Decision 4; ADR 0004 stays accepted
---

# ADR-0009 — ADR 0004's settings gain `AI_SCHEMA_MODE` and `AI_USD_INR`

## INDEX
1. [Decision](#decision) — the two settings, their values and defaults, and what they amend
2. [Alternatives rejected](#alternatives-rejected) — for each setting, with what would change our mind
3. [Evidence](#evidence) — every figure, with its source and date
4. [Consequences](#consequences) — costs, constraints, follow-ups
5. [Context](#context) — why the settings exist at all
6. [Revisit when](#revisit-when) — the triggers that reopen this

`E<n>`: [Evidence](#evidence). Both settings were built by `p6-f02-02-topic-check` (E1) before any ADR named them; its
round-1 review, finding 5, asked for this record. Every choice here is the author's, owner-delegated: recommended option,
for the owner's bulk review at the next gate.

## Decision

This ADR **amends ADR 0004 §Settings** by adding two rows, and amends the default in ADR 0004 Decision 4. ADR 0004 stays
accepted and unedited; read its table with these two rows added:

| Setting | Meaning | Default |
|---|---|---|
| `AI_SCHEMA_MODE` (and `AI_<PURPOSE>_<TIER>_SCHEMA_MODE` for one row) | `json`: the schema goes in the prompt and the provider's JSON mode is asked for; `strict`: a strict tool call carrying the part of the schema strict mode accepts (DeepSeek's at its `/beta` address). Any other value stops start-up, naming the setting | `json` |
| `AI_USD_INR` | rupees per US dollar, used only to turn a call's dollar cost (the token prices of `AI_PRICE_*`) into the paise `metering.record` stores. A number more than zero; anything else stops start-up, naming the setting | `93.5` (₹93.50 = $1, E5) |

1. **Either mode, the same contract.** Whatever the mode, `ai-text` checks every answer against the **full** schema the
   caller gave, and returns valid JSON or the typed `invalid-answer` failure, metered first (ADR 0004 Decision 4). The
   mode changes only what is sent; callers never learn which ran.
2. **Decision 4's default changes.** ADR 0004 Decision 4 says the adapter uses "the provider's strongest schema mode it
   has (for DeepSeek, strict tool calls, beta)". The default is now `json`; `strict` is chosen per row by setting.
3. **The rate is a metering figure, never a price.** No price a user is charged is worked out with it: prices are
   `catalog`'s dated rows in ₹ and $ (map rule 5). A call's cost is rounded **up** to whole paise (E1), so a total is
   never understated.

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| `strict` by default, as ADR 0004 Decision 4 reads | Strict mode is Beta, at a separate `/beta` address (E2). It refuses schemas that use `minLength`, `maxLength`, `minItems` or `maxItems`, and the book schema uses `minItems` 29 times and `maxItems` 16 times (E3), so the adapter must strip them and the local check carries them anyway. Every measured run (`p4-08`) used JSON output (E4); strict mode's quality and cost are unmeasured, `UNVERIFIED`. A strict answer given as text instead of the tool call fails before it is metered (E6) | Strict mode leaves Beta, or a measured run on the book set shows fewer `invalid-answer` retries, at no worse quality, than `json` |
| No schema-mode setting: `json` only | Strict mode is the stronger guarantee where a provider supports it (E2); taking it away would need code to try it later, and a measured trial needs it as a setting | Every provider in use has no strict mode, so the setting has nothing to choose |
| Pick the mode per call, from the schema (strict when every keyword is one strict mode accepts) | Two paths chosen silently, so editing a schema could switch a purpose to a Beta path nobody measured; and the full local check is needed either way | Strict mode accepts every keyword the app's schemas use |
| Fetch the live rate (daily or per call) from the same ECB source | A network call on the metering path: a failure there would either lose a cost row or fail a paid call, and the same book's costs would move with the day. The cost model and ADR 0004's figures all use one rate (E5) | The owner wants costs restated at each day's rate; then store the dollar cost and the rate beside it |
| Record the dollar cost and convert when reading | `metering` keeps paise and `totalFor` answers `{minor, currency: 'INR'}` (module map `metering` row); N1 is a rupee limit (E7). A second currency column would push the conversion, and its rate, into every report | A provider bills in rupees, or the owner wants reports in dollars |
| Enter the token prices in rupees (`AI_PRICE_*` in ₹) | The providers publish dollar prices (E8); hand-converted settings would drift from the source each time it changes, with no record of the rate used | A provider publishes its token prices in rupees |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Built: `AI_SCHEMA_MODE` `json` or `strict`, default `json`, per row through the `AI_<PURPOSE>_<TIER>_` prefix (`settings.ts:54`); `AI_USD_INR` default 93.5 with its source comment (`settings.ts:14-15, 81`); cost rounded up to whole paise per call (`index.ts:29`) | `ebook-app` main `14e521c`, `src/modules/ai-text/` | 2026-12-29 |
| E2 | DeepSeek strict mode is "Beta", at `https://api.deepseek.com/beta`; every object's properties all `required`, `additionalProperties: false`; `minLength`, `maxLength`, `minItems`, `maxItems` unsupported; a schema with an unsupported part gets an error | https://api-docs.deepseek.com/guides/tool_calls (as ADR 0004 E5) | 2026-12-29 |
| E3 | `minItems` 29, `maxItems` 16, `minLength` 1, `$ref` 84, `oneOf` 5, `pattern` 3 occurrences | `architecture/book-schema.json`, counted with `grep -o` | 2026-12-29 |
| E4 | `p4-08` ran `deepseek-flash` with "JSON output", thinking off | ADR 0004 Decision 1 and E6 | 2026-12-28 |
| E5 | ₹93.50 = $1 (ECB, via Frankfurter); the same rate the cost model uses for every $ figure; read again 2026-12-29, still 93.5, dated 2026-12-28 | ADR 0004 E9; `architecture/cost-model.md` I16; https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR | 2026-12-28 |
| E6 | Strict mode: an answer in `content` with no tool call throws `invalid-answer` before `record` runs, so a paid call is not metered | `p6-f02-02-topic-check` round 1, finding 1 (Medium; carried by `p6-f02-02-topic-check.m1-gathered`) | 2026-12-29 |
| E7 | N1: a 50-page Basic book costs ≤ ₹10 to make | `specs/SPEC.md` N1 (ADR 0004 E11) | 2026-12-22 |
| E8 | DeepSeek's prices are published in USD per million tokens | https://api-docs.deepseek.com/quick_start/pricing (ADR 0004 E8) | 2026-12-28 |

## Consequences

**Accepted costs**
- A cost row is only as right as the rate: every 1% the rupee moves from 93.5 moves every recorded text cost by 1%.
  Rows already written keep the rate of their day; nothing restates them.
- Rounding up overstates a book's total by under 1 paisa a call (40 calls: under ₹0.40).

**Constraints this imposes**
- `ai-text` checks the full schema locally in both modes; no caller may rely on the provider's schema mode.
- `AI_USD_INR` is never read outside `ai-text`, and never for a price.
- These two rows are one amendment of one table: superseding either means a new ADR that restates the other.

**Follow-ups**
- `p6-f02-02-topic-check.m1-gathered` (findings 1, 2, 7): meter an answer before any adapter failure; check the
  keywords strict mode drops; refuse `AI_USD_INR` = 0 with its own message (this ADR: "more than zero").
- The module map's `ai-text` row and `adr/INDEX.md` point here (`p6-f02-map-sync`).

## Context

ADR 0004 put the provider, model, thinking and token prices in settings, so a tier's model changes without code. Two
things it left implicit had to be decided when the port was built: which schema mode the OpenAI-format adapter asks for,
and how a dollar price becomes the paise `metering` keeps (module map `metering` row; A7). Both were built as settings
(E1), defaulting to what was measured or already in use (E4, E5).

## Revisit when

- DeepSeek's strict mode leaves Beta or accepts `minItems`/`maxItems`, or the owner adds a provider with its own strict
  mode: measure `strict` on the book set and decide the default again.
- The ECB rate moves more than 5% from 93.5 (below 88.8 or above 98.2), or before the launch check of N1, at the latest
  at Phase 7: set the rate again, with its source and date, in the cost model and here.
- A provider bills in rupees.
