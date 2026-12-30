---
id: p6-f03-03-placeholder-pictures.m3-gathered
title: "Placeholder pictures: a vertical tab or form feed between drawn words is refused although the picture would draw it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Low
modules: [ebook-app/src/modules/images/adapters/placeholder/draw.ts, ebook-app/test/images.test.ts]
depends_on: []
milestone: side
repo: ebook-app
source: review of p6-f03-03-placeholder-pictures.m2-gathered round 1, 2026-12-30 (finding 1)
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T20:13:36+0530
branch: card/p6-f03-03-placeholder-pictures.m3-gathered
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f03-03-placeholder-pictures.m3-gathered — Placeholder pictures: a separator `\v` or `\f` is refused although it is never drawn

Implementer effort: Sonnet high. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-03-placeholder-pictures.m2-gathered` round 1 (PASS), Low 1, word for word (review-loop.md §Follow-up cards).

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low), verbatim below. Done when white space between the drawn words is not checked (only the words themselves are), with a test that `'a\u000Bb'` and `'a\u000Cb'` are drawn; the m1 test that expects `description: 'a\u000Cb'` to be refused is then changed (owner-delegated 2026-12-30: recommended option, accept separators that are never drawn; coordinator).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/images/adapters/placeholder/draw.ts:36 | `drawnText` keeps the whitespace between the first 8 words, so `\v` and `\f` used as separators are still checked. But `overlaySvg` (line 113) draws `trim().split(/\s+/)…join(' ')`, so separators never reach the SVG. The card's pre-flight says this is deliberate, and AC2 says only the drawn words should be checked. | The description `'a\u000Bb'` (or `'a\u000Cb'`) is refused as a typed failure. In a probe, `drawPicture` drew it without error. The refusal is conservative and typed, so no harm results. This is the same class of finding as the original Low 4. |

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/images/adapters/placeholder/draw.ts` | AC1 |
| `ebook-app/test/images.test.ts` | AC1 |

## Out of scope

- The NUL check on the whole description: Postgres refuses it, so it stays.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed (owner-delegated 2026-12-30: recommended option).

Branch `card/p6-f03-03-placeholder-pictures.m3-gathered`, head `4c8583d419e3e84b11ee5aee20ea80dfc2a40ec9` (tests commit first, failing on the old code: `a\u000Bb` was refused; then the code commit).

| AC | Evidence | Met |
|---|---|---|
| AC1: white space between the drawn words is not checked, only the words are; `'a\u000Bb'` and `'a\u000Cb'` are drawn; the m1 test that expected `'a\u000Cb'` refused is changed | `draw.ts` `drawnText` now returns `trim().split(/\s+/).slice(0, 8).join(' ')`, the same value `overlaySvg` draws (it now calls `drawnText`, one source). `test/images.test.ts`: new test "a vertical tab or form feed between the drawn words ... the picture is made" covers `a\u000Bb`, `a\u000Cb`, `a \u000B\u000C b c`, failed before the code change (`false !== true`); `description: 'a\u000Cb'` removed from the refused list. NUL anywhere, control characters inside a word, and the place and reference name checks are unchanged and still pass. `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/images.test.ts`: tests 23, pass 23, fail 0. `npx tsc --noEmit`: no output. | yes |
| Out of scope: NUL check on the whole description stays | `undrawable` line unchanged; `AC2` test "a NUL anywhere still does" passes | yes |

Full suite (tsc, npm test, build): GitHub Actions run 48 on head 4c8583d, Success: https://github.com/kindimelokids/ebook-app/actions/runs/52773474599

pre-review.sh output:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-03-placeholder-pictures.m3-gathered: all checks passed
```

`tests/PENDING` names no line for this card or for `tests/` suites it touches, so nothing to remove.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical, High, Medium or Low findings. | – |

Notes:
- Diff origin/master...4c8583d: two declared files, `src/modules/images/adapters/placeholder/draw.ts` and `test/images.test.ts`. Tests (888376d) before code (4c8583d).
- Removing `description: 'a\u000Cb'` from the refused list is justified by AC1. NUL, control characters inside a word, and the place and reference name checks are unchanged; `a\u0001b` still refused.
- `overlaySvg` and `undrawable` both call `drawnText`, so checked and drawn text cannot drift apart.
- Injection probe `<script>&"'</text><g onload=x>` drew and the SVG parsed; `escapeXml` untouched.
- `tsc` exit 0; `test/images.test.ts` 23/23. CI run 52773474599: Success on 4c8583d.
````

## Handoff log

- 2026-12-30 coordinator: filed from `p6-f03-03-placeholder-pictures.m2-gathered` round 1 (PASS) Low 1.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 implementer: tests committed first (failing), then `draw.ts`; head 4c8583d419e3e84b11ee5aee20ea80dfc2a40ec9; CI run 48 Success (https://github.com/kindimelokids/ebook-app/actions/runs/52773474599); released to review (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). 
- Closure: Passed (round 1 `VERDICT: PASS`, no findings), 2026-12-30. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `458c2dd` on the app's master, branch head `4c8583d`. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52773474599 (https://github.com/kindimelokids/ebook-app/actions/runs/52773474599).
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS
