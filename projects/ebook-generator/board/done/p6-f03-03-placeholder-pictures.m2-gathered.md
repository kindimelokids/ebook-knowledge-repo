---
id: p6-f03-03-placeholder-pictures.m2-gathered
title: "Placeholder pictures: the clean-up's swallowed error leaves no trace, and a bad character past the drawn words refuses a picture that could be drawn"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Low
modules: [ebook-app/src/modules/images, ebook-app/test/images.test.ts]
depends_on: []
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-30T18:00:11+0530
branch: card/p6-f03-03-placeholder-pictures.m2-gathered
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f03-03-placeholder-pictures.m2-gathered — Placeholder pictures: two Lows of the m1 card's round 1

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

Source: review of `p6-f03-03-placeholder-pictures.m1-gathered` round 1 (PASS, 2026-12-30), Lows 3 and 4, word for word (review-loop.md §Follow-up cards). Mediums 1 and 2 were fixed on that card. After that fix `undrawable` also checks the place name and every reference name and refuses `\v` and `\f` everywhere; line numbers below are the reviewer's, before it.

## Acceptance criteria

- [x] AC1 — Finding 3 (Low), verbatim below. Done when a failed clean-up leaves a trace (the swallowed error as the `cause` of the rejected database error, or a log line the module can write), with a test whose `remove` throws that sees it, and `make` still rejects with the database error.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | src/modules/images/images.ts:92 | `remove('images', key).catch(() => {})` discards the clean-up error with no log, because the module has no logger. | When the blob store fails during clean-up after a database failure, the orphan file stays under `images/<bookId>/` and nothing records that it exists. No user data is lost. The database error is the one reported. The card's AC4 requires that outcome, and the author's comment gives the reason and says a per-book delete removes the orphan. I did not find a per-book delete in `blob-store`; there is only `remove(prefix, key)`. I rate this Low, not Medium. The checklist line is "nothing swallowed, nothing logged-and-continued past data loss". This swallow loses no user data and is a stated, tested part of the card. A trace of the swallowed error, such as `cause` or a log line, would be an improvement. |

- [x] AC2 — Finding 4 (Low), verbatim below. Done when only the text the picture draws (the first `DESCRIPTION_WORDS` words of the description) is checked, or the card records why the whole description is kept, with a test of either: 26 words followed by `\u0001`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | src/modules/images/adapters/placeholder/draw.ts:33 | The check runs over the whole description. `overlaySvg` draws only the first `DESCRIPTION_WORDS` words. | A description with a control character after the drawn words is refused, although it would have been drawn. I confirmed this with 26 words followed by `\u0001`. The refusal is conservative and typed, so no harm results. |

Note for AC2: the whole description is also stored in `images_assets`, and Postgres refuses `\u0000` in text, so the whole-description refusal of `\u0000` is needed whatever is drawn. Keep that case a typed failure.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/images` (`images.ts`, `adapters/placeholder/draw.ts`) | AC1, AC2 |
| `ebook-app/test/images.test.ts` | AC1, AC2 |

## Out of scope

- Findings 1 and 2 of the m1 round 1: fixed on `p6-f03-03-placeholder-pictures.m1-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `images.ts` `make`: the clean-up's error is set as `cause` of the rejected database error when that error is an `Error` with no cause; `make` still rejects with the database error. Test "the clean-up error that was swallowed stays on the rejected database error as its cause" (a `remove` that throws) failed first, passes now. | yes |
| AC2 | `draw.ts` `undrawable` checks only the first `DESCRIPTION_WORDS` words as written (separators included, so a `\v` or `\f` between drawn words is still refused) and `\u0000` anywhere, which Postgres refuses. Test: 26 words then `\u0001` is drawn; a `\v` between the 8th and 9th word is drawn; a control character inside the drawn words and 26 words then `\u0000` stay typed failures. Failed first, passes now. | yes |

Evidence: `test/images.test.ts` and `test/images-picture.test.ts`, 35 tests, 35 pass, run locally with AI keys emptied. `npx tsc --noEmit` shows no error under `src/modules/images` (errors in `src/modules/jobs/adapters/pg-boss` pre-exist). `pre-review.sh`: PASS (a) to (e). Full suite (tsc, npm test, build): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52750919250 on 7efefbd, success. Decisions (owner-delegated 2026-12-30: recommended option): AC2 keeps the NUL check on the whole description; AC1 uses `cause`, not a log line, because the module has no logger.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/images/adapters/placeholder/draw.ts:36 | `drawnText` keeps the whitespace between the first 8 words, so `\v` and `\f` used as separators are still checked. But `overlaySvg` (line 113) draws `trim().split(/\s+/)…join(' ')`, so separators never reach the SVG. The card's pre-flight says this is deliberate, and AC2 says only the drawn words should be checked. | The description `'a\u000Bb'` (or `'a\u000Cb'`) is refused as a typed failure. In a probe, `drawPicture` drew it without error. The refusal is conservative and typed, so no harm results. This is the same class of finding as the original Low 4. |
| 2 | Low | knowledge-repo card, Handoff log (implementer line) | The log says the branch was cut "from origin/master b6d3cc4". Its real parent is `b6d3cc4`, which is on origin/master and contains 375bdc7 (the m1 merge). `git diff 375bdc7..HEAD` therefore shows 44 unrelated commits and 34 files. | The next reviewer or merger who diffs against the recorded base sees a 1876-line diff instead of the card's 9 code lines and 24 test lines. Diff against `b6d3cc4` (HEAD~2) instead. |

Notes:
- Diff 3ac558b (tests) and 7efefbd (code) touches only the declared modules; no dependency added; not a chain card.
- At 3ac558b: 33/35, the 2 new tests fail naming the missing behaviour. At 7efefbd: 35/35.
- AC1 met: `make` rejects with the database error, and its `cause` is the clean-up's error.
- AC2 met: no probe input was accepted and then failed to draw; every refused input would make sharp throw.
- tsc: exits 0 with node_modules that has `pg-boss`; the card worktree's errors come only from the missing package.
- CI run 52750919250: Success on 7efefbd.
````

## Handoff log

- 2026-12-30 implementer: filed from `p6-f03-03-placeholder-pictures.m1-gathered` round 1 (PASS) Lows 3 and 4 (coordinator decision). The "Done when" sentences and the AC2 note are the implementer's wording; the findings are verbatim.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-30 implementer: branch `card/p6-f03-03-placeholder-pictures.m2-gathered` head 7efefbd, from origin/master b6d3cc4. The worktree first came from a stale local master; reset to origin/master before any change. Released to review, not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). 
- 2026-12-30 coordinator: round 1 PASS with 2 Lows. Low 2 (the recorded base) folded here: the base is b6d3cc4, corrected in the implementer line above (coordinator exception to rule 6). Low 1 filed as `p6-f03-03-placeholder-pictures.m3-gathered`.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52750919250.

Closure: Passed. Low 1 to `p6-f03-03-placeholder-pictures.m3-gathered`; Low 2 folded (base corrected, coordinator exception to rule 6); merged at ed5970b.
- 2026-12-30 s-Prashants-MacBook-Pro-fe54cef2: released to done/. round 1 PASS
