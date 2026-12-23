---
id: p3-13-design-gate-packet.f1-d1-hindi-typed
title: Fix surviving finding — d1-hindi-typed
phase: 3
agent: ui-designer
status: done
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/compare.md, projects/ebook-generator/design/compare]
depends_on: []
repo: knowledge-repo
severity: High
parent: p3-13-design-gate-packet
depth: 1
source: review of p3-13-design-gate-packet round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:26:33+0530
branch: 
review_round: 1
review_lines: 1
---

# p3-13-design-gate-packet.f1-d1-hindi-typed — fix surviving finding: d1-hindi-typed

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p3-13-design-gate-packet`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> compare.md:98 | Round-1 High 2 is only partly closed. The new Hindi row lists "Typed in Hindi: A16" for d2 and d3 but leaves it out for d1. d1 does draw instructions typed in Hindi: `app/direction-1/a16-rewrite-with-ai.html` #s4 ("इसे थोड़ा सरल बनाइए", In progress) and #s7 (Success, "Your instructions, as typed इसे थोड़ा सरल बनाइए और एक उदाहरण जोड़िए।", F12.06).

## Reproduction

```sh
grep -c 'इसे थोड़ा सरल' projects/ebook-generator/design/app/direction-1/a16-rewrite-with-ai.html; then read compare.md's Hindi row (line 98)
```

Observed 2026-12-24: the d1 cell of the Hindi row lists no "Typed in Hindi" entry, while A16 #s4 and #s7 draw Hindi instructions

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing the d1 cell listing "Typed in Hindi: A16 (#s4, #s7)", and every cell of the Hindi row agreeing with a section-by-section Devanagari count of that direction's files.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| projects/ebook-generator/design/compare.md | the defect |
| `projects/ebook-generator/board/done/p3-13-design-gate-packet.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist (two kinds: name both) on 2026-12-23, 0 items fixed (none).

## Review

- Reviewer agent: `reviewer-design`
- Round 1: PASS (0 Critical, 0 High, 1 Medium, 0 Low), reviewer-design, 2026-12-24, pinned 8968656
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | compare.md:98 | d3 cell "Typed in Hindi: A16, B08 (#s-hindi)": A16 has no section id; its Hindi is in #s-hindiinstr (pre-existing on dfd71e8) |
  Defect gone; whole Hindi row recounted section by section in all three directions, every cell matches; regression check works; only line 98 changed.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p3-13-design-gate-packet round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer agent, for review. Class (AC2): the whole Hindi row recounted from every section of every HTML file of all three directions; only d1's A16 was missing; book titles and the language-picker name are not counted, now said in the row heading. Regression check (AC3): grep -c 'A16 (#s4, #s7)' design/compare.md gives 0 on dfd71e8 and 1 now.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; the Medium added to `p3-13-design-gate-packet.m2-round-2-mediums` as AC2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
