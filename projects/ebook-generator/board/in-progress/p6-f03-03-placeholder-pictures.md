---
id: p6-f03-03-placeholder-pictures
title: "Make a book's pictures in one style as placeholder pictures, stored and metered"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/images, ebook-app/package.json]
depends_on: [p6-f03-02-first-version-in-library, p6-f02-07-per-book-payment]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-29T23:43:13+0530
branch: card/p6-f03-03-placeholder-pictures
created: 2026-12-29
---

# p6-f03-03-placeholder-pictures — Make a book's pictures in one style as placeholders

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`images.styleGuide(bookId, presetId)` fixes one style guide per book and `images.make(guide, request, costRef)` returns a picture for an image place through the placeholder adapter (ADR 0005), with no account, key or network. It creates `images` (generated pictures in one style guide and the preset styles, the map's core part; uploads, restyle and swaps are feature 06's later plan) and adds the image-encoding dependency to `package.json`.

## Why these dependencies

`p6-f03-02` creates `blob-store`, where pictures are stored. `p6-f02-07` is the last card before this one to edit `package.json` (after `p6-f02-01`, `-02`).

## Acceptance criteria

- [ ] AC1 — Given a book and a preset, when `styleGuide` runs twice, then one guide exists, holding the preset and the model `placeholder-1` (ADR 0005 §What a placeholder picture is, row Model id); `presets()` lists the presets `images`' own migration seeds, one marked the default, used when an order names none (known-issues-f02 m9).
- [ ] AC2 — Given a request `{placeRef, widthPx, heightPx, description, attempt, references}`, when `make` runs, then it returns an sRGB JPEG of exactly that pixel size with `standIn: true`, the `PLACEHOLDER` band, the place label, the corner mark and the preset's palette (ADR 0005 §What a placeholder picture is); the same request gives the same bytes, another attempt a visibly different picture.
- [ ] AC3 — Given a picture made, then it is stored under `images/` through `blob-store` at a new key, its asset row holds the description and the `standIn` mark, and `metering` records one image at `IMAGE_PRICE_PER_IMAGE` (default 0) against `costRef`.
- [ ] AC4 — Given the settings, when the adapter is chosen, then an unset, empty or unknown `IMAGE_PROVIDER` is refused naming the setting or the folders that exist, and `placeholder` is refused under `VERCEL_ENV=production` (ADR 0005 Decisions 3, 6); the worker wires it in `p6-f03-12`.
- [ ] AC5 — Given the test fake told to fail a chosen place on a chosen attempt, when `make` runs there, then it returns a typed failure, so generation's tests can force a picture that cannot be made (plan §Generation interface).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface | the request and `costRef` |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision, §What a placeholder picture is, §Choosing the adapter by setting | the adapter, the picture, the settings |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `images`), §Allowed calls (row `images`) | interface |
| `projects/ebook-generator/specs/features/feature-06-images.md` §Acceptance criteria (AC2, AC3) | one style guide and model per book |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0005 round 2, findings 1-2 | by the rule (`images`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f06.md` whole | by the rule (its header names `images`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium | its INDEX line names images; accounted in the plan |

Known-issues lists by the rule for `images` (re-run 2026-12-29): the three above. `package.json` is no module of the map.

## Out of scope

- Uploads, `restyle`, `checkUpload`, swaps, `deleteForBook`, `eraseUser` → feature 06's later plan and feature 01's deletion slice.
- A real image model → `p4-09` (deferred until before launch). Frame sizes: the caller's (`p6-f03-10`, from `layout.imagePlaces`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-1f155ad0: claimed.
