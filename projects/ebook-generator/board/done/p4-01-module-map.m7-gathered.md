---
id: p4-01-module-map.m7-gathered
title: "Module map: gathered findings (dropQueued interface, mandate retry limit)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m6-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:00:24+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m7-gathered — Module map: gathered findings (dropQueued interface, mandate retry limit)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Regression check](#regression-check)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-01-module-map.m6-gathered` round 1 (quoted on its done card). Finding 5 went to p4-06.

## Acceptance criteria

- [x] AC1 — Findings 4 and 6 of `p4-01-module-map.m6-gathered`'s round 1 are closed: jobs' interface (or messaging's own index) supports dropping a contact's queued entries without reading the runner's storage, as a requirement on p4-06 if jobs changes; a mandate cancel entry states its retry limit and what happens when it is reached (the owner alerted with the provider ids kept), so f09 AC28's cancel is never silently lost.
- [x] AC2 — check_map2 clean; every file ≤300 lines; INDEX exact.
- [x] AC3 — Round-2 findings 2-4 of `p4-01-module-map.m6-gathered` (quoted on its done card): the refund-read call is either verified against Razorpay's docs or listed in Gaps with a card, and the refund retry names its queue or defers to risk-001; the done record's payment outcomes and the replay's restoreOutcomes and dropQueued are listed in Gaps as additions to ADR 0006; the INDEX row for deletion-payments.md no longer says held payments.
- [ ] (moved to `p4-01-module-map.m8-gathered`, waits on the owner) AC4 — Moved from `p4-01-module-map.m6-gathered` AC6 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.
- [x] AC5 — Round-1 findings 2-4 of `p4-01-module-map.m6-gathered.f1-restore-outcome-states` (quoted on its card): the replay never writes refunded without a refund id (re-read the provider, or keep refund-owed); the refund retry stop is set against ADR 0001 Decision 4's 'issued again once payments come in' and recorded as a divergence or deferred to risk-001; an authorized payment Razorpay auto-refunds for not being captured in time maps to a stated end state.
- [x] AC6 — Round-2 findings of `p4-01-module-map.m6-gathered.f1-restore-outcome-states` (quoted on its card): a late capture of a plan's first payment whose mandate f09 AC28 cancelled has a stated outcome (refunded, or the plan waits for a new mandate), and OQ-D3 covers it; the open window covers recurring debits (ADR 0001 F2's about 4 days and holidays) and counts from the payment's creation, and a replay after the window still reads a payment left created or authorized once; the bound's reasoning matches Razorpay's 'within 3 days of creation'.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m6-gathered.md` | the findings |
| `projects/ebook-generator/architecture/module-map.md` | the map |
| `projects/ebook-generator/architecture/deletion-payments.md` | mandates |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 1 item fixed: `messaging`'s own index `messaging_queued` had no rejected alternative; account-deletion.md now records the beat (`jobs.dropByRef`).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Regression check

`check_m7.py`, run from `projects/ebook-generator/architecture/`. On the pre-m7 text it fails with 32 findings
(every AC1, AC3, AC5 and AC6 line); on this card's text it passes. check_map2 (28 modules, 126 edges, 0 bad, no cycle,
54/54 fates, 14 eraseUser), m4 on the joined files, m5, m6, f1 and readonly pass too. check_f1 now accepts the two
rules m7 replaces: the refund retry deferred to `risk-001`, and the open window of 14 days from creation.

