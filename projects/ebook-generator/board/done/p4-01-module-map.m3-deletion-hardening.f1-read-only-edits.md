---
id: p4-01-module-map.m3-deletion-hardening.f1-read-only-edits
title: Fix surviving finding — read-only-edits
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
claimed_at: 2026-12-24T15:28:44+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-01-module-map.m3-deletion-hardening.f1-read-only-edits — fix surviving finding: read-only-edits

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

> | 1 | High | account-deletion.md:56-57 (and module-map.md:53, :87) | The fix's sweep now lets text edits and image swaps through while a deletion waits, and calls the spec silent on them. It is not silent. The owner's Q4 says "Between confirming and the deletion, the account is read-only: sign in, watch running work, download, cancel the deletion" (ANSWERS-F01-F06.md:37; feature-01:205 "Read-only ... nothing new"; the states table at feature-01:160 says "read-only"; AC24's assumption at :132 says the same). At round 1, `edits` refused all new work. This contradiction is new in round 2. | A user with a waiting deletion saves a text edit: `edits.saveEdit` then `library.addVersion` creates a new version V3. Or they pay for an image swap: credits are spent and the image AI runs at the owner's cost. The spec says the account cannot be written to. Phase 5 builds `edits` with no refusal, as the map says, so a test of f01 Q4/AC25 ("nothing new") fails. A swap is also not one of the things `edits.running` counts (account-deletion.md:65-67), so step 3 does not wait for it. |

## Reproduction

```sh
grep -n 'silent' projects/ebook-generator/architecture/account-deletion.md   # must not call text edits or image swaps spec-silent
grep -n 'read-only' projects/ebook-generator/architecture/account-deletion.md  # must cite Q4's read-only rule
```

Observed 2026-12-24 at 1c58855: account-deletion.md:56-57 allows text edits and image swaps while a deletion waits and calls the spec silent.

Regression check (AC3), run as `python3 -I check.py projects/ebook-generator/architecture/account-deletion.md`; exits 1 at 1c58855, 0 after the fix:

```python
# Regression check for p4-01...f1: a waiting deletion makes the account read-only (owner Q4).
import re,sys
d=open(sys.argv[1]).read(); fails=[]
if re.search(r'silent',d): fails.append('calls something spec-silent')
for w in ['read-only','Q4']:
    if w not in d: fails.append('missing '+w)
m=re.search(r'\| Module \| Refused while waiting.*?\n\n',d,re.S)
tbl=m.group(0) if m else ''
refused=' '.join(l.split('|')[2] for l in tbl.splitlines()[2:] if l.startswith('| `'))
for w in ['saveEdit','swapImage','rewrite','check','setAppLanguage','setBillingCountry','deleteBook','draft','preview','accept','request']:
    if f'`{w}`' not in refused: fails.append('not refused: '+w)
for w in ['download','cancel']:
    if w not in tbl: fails.append('not kept open: '+w)
print('FAIL' if fails else 'PASS', fails); sys.exit(1 if fails else 0)
```

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every new write (text edit, image swap, and anything else not on Q4's allowed list) refused while a deletion waits, citing Q4, feature-01:160, :205.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/architecture/account-deletion.md` | the defect |
| `projects/ebook-generator/architecture/module-map.md` | refusals, edges |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the module-map checklist |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC23-AC25, Q4, states table |
| `projects/ebook-generator/specs/ANSWERS-F01-F06.md` | Q4 (line 37) |
| `projects/ebook-generator/board/done/p4-01-module-map.m3-deletion-hardening.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s module-map checklist (one kind: a module map; no ADR, schema, cost model or prototype) on 2026-12-24, 1 item fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 2 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned ed757f7
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | account-deletion.md:76-80, :62 | a paid image swap already running at confirmation is not counted by edits.running (step 3 lists order, fix, rewrite, check); f07:31/:224 vs f01 AC24 is a spec gap the map does not flag |
  | 2 | Medium | account-deletion.md:67-68 | admin actions are not refused and not limited to before erasure; an addCredits or adminFix during step 6 leaves a row or is never waited for |
  | 3 | Low | module-map.md:248-249 | A9 says four copies of one fact; there are now five refusing modules |
  | 4 | Low | card, embedded check | the check never tests billing's refusals (prose only) |
  AC1 greps flip as required; AC3 check exits 1 on 1c58855 (15 failures), 0 here; refusal table complete against every interface write; Q4's open list stays open; library→accounts rank 5→2 allowed; 28 modules, no up or sideways edge, no cycle, 51/51 fates, 14 eraseUser; 116 and 262 lines, INDEXes exact.
  ```
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-01-module-map.m3-deletion-hardening round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed. Reproduction before: `grep silent` hit account-deletion.md:57, `grep read-only` nothing; after: `silent` nothing, `read-only` at :53-54 citing Q4, the states table, the Q4 row and AC24. AC2 sweep: a table of every module's user-started writes (accounts `setAppLanguage`; orders `draft`/`preview`/`accept`; billing pack, plan, per-book payment, `setBillingCountry`; edits `saveEdit`/`swapImage`/`rewrite`/`check`; fixes `request`; library `deleteBook`; closure a second `close`) refused, against what Q4 keeps open (sign-in, watching, download with remake, cancel); `library`→`accounts` edge back for `deleteBook` only. AC3: `scratchpad/check_readonly.py` exits 1 on the 1c58855 copy (15 failures) and 0 now. check_map2.py: 124 edges, none up or sideways, no cycle, 49/49 fates. account-deletion.md 116, module-map.md 262, INDEX exact.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Refusal table per module against Q4; check_readonly embedded in the card (fails at 1c58855 with 15 failures, passes now); check_map2: 28 modules, 124 edges, none up or sideways, no cycle.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-4 on `p4-01-module-map.m4-gathered`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
