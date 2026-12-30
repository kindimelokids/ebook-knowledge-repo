---
id: p3-13-design-gate-packet.m1-round-1-mediums
title: "Gate packet: the round-1 Mediums and Lows"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/compare.md]
depends_on: [p3-13-design-gate-packet]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T15:13:34+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-13-design-gate-packet.m1-round-1-mediums — Gate packet: the round-1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p3-13-design-gate-packet` round 1 had 3 Medium and 2 Low findings (quoted on its card, Round 1). Rule 6 makes each a card.

## Acceptance criteria

- [ ] AC1 — Findings 4-8 of `p3-13-design-gate-packet`'s round-1 verdict are closed in compare.md, each checked against the file or board card it names.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-13-design-gate-packet.md` | the findings |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions 2026-12-23 |

## Out of scope

- The mockups.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-30, 5 items fixed. The card produced no screens or themes (a text edit of compare.md), so the screen and theme items are not applicable; each fact changed was checked against the file or card it names.

| AC | Evidence | Met? |
|---|---|---|
| AC1, finding 4 (p0f-52 in review) | compare.md:158 already reads "`p0f-52` (done)", leftovers on `p0f-53`; checked: `board/done/p0f-52-index-counts-for-html.md` status done, `board/todo/p0f-53-index-counts-leftovers.md` todo; no other mention of p0f-52 in the file (grep) | Yes (fixed earlier by `.f2`; verified) |
| AC1, finding 5 (native-reader timing; Urdu comparison silent on core-first) | compare.md:81 (Urdu caption) and :166 (open item 1) now state core first (English and Hindi launch first, Urdu after, native reader before Urdu ships), per HANDOFF §Decisions 2026-12-23 rows 201 and 205 | Yes |
| AC1, finding 6 (B20 1 of 27) | compare.md:115 now "9 of 27 (Medical's nine; 18 had no path)"; `board/done/p3-07-...md` round-1 High 1 (18 wordings had no path) | Yes |
| AC1, finding 7 (d1 A07 eight cards) | compare.md:41 now "nine"; counted in `design/compare/a07-d1.jpg`: cards 1 to 9 | Yes |
| AC1, finding 8 (d3 phone-only wording) | compare.md:95 separates phone layout (none) from the phone-only account, drawn on A05 `#s-phone`, A18 `#s-sms`, B06 `#s-pack` (ids checked in direction-3's files and INDEX) | Yes |

Left for `p3-13-design-gate-packet.m2-round-2-mediums` (its own findings): the native-reader item's other-script text, the Urdu caption's English-topic clause, d3's A16 section id, and the open-items table's states (cards finished since 2026-12-24, e.g. `p3-06...m2` to `m4`).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 0 Low), reviewer-design, 2026-12-30
    ````
    VERDICT: PASS

    | # | Severity | File:line | Finding | Concrete failure |
    |---|----------|-----------|---------|------------------|
    | - | - | - | No Critical, High, Medium or Low findings on findings 4-8 | - |

    Notes:
    - Finding 4 (p0f-52): compare.md:158 reads "`p0f-52` (done)" with the leftovers on `p0f-53`. There is no other mention of p0f-52 in the file. `board/done/p0f-52-index-counts-for-html.md` exists, and `board/todo/p0f-53-index-counts-leftovers.md` is status todo. The row for this card (line 156) now says "review", which matches the board.
    - Finding 5 (native-reader timing): line 81 (Urdu caption) and line 166 (open item 1) now state core first, with English and Hindi launching first and Urdu later. HANDOFF §Decisions 2026-12-23 backs both. Row 201 is "Launch order: core first ... English and Hindi first". Row 205 is "Native readers: Hindi before the core launch; Urdu before Urdu ships".
    - Finding 6 (B20): compare.md:115 now reads "9 of 27 (Medical's nine; 18 had no path)". This matches `board/done/p3-07-direction-3-money-admin-screens.md` round-1 High 1: only Medical can be edited, so 18 wordings had no path.
    - Finding 7 (d1 A07): compare.md:41 now says "nine". I opened `design/compare/a07-d1.jpg` and counted cards 1 to 9: What is it about, Kind of book, Language, Tier and length, Reader level, Extras, Image style, Your own images, Medical/legal/financial.
    - Finding 8 (d3 phone): compare.md:95 now separates phone layout (none drawn) from the phone-only account. It names A05 `#s-phone`, A18 `#s-sms` and B06 `#s-pack`. All three ids exist in direction 3's files, each in a section titled "Phone-only account" or "pack receipt (phone-only account)". Direction 3's INDEX lists the same extra views for A05, A18 and B06.
    - File checks: compare.md is 176 lines, under the 300 limit. The INDEX lists 7 entries, and they match the 7 `##` headings in order. The commit changes compare.md only (12 lines), and the card has no screens or themes, so the screen and theme checklist items are not applicable.
    - Out of scope, not graded: HANDOFF now records that the Phase 3 gate passed on 2026-12-24 with direction 2 chosen, while compare.md's open-items table still shows older card states. The card assigns that table to `.m2-round-2-mediums`.
    ````
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. No findings.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-13-design-gate-packet`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: findings 4-8 closed in compare.md (finding 4 had been fixed by `.f2`; verified). cleanup.sh: INDEX drift none. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS, no findings
