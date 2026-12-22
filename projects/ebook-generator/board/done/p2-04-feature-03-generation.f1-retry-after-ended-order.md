---
id: p2-04-feature-03-generation.f1-retry-after-ended-order
title: "Feature 03: AC11 starts a new attempt after the order has ended"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-04-feature-03-generation]
repo: knowledge-repo
severity: High
parent: p2-04-feature-03-generation
depth: 1
source: review of p2-04-feature-03-generation round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-4a0dce5d
claimed_at: 2026-12-23T00:50:30+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-04-feature-03-generation.f1-retry-after-ended-order — fix surviving finding: retry-after-ended-order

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

Paste the reviewer's row and its concrete failure from `p2-04-feature-03-generation`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-03-generation.md:73-75 (with :98-99, :140) | This is the round-1 finding 1 defect again, in AC11. AC11's Given is just "an accepted order", and a refunded order is still one. So when an attempt fails after the order has ended at the 24-hour mark, AC11 still requires a new attempt to start, with "attempt k of 4" on the progress page. AC17 only stops delivery and the ready notice. A3 ("no later attempt delivers it") assumes later attempts may still run. The fix table says AC11–AC19 were re-read so that "every criterion that starts from 'not delivered' now excludes an ended order". AC11 starts from "an accepted order" instead, so that check missed it. | Attempt 2 of an order hangs. At hour 24, AC14/AC15 refund the order. At 24:05 attempt 2 errors out. Read literally, AC11 starts attempt 3 and the page shows "attempt 3 of 4". That contradicts AC16 (the page "shows that the order ended"), and the app pays for up to two more full AI runs on an order it has already refunded (the N1 cost). A test-writer's AC11 test and AC16 test disagree for this order. |

## Reproduction

```sh
sed -n '/AC11/,/AC12/p;/AC14/,/AC18/p' projects/ebook-generator/specs/features/feature-03-generation.md
grep -n 'A3 ' projects/ebook-generator/specs/features/feature-03-generation.md
```

Then walk the scenario: attempt 2 hangs; at 24:00 AC14/AC15 refund the order; at 24:05 attempt 2 errors out.

Observed 2026-12-23: AC11's Given ("an accepted order") still matches the refunded order, so it requires attempt 3
to start and the page to show "attempt 3 of 4"; AC16 requires the page to show the order ended; AC17 only stops
delivery and the ready notice. Two criteria give opposite expected outcomes for the same order.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing one expected outcome: no attempt starts, and no
      "attempt k of 4" shows, after the order ended as in AC14 or AC15, and what happens to an attempt still running
      then is stated.
- [x] AC2 — The **class** is addressed, not only this instance: every criterion whose Given is "an accepted
      order" or "not delivered" (at least AC1–AC4, AC11, AC12; and the timing edge filed as `.m9`) is checked for
      an order already delivered or ended, and what was found is listed on this card.
- [x] AC3 — A regression check fails without the fix: the feature file has a criterion (or a Given) whose
      expected outcome for the reproduction scenario would be contradicted by the old AC11.
- [x] AC4 — Any choice with more than one real answer is asked of the owner (`spec-interview`), or, under the
      coordinating session's delegation rule, recorded as "owner-delegated YYYY-MM-DD: recommended option"; recorded
      on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `feature-03-generation.md` defines "running" (accepted, neither delivered nor ended as in AC14/AC15, never again after). AC11 now starts from a running order and starts a new attempt only if the order is still running; "no attempt starts for an order that is not running". AC17 now says an attempt still running when the order ends is stopped at that moment, no new attempt starts, and the page shows only that the order ended. The reproduction (attempt 2 hangs, refund at 24:00, attempt 2 errors at 24:05) now has one outcome: no attempt 3, no "attempt 3 of 4", page shows ended | Re-ran the reproduction's `sed` and walked the scenario through AC11, AC14–AC17 |
