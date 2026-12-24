---
id: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound
title: Fix surviving finding — remake-wait-bound
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-01-module-map.m3-deletion-hardening
depth: 1
source: review of p4-01-module-map.m3-deletion-hardening round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:36:27+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound — fix surviving finding: remake-wait-bound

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

Paste the reviewer's row and its concrete failure from `p4-01-module-map.m3-deletion-hardening`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 2 | High | account-deletion.md:55-56, :65-69 | Round 1's High is closed for downloads, but erasure now waits for every remake, and remakes started during the wait have no overall bound. Line 56 says "a remake ... ends within 30 minutes (f08 AC23)". That holds for one remake only. f08 AC23 also says "A later request to download the same file starts AC22 again", and AC25 allows downloads, so every request adds another wait of up to 30 minutes. Counting remakes in step 3 is not marked as the author's choice. It goes beyond f01 AC24 ("When the last one ends [order, fix, rewrite, check], the deletion of AC23 happens at once") and AC23 ("deleted at once"). | A user confirms with a rewrite running. The rewrite ends at minute 5. During the wait the user downloads their versions to keep. Stored files are missing (for example after an ADR 0006 restore), so remakes start and fail up to 4 times each. Erasure happens at about minute 35, not minute 5. Downloads started one after another keep `library.running` true, and the account, books and credits stay with no limit. A confirmation with nothing but a remake running enters `waiting` instead of AC23's "at once". |

## Reproduction

```sh
Walk on paper against account-deletion.md step 3 and f01 AC23/AC24, f08 AC22/AC23:
1. Confirm with one rewrite running; it ends at minute 5.
2. During the wait, download versions whose stored files are missing, one after another.
3. Read when erasure happens, and whether a confirmation with only a remake running erases at once.
```

Observed 2026-12-24 at 1c58855: erasure waits for every remake (about minute 35, or unbounded with repeated downloads); a remake alone puts the closure in waiting.

## Acceptance criteria

- [ ] AC1 (split: `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race`) — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing erasure happening when the last order, fix, rewrite or check ends (AC24), with remakes neither extending it without bound nor blocking AC23's 'at once', and no remake write landing after erasure.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Regression check

Save as `check_remake2.py`; run `python3 -I check_remake2.py projects/ebook-generator/architecture/account-deletion.md projects/ebook-generator/architecture/module-map.md`.
Exits 1 on 3a76dfd (5 failures: step 1 registers a refund, does not defer to confirmation; the map's `closeAccount` still
refunds and its `handleProviderEvent` decides nothing; no confirmation-time rule in the doc) and on ed757f7 (14); exits 0 now.
It reads the map's `billing` row itself, not only words in the doc.

```python
# usage: python3 -I check_remake2.py account-deletion.md module-map.md
import re,sys
d=open(sys.argv[1]).read(); m=open(sys.argv[2]).read(); f=[]
st3=re.search(r'\n3\. Wait until.*?\n4\. ',d,re.S).group(0)
if re.search(r'remake',st3) and not re.search(r'not a\s+remake',st3): f.append('step 3 counts remakes')
if '`library`' in st3: f.append('step 3 waits on library')
if 'at once (AC23)' not in st3: f.append('no AC23 at-once case')
if re.search(r'pending, until it confirms',d): f.append('pending payment holds erasure')
st6=re.search(r'\n6\. `eraseUser`.*?\n7\. ',d,re.S).group(0).replace('\n   ',' ')
for w in ['remake','in flight','before `metering.eraseUser`',"author's choice"]:
    if w not in st6: f.append('step 6 lacks: '+w)
if 'counts in step 3' in d: f.append('a remake still counts in step 3')
# f2 round 1: payments decided when confirmed, in the doc and in the map
st1=re.search(r'\n1\. `billing\.closeAccount.*?\n2\. ',d,re.S).group(0)
if re.search(r'refund',st1): f.append('step 1 registers a refund that outlives a cancel')
if 'when it is confirmed' not in st1: f.append('step 1 does not defer to confirmation')
row=[l for l in m.splitlines() if l.startswith('| 4 | `billing` |')][0]
ca=re.search(r'`closeAccount\(userId\)` \(([^)]*)\)',row)
if not ca or 'refund' in ca.group(1): f.append('map closeAccount still refunds or is missing')
hp=re.search(r'`handleProviderEvent` \((.*?)\), `payments',row)
if not hp or not all(w in hp.group(1) for w in ['isClosing','refunded','PaymentConfirmed']): f.append('map handleProviderEvent does not decide at confirmation')
sec=re.search(r'\*\*A payment confirmed while closing.*?\n\n',d,re.S)
if not sec or not all(w in sec.group(0) for w in ['locks','cancel','f09 AC21',"author's choice",'step 3']): f.append('doc lacks the confirmation-time rule')
print('FAIL' if f else 'PASS',f); sys.exit(1 if f else 0)
```

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/account-deletion.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` | refusals, edges |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the module-map checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC23-AC25, Q4, states table |
| `projects/ebook-generator/specs/features/feature-08-library.md` | AC22, AC23 |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s module-map checklist (one kind: a module map; no ADR, schema, cost model or prototype) on 2026-12-24, 1 item fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 2 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned 3a76dfd
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | module-map.md:46 vs account-deletion.md:74-76 | billing.closeAccount in the map still refunds only plan payments; a per-book payment confirmed after confirmation is neither refunded nor accepted (orders refuses while closing) |
  | 2 | High | account-deletion.md:74-76, :98-100 | the refund registered at step 1 survives a cancel (AC27); a payment confirmed after cancel is either refused (breaks f09 AC21) or both delivered and refunded (breaks f03) |
  | 3 | Medium | account-deletion.md:50-51, :93-94 | no wording tells the user in advance that a pending per-book payment will be refunded and no order made (AC22a / X10 pattern) |
  | 4 | Low | account-deletion.md:108 | "the one render in flight" vs one per remake step |
  Reproduction walked on both pins: erasure at minute 5 and at once with only a remake; in-flight render wait bounded; metering lands before metering.eraseUser; AC3 check fails on ed757f7, passes here (word match only); structure clean; 262 and 122 lines, INDEXes exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: map's billing.closeAccount refunds only plan payments | closeAccount only cancels plan and mandates; billing.handleProviderEvent decides at confirmation: closing or erased (or cancelled plan) → full refund, else PaymentConfirmed; accounts.isClosing true for an erased user, read under a row lock in the same db.tx | yes: walked case (1), neither refunded nor accepted at 3a76dfd | check_remake2 reads the map's billing row; fails at 3a76dfd (5) and ed757f7 (14), passes now |
