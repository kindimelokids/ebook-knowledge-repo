---
id: p4-a23-images-settings-adr
title: "Record IMAGE_USD_INR and sharp in an ADR that amends ADR 0005's settings, and make ADR 0009's rate trigger name both rates"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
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
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0012-image-rate-and-sharp.md:44-45 (vs :95-96) | Decision 2 says that if both settings are reset in one change, "one book's `metering.totalFor` never sums text costs at one rate and image costs at another". Consequences says "Rows already written keep their day's rate; nothing restates them". Both cannot hold for a book whose metering rows fall on both sides of a reset. The rule only ensures that **rows written after one deploy** use one rate. | A book's text is metered at 93.5 before a reset. Its pictures are made or remade (f06 AC21) after the reset to, say, 99. `totalFor` then mixes the two rates, which Decision 2 says can never happen. The effect is small (about 5% of a few rupees), but the "never" overstates what the rule guarantees. |
| 2 | Medium | adr/0012-image-rate-and-sharp.md:71, :131-132 | The alternatives do not weigh sharp's own WebAssembly package, `@img/sharp-wasm32` 0.35.6. It is already in the lockfile and installed alongside the native binary on darwin-x64. The install page lists it as supported in "multi-threaded Wasm via Workers", with "native text rendering unsupported". The pure-JS row's capability reason ("no colour-space conversion or tint") is also unsourced, though plausible. | If the first Vercel build fails E11, the revisit trigger points only to a two-package pure-JS rewrite. A same-API option that may keep the placeholder's bytes is never recorded or weighed. No failure on M1-M3. |
| 3 | Low | adr/0012-image-rate-and-sharp.md:79, :37 | E1 quotes the cost as `Math.ceil(price × rate × 100)`. The code at 097e54f `settings.ts:57` is `Math.ceil(price * rate * 100 - 1e-9)`. The claim "never understated" holds only up to the 1e-9 epsilon. | A reader checking E1 against the code finds a different formula. The effect on money is negligible. |
| 4 | Low | adr/0012-image-rate-and-sharp.md:88 (E10) | The install evidence is an offline `--ignore-scripts` install. That run would hide an install script the package needs. The ADR does not record that `sharp` 0.35.6 has no install script. I checked it: the lockfile has no `hasInstallScript`, and the package has no `scripts.install` or `postinstall`. E10 also cites only the reviewer's 0.78-1.0 s and 502 KB. The implementer measured about 2 s and 474 KB at the same size, and the ADR leaves that out. | A later upgrade card (a Constraint at :107) has nothing written down to re-check "no install script" against. The pure-JS speed comparison rests on a baseline with a conflicting measurement left out. |
| 5 | Low | board/review/p4-a23-images-settings-adr.md:71 | The Pre-flight line has no AC-to-evidence table, which `review-loop.md` §Pre-flight requires. Separately, the INDEX row for 0012 says "ADR 0005 §Settings", but the section is titled "§Choosing the adapter by setting". | The reviewer has to hunt for the evidence instead of checking it, and the section name does not match an anchor. |

Notes: ADR 0012, adr/INDEX rows 0005/0009/0012, HANDOFF accept list (0012 at line 45), ADRs 0005 and 0009, source findings, settings.ts and lockfile at 097e54f, and the map's §Allowed calls were reviewed. Amendments are worded correctly; 0005 and 0009 are unedited. The pin is exact and inside next's ^0.35.6, and sharp is imported only in draw.ts. Offline npm ci --ignore-scripts from the 097e54f lockfile: 60 packages, vips 8.18.8 loaded, JPEG encoded. E9 claims were confirmed on sharp.pixelplumbing.com/install. E11 and E12 are UNVERIFIED with triggers; nothing in M1-M3 depends on them. The trigger resets both rates for new rows. INDEX first; 133 lines.
````

- Closure: Passed round 1; Mediums 1-2 and Lows 3-5 to `architecture/known-issues-architecture-part2.md` §p4-a23-images-settings-adr round 1 (product document, no cards); no merge (knowledge-repo card).

## Handoff log

- 2026-12-30 coordinator (via the `p6-f03-03-placeholder-pictures` closer): filed from review findings 2 and 3, owner-delegated recommended option. `modules:` names the ADR file as `0012-image-rate-and-sharp.md`; if 0012 is taken when this is claimed, use the next number and edit `modules:` before the first commit.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: claimed; wrote `adr/0012-image-rate-and-sharp.md` (proposed, 133 lines), `adr/INDEX.md` rows 0005, 0009, 0012; HANDOFF's ADR accept list gains 0012. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: round 1 PASS (fresh reviewer-architecture, Opus 5.5 medium); findings 1-5 to known-issues-architecture-part2.md; closing.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 1 VERDICT: PASS