```python
# usage (from architecture/): python3 -I check_m7.py account-deletion.md deletion-payments.md module-map.md INDEX.md
# p4-01...m7: dropQueued buildable, mandate retry limit, refund read verified, ADR 0006 gaps, refunded needs an id,
# auto-refund mapped, plan first-payment late capture, open window from creation
import re,sys
n=lambda t: re.sub(r'\s+',' ',t)
d,dp,m,ix=(open(p).read() for p in sys.argv[1:5]); dn,dpn,mn=n(d),n(dp),n(m); f=[]
row=lambda pre: ([l for l in m.splitlines() if l.startswith(pre)] or [''])[0]
msg,bil=row('| 1 | `messaging` |'),row('| 4 | `billing` |')
gaps=n(m.split('## Gaps')[1]) if '## Gaps' in m else ''
fates=d.split('## What every owned item becomes')[1].split('\n## ')[0]
# AC1: dropQueued on messaging's own index, no jobs read; mandate retry limit with ids kept and owner alerted
if '`messaging_queued` (a row per queued entry' not in msg or 'so `jobs` needs no change' not in msg: f.append('AC1: dropQueued needs the runner storage')
if not re.search(r'^\| `messaging_queued` \|',fates,re.M): f.append('AC1: messaging_queued has no fate')
if "every step but `messaging`'s" in dn or 'by its row in `messaging`\'s own index `messaging_queued`' not in dn: f.append('AC1: replay drop not by index')
for w in ['**A retry limit, and never a cancel lost unseen**','at most 14 days','`cancel-unconfirmed`','alerts the owner',"customer and token ids"]:
    if w not in dpn: f.append('AC1: mandate entry has no limit: '+w)
if 'retried for at most 14 days' not in bil or 'cancel stayed unconfirmed' not in dn: f.append('AC1: map or fate lacks the mandate limit')
# AC3: refund read verified; retry deferred to risk-001; ADR 0006 additions in Gaps; INDEX wording
for w in ['GET /v1/payments/:id/refunds','fetch-multiple-refund-payment.md','fetch-with-id.md','verified 2026-12-25','no refund id']:
    if w not in dpn: f.append('AC3: refund read unverified: '+w)
if "adapter call, `UNVERIFIED`" in dpn: f.append('AC3: old unverified read remains')
if "is `risk-001`'s" not in dpn or "its retry is `risk-001`'s" not in bil or '`billing.refunds`' not in gaps: f.append('AC3: refund retry names no queue')
if not re.search(r'additions to ADR 0006',gaps) or 'restoreOutcomes' not in gaps or 'dropQueued' not in gaps.split('ADR 0006')[0][-200:]+gaps: f.append('AC3: ADR 0006 additions not in Gaps')
if 'held payments' in ix: f.append('AC3: INDEX says held payments')
# AC5: refunded needs an id; 7-day stop gone (deferred to risk-001 against 0001 Decision 4); auto-refund mapped
if '**`refunded` is never written without a refund id**' not in dpn: f.append('AC5: replay writes refunded with no id')
if 'Its refund id is already recorded' in dp: f.append('AC5: refunded row trusts the record')
if re.search(r'6 hours for 7 days',dpn+mn): f.append('AC5: 7-day stop unreconciled with 0001 Decision 4')
if '"issued again once payments come in"' not in dpn: f.append('AC5: not set against 0001 Decision 4')
for w in ['not captured within your configured capture timeout','auto-refunds.md','with `captured` false to `auto-refunded`']:
    if w not in dpn: f.append('AC5: uncaptured auto-refund unmapped: '+w)
# AC6: plan first payment late capture; window from creation covering recurring debits; replay reads whatever age
if "**A late capture of a plan's first payment**" not in dpn or 'f09 AC28' not in dpn: f.append('AC6: plan late capture no outcome')
oq=dn.split('**OQ-D3')[1].split('**OQ-D2')[0] if '**OQ-D3' in dn else ''
if "plan's first payment" not in oq or "author's choice" not in oq: f.append('AC6: OQ-D3 lacks the plan case')
for w in ['**14 days after its creation**','**from the payment\'s creation**','ADR 0001 F2','within 3 days of being created']:
    if w not in dpn: f.append('AC6: window: '+w)
if '6 days old' in dpn: f.append('AC6: old 6-day bound remains')
if '**whatever its age**' not in dpn: f.append('AC6: replay after window reads nothing')
# AC2: sizes and INDEX
import os
for r in re.findall(r'\| \d+ \| \[([^\]]+)\]\([^)]*\) \|[^|]*\| (\d+) \|',ix):
    if os.path.exists(r[0]):
        c=sum(1 for _ in open(r[0]))
        if c!=int(r[1]): f.append('AC2: INDEX count '+r[0])
        if c>300 and r[0].endswith('.md'): f.append('AC2: over 300 '+r[0])
print('FAIL' if f else 'PASS',len(f),f); sys.exit(1 if f else 0)
```

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 70466b9
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | deletion-payments.md:156-161 (module-map.md:46, :31) | the 14-day mandate retry and billing's at-the-limit step depend on a jobs retry policy p4-06 is not required to provide; an abandoning runner deletes the payload and the cancel is lost unseen |
  | 2 | Medium | module-map.md:38; account-deletion.md:38, :229-231, :238-240 | messaging_queued stays consistent with its entries only if the runner's queue is in the same Postgres and restored with it; ADR 0006 and p4-06 allow an external queue; then rows leak for erased users or post-backup entries are never sent |
  | 3 | Medium | deletion-payments.md:35-44; module-map.md:46; account-deletion.md:270-273 | the late-capture exception covers only a plan's first payment; a paused plan's own payment (f09 AC25) whose mandate AC28 cancelled falls to "Otherwise" and the plan runs with no live mandate; OQ-D3 does not ask |
  | 4 | Low | deletion-payments.md:124 | a restored payment still created or authorized at window end is shown to the owner with no way to close it |
  | 5 | Low | risk-001 card | risk-001 does not list deletion-payments.md or 0001 Decision 4's "issued again once payments come in" |
  AC1, AC3, AC5, AC6 met on their wording; refund-id walk holds; first-payment refund labelled and in OQ-D3; window from creation; replay reads once. Razorpay pages re-fetched. check_m7 32 before, 0 here; check_map2, m4, m5, m6, f1, readonly pass; files ≤300, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m6-gathered`'s round-1 FAIL (Mediums and Lows).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1-AC3, AC5, AC6 done (messaging_queued index, 14-day mandate limit, Razorpay reads verified, refund retry to risk-001, refunded only with an id, auto-refund mapped, plan late capture refunded, 14-day window from creation); AC4 waits on the owner; check_m7 32 to 0.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC4 waits on the owner (OQ-D1). messaging_queued index for dropQueued (jobs unchanged); mandate cancel retried 14 days (author, UNVERIFIED) then cancel-unconfirmed with owner alert; refund reads verified; refund retry handed to risk-001; ADR 0006 additions in Gaps; never refunded without a refund id; auto-refunded mapped; plan first-payment late capture refunded (author; OQ-D3); open window 14 days from creation. check_m7 32 before, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 1-2 as ACs on p4-06, 5 on risk-001, 3-4 and AC4 (owner) to `p4-01-module-map.m8-gathered`; OQ-D3 widened in HANDOFF.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1); AC4 moved to m8 (owner)