| AC2 | Class check, every criterion whose Given was "an accepted order" or "not delivered": AC1, AC2, AC3, AC5, AC7 → "a running order" (each described a page or step that only exists while running; AC1 and AC3 contradicted AC16 for an ended order, AC3 also AC6 for a delivered one). AC4 → "running or not" (no cancel control in any state). AC6, AC8 are about a delivered book, AC12 already excludes delivered and ended orders, AC18 and AC19 already speak of running/ended orders: unchanged. A3 now also says no attempt starts once refunded. `.m9` (an order ending inside AC12's 1-minute window) is a different edit, so it is left on its own card | `grep -n 'accepted order'` over the file: every remaining hit is AC4, AC6, AC8, AC12, AC18, AC19 or the Data section, each checked as above |
| AC3 | AC17 is the regression check: for the reproduction it requires no new attempt and no "attempt k of 4" after the order ended, which the old AC11 ("given an accepted order ... a new attempt starts") contradicts | Read old AC11 (pinned in the parent's round-2 verdict) against new AC17 |
| AC4 | One choice: an attempt still running at the end is stopped at once, or left to finish and thrown away. Taken as the recommended option under the coordinating session's delegation ("owner-delegated 2026-12-22: recommended option", Q9 in the file); listed below for `p2-15`. No `TBD`; SPEC.md, TRACEABILITY.md, INDEX.md, HANDOFF.md not edited; no other feature file needs a change | `git diff --stat`: the feature file and this card only |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-03-generation.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F3, N4) | what it must agree with |
| `projects/ebook-generator/board/done/p2-04-feature-03-generation.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 1 item fixed (AC4's Given was left as "an accepted order" though AC1–AC3 changed; made "running or not" so its scope is explicit).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS (independent `reviewer-spec` subagent, graded neither round of the parent; pinned copy at `6e5f608`, 2026-12-23)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:134-135 (against :83-84) | Data out still says a notice goes out "at 30 minutes when not yet delivered". An order refunded before minute 30 is also "not yet delivered", so this sentence repeats the parent's round-1 defect outside the ACs. The card's AC2 class check says the Data section was checked. | All 4 attempts fail fast and the order is refunded at minute 10. Data out calls for a delayed notice at minute 30, but AC12 says that order gets none. A test-writer who works from Data out writes a test that contradicts AC12. AC12 is explicit and the ACs are marked "read first", so this is not High. |
| 2 | Medium | projects/ebook-generator/specs/features/feature-03-generation.md:43-44 | The fix narrowed AC2 from "an accepted order's progress page" to "a running order's progress page". The last stage change, "ready" marked done, happens at the same moment the order stops running (it is delivered). It is now unclear whether the 10-second no-reload rule covers it. The switch to "ended" (AC16/AC17) has no freshness bound either; that gap was already there. | The user keeps the page open through delivery. One build shows "ready" within 10 s. Another keeps "making the three files" until the user reloads, on the reading that the order was no longer running, so AC2 no longer applied. Both builds can claim to pass AC2. |
| 3 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:104-105 (against :100) | AC17 says the page shows "no further ... stage change, only that the order ended (AC16)". AC16 says the page shows that the order ended "and what was returned". AC17 does not say whether the frozen stage list stays on the page. | Build A keeps the frozen stages under an "ended" banner. Build B shows only the end message and the amount returned. A literal reading of "only" fails A, while "no further stage change" passes both. The "(AC16)" pointer mostly settles it, so this is Low. |
| 4 | Low | projects/ebook-generator/specs/features/feature-03-generation.md:33-35, :102 | "Running" (of an order) is defined only in this file, not in SPEC.md's Glossary. AC17 also uses the word for an attempt ("an attempt still running"), and that sense is not defined. | No user-facing failure. Other feature files (F1's "order or fix still running", F10) may define the term differently until `p2-15` adds it to the Glossary. |

Notes: (1) Finding gone. Walked the scenario: attempt 2 hangs, the order is refunded at 24:00, attempt 2 errors at 24:05. AC17 stops attempt 2 at 24:00, and AC11's Given ("a running order") plus its last sentence rule out attempt 3. The only outcome left is no "attempt 3 of 4" and a page showing the order ended, which agrees with AC16. (2) Class: checked AC1–AC19 for orders already delivered or ended. AC1/2/3/5/7 are now scoped to running orders, AC4 to "running or not", and AC12/13/14/15/18/19 are consistent with the new term. The fix did not make the `.m9` timing edge worse. (3) AC3 holds: AC17 and AC11's last sentence both contradict old AC11 for the reproduction. (4) Q9 is recorded as "owner-delegated 2026-12-22: recommended option", with options (a)/(b) on the card for `p2-15`; A3 stays the author's. No TBD, no implementation choice, 199 lines, INDEX first, nothing that disagrees with SPEC F1/F3/N4 or TRACEABILITY R32/R40/R49. I did not verify the coordinator's delegation rule; HANDOFF does not record it, and I accepted it as instructed.
```
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: created by split.sh from p2-04-feature-03-generation round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: claimed; AC11, AC17 and the class fixed in `feature-03-generation.md`; to review.

  **Owner answers for p2-15:**
  1. Q9 (delegated), owner-delegated 2026-12-22: recommended option. An attempt still running when an order ends
     (attempt 4 failed, or the 24-hour mark) is stopped at that moment. Options weighed: (a) stop it at once
     (recommended: the user is already refunded, so finishing it only spends AI cost, N1, on a book nobody gets,
     and the progress page can show one final state); (b) let it finish and throw the result away (same outcome for
     the user, extra cost, and a window in which the page could still show progress). SPEC F3 could say retries
     and attempts stop when the order ends.

  No other feature file needs a change for this fix.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to review/ (round 1). AC1 reproduction has one outcome (AC11, AC17); AC2 class: AC1-AC5, AC7 scoped to running orders; AC3 AC17 contradicts old AC11; AC4 one delegated choice (Q9)
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: round 1 PASS; findings 1–4 (Medium/Low) filed as `.m1`–`.m4` of this card.
- 2026-12-23 s-Prashants-MacBook-Pro-4a0dce5d: released to done/. round 1 PASS
