---
id: p3-13-design-gate-packet
title: "Put the three directions and four themes in front of the owner"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: done
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/compare.md, projects/ebook-generator/design/compare]
depends_on: [p3-05-direction-1-money-admin-screens, p3-06-direction-2-money-admin-screens, p3-07-direction-3-money-admin-screens, p3-09-theme-reference-case-book, p3-10-theme-how-to-guide, p3-12-indian-language-samples]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:15:20+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p3-13-design-gate-packet — Put the three directions and four themes in front of the owner

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Phase 3 gate is a review and the owner's pick (KICKOFF §7). This card makes the pick easy: one page that shows the three directions side by side on the same key screens, and the four book themes, with what each direction is good and weak at, so the owner can choose without opening every file.

## Acceptance criteria

- [x] AC1 — `design/compare.md` shows, for each direction, its two-sentence idea and images of the same four screens (order, progress, library, editor), rendered from the committed mockups with headless Chrome into `design/compare/`.
- [x] AC2 — It shows the first pages of each of the four theme samples and the Hindi and Urdu samples, each linked to its PDFs.
- [ ] AC3 (split: `p3-13-design-gate-packet.f1-d1-hindi-typed`, `.f2-d1-followup-state`) — For each direction it states, from the mockups, what it handles well and less well (for example dense admin tables, small phones, Urdu), as facts the owner can check, with no recommendation passed off as the owner's.
- [x] AC4 — `design/INDEX.md` lists every document and directory in `design/` with line counts, and `cleanup.sh` reports no drift.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/agents/reviewer-design.md` | the checklist |
| `projects/ebook-generator/design/` | every direction and theme this card summarises |
| `KICKOFF.md` | §7: the Phase 3 gate |

## Out of scope

- Choosing for the owner: the owner picks (AskUserQuestion after this card closes).
- Changing any mockup or theme (file a card on it instead).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 4 items fixed (direction 1 admin part-link count; an unsupported direction 3 B12 claim removed; A11 descriptions rewritten after viewing; A14 Success caveat).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: FAIL (0 Critical, 3 High, 3 Medium, 2 Low), reviewer-design, 2026-12-23, pinned e5c0fc1
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | compare.md:97 | says direction 3's Urdu admin menu keeps English labels; B20 Urdu and its INDEX show it in Urdu |
  | 2 | High | compare.md:97 | Hindi coverage understated for d1 and d2 (d2: A03, A07, B08 full Hindi views; d1: A07, A03 success, Hindi SMS), against d3's three |
  | 3 | High | compare.md:159 | presents "follow-ups only for the picked direction" as an author's choice to confirm; the owner decided it 2026-12-23 |
  | 4 | Medium | compare.md:155 | p0f-52 listed in review; it is done, leftovers on p0f-53 |
  | 5 | Medium | compare.md:163 | native reader timing ignores the owner's "Hindi before core launch, Urdu before Urdu ships"; core-first not noted by the Urdu comparison |
  | 6 | Medium | compare.md:114 | p3-07's B20 finding summarised as 1 of 27 editable; it was 9 of 27 |
  | 7 | Low | compare.md:41 | d1 A07 has nine numbered cards, not eight |
  | 8 | Low | compare.md:95 | d3 phone-only-account views also on A18 and B06; wording mixes phone layout with phone-only account |
  ACs, 31 links, PDF page counts, image renders (pixel match), review-history counts, INDEX and drift: all correct.
  ```
Fixes before round 2:

| # | Finding | Fix |
|---|---|---|
| 1 | High: d3's Urdu admin menu said to keep English labels | Removed; the Urdu row states B20's Urdu sidebar, headings and buttons are in Urdu (f12 AC5; direction-3/INDEX.md:279) |
| 2 | High: Hindi coverage understated for d1 and d2 | New Hindi row, counted from the Devanagari in each file's sections, the same kind of list per direction (app in Hindi, typed in Hindi, Hindi SMS, translations) |
| 3 | High: the follow-up sequencing shown as an author's choice | Stated as the owner's decision of 2026-12-23 (HANDOFF speed-ups (b)) |
| sweep | same class | open item 1 now states the owner's native-reader decision; d3's subscriber count no longer depends on a figure its INDEX and sheet disagree on |

- Round 2: FAIL (0 Critical, 2 High, 1 Medium, 1 Low), reviewer-design, 2026-12-24, pinned dfd71e8
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | compare.md:98 | Hindi row omits d1's "typed in Hindi" A16 (#s4, #s7, F12.06); d2 and d3 list theirs |
  | 2 | High | compare.md:111, :152, :160 | d1's follow-up state stale: p3-05.m3 is done (PASS, 8 M, 5 L) and filed p3-05.m4 (13 findings, todo); packet says m3 in review, third pass, m4 missing |
  | 3 | Medium | compare.md:164 | native-reader item says only d3 has designer-written other-script text; d1 B20 has Tamil, d2 B20 has Marathi, Bengali, Tamil, Telugu |
  | 4 | Low | compare.md:81 | Urdu caption says the English topic stays LTR; d3's Urdu A07 topic is Urdu |
  Round-1 Highs 1 and 3 closed; 2 partly. Renders match; INDEX exact; drift none; no recommendation.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer, then refreshed against the final mockups: design/compare.md (173 lines), design/compare/ (26 JPEGs, 2.5 MB), design/INDEX.md (65). cleanup.sh (with p0f-52's fix) reports INDEX drift: none. The remaining sample-figure follow-ups run only for the picked direction (the owner's speed-up decision, HANDOFF 2026-12-23).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 3 Highs
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| d1-hindi-typed | `p3-13-design-gate-packet.f1-d1-hindi-typed` |
| d1-followup-state | `p3-13-design-gate-packet.f2-d1-followup-state` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 2 fix card(s)