| 2 | High: step-1 refund survives a cancel | nothing registered at step 1; decision taken when the payment confirms, so a cancel commits wholly before or after; per-book/pack refund while closing marked author's choice; plan/mandate cancellation outliving a cancel is AC27's, later payments refunded under f09 AC29 | yes: walked case (2), refunded and refused or delivered at 3a76dfd | AC2 sweep of every step-1 effect; check_map2: 28 modules, 124 edges, clean |

- Round 2: FAIL (0 Critical, 1 High, 1 Medium), reviewer-architecture, 2026-12-24, pinned 7d4af63
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | account-deletion.md:77-80, :101-108; module-map.md:46, :52, :86 | billing decides under the row lock, but orders accepts later from billing.events outside it; a close committing in between leaves the PaymentConfirmed neither accepted nor refunded (or accepted after step 3, so attempt writes land after eraseUser); step 3 does not wait for it |
  | 2 | Medium | account-deletion.md:72-75, :106-107 | the plan is cancelled in step 1, a later job step that stops if the row changed; a cancel before step 1 runs leaves plan and mandate live (f01 AC21, AC27) |
  Walked: per-book during the wait refunded, after a cancel accepted, pack and renewal correct, after erasure refunded; original finding holds; AC3 check fails on 3a76dfd (5), passes at 7d4af63; structure clean; 130, 262, 300 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m3-deletion-hardening round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed. AC1 walk after: a rewrite ending at minute 5 starts erasure at minute 5 whatever downloads start remakes (step 3 counts only orders, fixes, rewrites, checks and a stopped preview); `library.eraseUser` deletes the book rows first, waits out at most one in-flight render, then erases files, so no remake write or metering record lands after; a confirmation with only a remake erases at once (AC23). Remake drop and preview wait marked author's choices. AC2 sweep: a pending per-book payment also held erasure with no bound; it no longer counts, and one confirmed later is refunded at once (author's, like AC22a); orders, fixes, rewrites, checks bounded by N4; messaging and event queues carry ids or a contact only and write nothing of ours after erasure but a job key and the kept refund record; swap-at-confirmation and admin-during-step-6 left for m4. AC3 inline under Regression check (exit 1 on ed757f7, 0 now). check_map2.py: 124 edges, none up or sideways, no cycle, 49/49 fates. account-deletion.md 122, module-map.md 262, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Step 3 counts only orders, fixes, rewrites, checks (+ a preview being stopped); remakes dropped at erasure, library.eraseUser deletes book rows first; pending per-book payment no longer holds erasure (refunded later, author's choice); check_remake inline (9 failures at ed757f7, passes now); check_map2: 28 modules, 124 edges, clean.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 2 Highs
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 Highs 1-2 fixed. A payment is decided when it is confirmed, not at step 1: `billing.handleProviderEvent` reads `accounts.isClosing` (true for a closing or erased user; locks the user's row) in the `db.tx` that records it; closing or erased: refunded in full, no `PaymentConfirmed` (plan: f01 AC22a, f09 AC29; per-book or pack: author's choice); otherwise the usual rules (a cancelled plan's payment refunded, f09 AC29; anything else accepted, f09 AC21). `closeAccount` in the map now registers nothing. AC1 walk after: (1) per-book payment confirmed during the wait: refunded, no order; (2) confirmed after a cancel: accepted and delivered, no refund. AC2 sweep of step-1 effects: plan cancelled and mandates cancelled outlive a cancel by the spec (AC27: plan stays cancelled, a new subscription needs a new mandate), so a later plan payment or a renewal taken anyway is refunded by f09 AC29/f01 AC22, decided at confirmation too; the flag is undone by cancel; a stopped preview stays stopped, and nothing was charged. Erasure still waits for no payment. Regression check replaced (fails on 3a76dfd and ed757f7, passes now; tests the map's billing row). check_map2.py clean (124 edges, no cycle, 49/49 fates). account-deletion.md 130, module-map.md 262, INDEX exact. Pre-flight re-walked 2026-12-24, 0 more items.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| payment-confirm-race | `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 split into `.f1-payment-confirm-race` (depth 2); AC1 unticked with its id; finding 2 on `p4-01-module-map.m4-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
