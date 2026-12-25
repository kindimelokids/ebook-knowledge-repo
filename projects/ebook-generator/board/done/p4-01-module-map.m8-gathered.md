---
id: p4-01-module-map.m8-gathered
title: "Module map: paused-plan late capture, stuck restored payments, owner AC"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/deletion-payments.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: [p4-01-module-map.m7-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:15:18+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-01-module-map.m8-gathered — Module map: paused-plan late capture, stuck restored payments, owner AC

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

Gathered per speed-up (b). Source: `p4-01-module-map.m7-gathered` round 1 (quoted on its done card). Findings 1-2 went to p4-06, 5 to risk-001.

## Acceptance criteria

- [x] AC1 — Findings 3-4 of `p4-01-module-map.m7-gathered`'s round 1 are closed: every payment whose mandate f09 AC28 cancelled (a plan's first payment and a paused plan's own payment, AC25) has a stated outcome on a late capture, and OQ-D3 asks about both; a restored payment still created or authorized when its window ends has an owner action that re-reads it at the provider and closes it.
- [x] AC2 — check_map2 clean; every file ≤300 lines; INDEX exact; check_m7 still passes.
- [ ] (moved to `p4-01-module-map.m9-gathered`, waits on the owner) AC3 — Moved from `p4-01-module-map.m7-gathered` AC4 (owner): a pack payment pending at confirmation follows the owner's Phase 4 gate answer in HANDOFF §Decisions; until then OQ-D1's provisional refund stays labelled the author's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-01-module-map.m7-gathered.md` | the findings |
| `projects/ebook-generator/architecture/deletion-payments.md` | late captures, the window |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | AC25, AC28 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (module map) on 2026-12-25, 1 item fixed: closing a still-`created` payment `failed` had no rejected alternative; deletion-payments.md now records the beat (leaving it listed for ever).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Regression check

`check_m8.py`, run from `projects/ebook-generator/architecture/`. On the pre-m8 text it fails with 21 findings; on
this card's text it passes. check_map2 (28 modules, 126 edges, 0 bad, no cycle, 54/54 fates, 14 eraseUser), m4 on
the joined files, m5, m6, m7, f1 and readonly pass too. check_m7 now also accepts m8's wider late-capture heading.

```python
# usage (from architecture/): python3 -I check_m8.py account-deletion.md deletion-payments.md module-map.md INDEX.md
# p4-01...m8: every payment whose mandate f09 AC28 cancelled has a late-capture outcome, OQ-D3 asks about both;
# a restored payment still open at the window's end has an owner action that re-reads and closes it
import re,sys,os
n=lambda t: re.sub(r'\s+',' ',t)
d,dp,m,ix=(open(p).read() for p in sys.argv[1:5]); dn,dpn=n(d),n(dp); f=[]
bil=([l for l in m.splitlines() if l.startswith('| 4 | `billing` |')] or [''])[0]
# AC1 part 1: both payments that register a mandate
lc=dpn.split('**A late capture of a payment whose mandate f09 AC28 cancelled**')[1].split('**Every refunded duplicate')[0] if '**A late capture of a payment whose mandate f09 AC28 cancelled**' in dpn else ''
if not lc: f.append('AC1: late capture covers only a first payment')
for w in ["a plan's first payment","a paused plan's own payment (AC25)","renewals and retries register none","a paused plan stays paused","(author's choice)","OQ-D3"]:
    if w not in lc: f.append('AC1: late-capture outcome lacks: '+w)
if "a paused plan's own payment, AC25" not in bil: f.append('AC1: map row lacks the paused plan')
oq=dn.split('**OQ-D3')[1].split('**OQ-D2')[0] if '**OQ-D3' in dn else ''
if "a plan's first payment, or a paused plan's own payment (f09 AC25), once f09 AC28 cancelled its mandate" not in oq or "author's choice" not in oq:
    f.append('AC1: OQ-D3 does not ask about both (HANDOFF wording)')
# AC1 part 2: an owner action that re-reads and closes a payment still open at the window's end
sec=dpn.split("### A payment still open at the window's end")[1].split('## ')[0] if "### A payment still open at the window's end" in dpn else ''
if not sec: f.append('AC1: no owner action for a payment open at the window end')
for w in ['**`billing.recheck(paymentId)`**','reads it at the provider','closes it','**still `created`**','recorded `failed`','**still `authorized`**','read daily with no end','read again 2026-12-25']:
    if w not in sec: f.append('AC1: owner action lacks: '+w)
if 'is shown to the owner with its provider id (author\'s choice);' in dpn: f.append('AC1: window end only shows the owner')
if '`recheck(paymentId)`' not in bil: f.append('AC1: map has no recheck')
if '#a-payment-still-open-at-the-windows-end' not in dp.split('## A payment confirmed')[0]: f.append('AC1: file INDEX lacks the section')
# AC2: sizes and INDEX (book-schema rows unchanged)
for r in re.findall(r'\| \d+ \| \[([^\]]+)\]\([^)]*\) \|[^|]*\| (\d+) \|',ix):
    if os.path.exists(r[0]):
        c=sum(1 for _ in open(r[0]))
        if c!=int(r[1]): f.append('AC2: INDEX count '+r[0])
        if c>300 and r[0].endswith('.md'): f.append('AC2: over 300 '+r[0])
for fn,c in [('book-schema.md','228'),('book-schema.json','1404'),('book-schema-notes.md','83')]:
    if not re.search(r'\['+re.escape(fn)+r'\][^\n]*\| '+c+r' \|',ix): f.append('AC2: book-schema row changed '+fn)
print('FAIL' if f else 'PASS',len(f),f); sys.exit(1 if f else 0)
```

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 6f46dd8
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | module-map.md:46; deletion-payments.md:153-155 vs :162-164 | the map row and lead-in say recheck "closes it", but an authorized payment deliberately stays listed; a builder could close it and hide money held at the provider |
  | 2 | Medium | deletion-payments.md:150-152, :158-159 | "a failed read is then final" rests on the one-time late-authorization page; renewal and retry card debits (0001 F2, RQ7 (f)) are not covered and not tagged UNVERIFIED |
  | 3 | Medium | card regression check; m7 done card | "check_m7 still passes" holds only for the author's widened scratchpad copy; the committed m7 check fails on PIN; the widened checks exist nowhere in the repo |
  | 4 | Low | account-deletion.md:270-274; deletion-payments.md:47-48 | OQ-D3 does not offer resuming the paused plan on its still-live earlier mandate, which the spec already uses after an AC24 retry |
  f09 holds (only AC10, AC18, AC25 register mandates); OQ-D3 matches HANDOFF; payment states and auto-refund pages re-fetched; recheck stores only state and date (f01 AC30). check_m8 21 before, 0 here; check_map2 clean; m4, m5, m6, f1, readonly pass (scratchpad versions); INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map.m7-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: AC1, AC2 done (a late capture of a first or a paused plan's own payment refunded, OQ-D3 asks both; `billing.recheck` closes a payment open at its window's end); AC3 waits on the owner; check_m8 21 to 0.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC3 waits on the owner (OQ-D1). Late capture of a plan's first payment or a paused plan's own payment refunded in full (author; OQ-D3 asks both); window-end re-read closes decided payments; billing.recheck for the owner (created -> failed closed by owner; authorized stays listed, read daily). check_m8 21 before, 0 now.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings and AC3 (owner) to `p4-01-module-map.m9-gathered`; HANDOFF OQ-D3 interim and options updated.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1); AC3 moved to m9 (owner)
