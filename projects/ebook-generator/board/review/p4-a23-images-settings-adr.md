---
id: p4-a23-images-settings-adr
title: "Record IMAGE_USD_INR and sharp in an ADR that amends ADR 0005's settings, and make ADR 0009's rate trigger name both rates"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr, projects/ebook-generator/adr/0012-image-rate-and-sharp.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p6-f03-03-placeholder-pictures]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-30T00:42:33+0530
branch: 
created: 2026-12-30
milestone: M2
review_round: 1
review_lines: 1
---

# p4-a23-images-settings-adr — ADR 0012: `IMAGE_USD_INR` and `sharp`, amending ADR 0005 §Settings

Implementer effort: architect, Opus high. Reviewer: reviewer-architecture, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-03-placeholder-pictures` round 1 (PASS, 2026-12-30), findings 2 and 3, verbatim on its card (§Review). Coordinator
decision 2026-12-30 (owner-delegated, recommended option): confirm the setting and the dependency, and record them in **a new ADR** that amends ADR 0005's
settings table the way ADR 0009 amended ADR 0004's. No accepted ADR is edited: this one amends, and says so.

Finding 2 (Medium) — `src/modules/images/settings.ts:9-11, 54` — "`IMAGE_USD_INR` (default 93.5) is a setting that no ADR names. ADR 0005's settings table is accepted and has no rate. ADR 0009 keeps `AI_USD_INR` inside `ai-text`. Confirm the setting; do not drop it. Record it with a new ADR that amends ADR 0005's settings table, the way ADR 0009 amended ADR 0004's. Have ADR 0009's "rate moves more than 5%" trigger name both rates." Concrete failure: "When the rate is reset under ADR 0009's revisit trigger, only `AI_USD_INR` is named. Image costs stay at 93.5 while text costs move, so one book's cost total (`metering.totalFor`) mixes two rates. It has no effect at the default price of 0."

Finding 3 (Medium) — `package.json:22` — "`sharp` 0.35.6 becomes a direct dependency, but no ADR names it. ADR 0005 only cites it in Evidence E11, and the plan says "the image-encoding dependency" without naming a package. This breaks the checklist rule "No new dependency without an ADR". It can go in the same ADR as finding 2." Concrete failure: "No failure scenario identified. The pin itself is correct (see Notes)."

## Acceptance criteria

- [x] AC1 — A new ADR, `adr/0012-image-rate-and-sharp.md` (the next free number; rename the file in `modules:` if it is taken), from `factory/templates/adr.md`, states that it amends ADR 0005 §Choosing the adapter by setting by adding a row `IMAGE_USD_INR` (rupees per US dollar, used only to turn `IMAGE_PRICE_PER_IMAGE` into the paise `metering.record` stores; a number above zero, anything else stops start-up naming the setting; default 93.5, with the source and date ADR 0009 E5 gives), and that ADR 0005 stays accepted.
- [x] AC2 — It records why `images` has its own rate: ADR 0009 allows `AI_USD_INR` to be read only inside `ai-text`, and `images` may not call `ai-text` (module map §Allowed calls); with the alternatives weighed and rejected, each with what would change the choice (at least: `images` reads `AI_USD_INR`; the price set in paise; one shared rate in `metering`).
- [x] AC3 — It records `sharp` 0.35.6 as a direct dependency of `images`, pinned exactly: what it does here (the placeholder's drawing and JPEG encoding, ADR 0005 E11; later the normalising step and `restyle`), its licence, that it ships prebuilt binaries per platform and what that means for the Vercel build, and the alternatives rejected.
- [x] AC4 — It makes ADR 0009's revisit trigger "the ECB rate moves more than 5% from 93.5" name both rates: this ADR's trigger says that resetting `AI_USD_INR` also resets `IMAGE_USD_INR`, in the cost model and in both ADRs' records, so one book's cost total never mixes two rates. ADR 0009 is not edited; `adr/INDEX.md` row 0009 says "trigger amended by 0012".
- [x] AC5 — `adr/INDEX.md` has the 0012 row (read-it-when, status `proposed`, line count) and ADR 0005's row says "settings amended by 0012"; the ADR opens with its priority-sorted INDEX and is 300 lines or fewer.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md`, `factory/templates/adr.md` | role, template |
| `projects/ebook-generator/adr/0005-image-ai.md` §Choosing the adapter by setting, E11 | the table to amend |
| `projects/ebook-generator/adr/0009-text-ai-schema-mode-and-rupee-rate.md` | the model amendment, its rate row and Revisit when |
| `projects/ebook-generator/board/*/p6-f03-03-placeholder-pictures.md` §Review round 1 | findings 2 and 3 |
| `ebook-app` `src/modules/images/settings.ts`, `package.json` | what was built |
| `projects/ebook-generator/architecture/module-map.md` §Allowed calls (rows `images`, `ai-text`) | why the rate is separate |
| `projects/ebook-generator/adr/INDEX.md` | rows to add and amend |

## Out of scope

- The module map's `images` row and the plan's `images.make` row: `architecture/known-issues-architecture-part2.md` §p6-f03-03-placeholder-pictures round 1, finding 1.
- Findings 4-7 of the code review: the card `p6-f03-03-placeholder-pictures.m1-gathered`.
- Editing ADR 0005 or ADR 0009.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-30, 1 item fixed (follow-up card name `p4-07` made exact: `p4-07-vercel-pdf`). "One decision per ADR": the ADR holds two linked records as the card and finding 3 ask, and says superseding either restates the other. No prototype: the measurements are the reviewer's committed trial-merge numbers (E10); the Vercel build is `UNVERIFIED` (E11) with a trigger.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-30 coordinator (via the `p6-f03-03-placeholder-pictures` closer): filed from review findings 2 and 3, owner-delegated recommended option. `modules:` names the ADR file as `0012-image-rate-and-sharp.md`; if 0012 is taken when this is claimed, use the next number and edit `modules:` before the first commit.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed; wrote `adr/0012-image-rate-and-sharp.md` (proposed, 133 lines), `adr/INDEX.md` rows 0005, 0009, 0012; HANDOFF's ADR accept list gains 0012. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). 
