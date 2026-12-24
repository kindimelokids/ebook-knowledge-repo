---
id: risk-001-provider-refund-outside-tx
title: Accepted limitation — provider-refund-outside-tx
phase: 4
agent: architect
status: todo
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: <Critical | High, as the reviewer graded it>
parent: p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race
source: review of p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race round 2, 2026-12-24 — accepted at the decomposition limit
created: 2026-12-24
claimed_by:
claimed_at:
branch:
---

# risk-001-provider-refund-outside-tx — accepted limitation: provider-refund-outside-tx

## INDEX
1. [What was accepted](#what-was-accepted)
2. [Why it was accepted](#why-it-was-accepted)
3. [Acceptance criteria](#acceptance-criteria)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## What was accepted

A Critical/High finding on `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race` survived three bounded review loops on
progressively narrower cards. From `p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race`'s round-2 verdict:

> <finding, verbatim>

```sh
<the exact command or steps that show the defect>
```

## Why it was accepted

Decomposition reached depth 2. Further splitting was judged not to help.
Work proceeded deliberately with this defect known and recorded — it was not
dismissed, and it keeps its original severity.

- Cost of living with it: <what it costs, and whom>
- What would change the decision: <what would change it>

## Acceptance criteria

- [ ] AC1 — The finding is reproduced, and either fixed or shown not to be real.
- [ ] AC2 — If fixed, the class is addressed, not only this instance.
- [ ] AC3 — `board/HANDOFF.md` no longer lists it under Known gaps.

This card is claimable by anyone, at any time. It gates nothing.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed by split.sh --accept from p4-01-module-map.m3-deletion-hardening.f2-remake-wait-bound.f1-payment-confirm-race at depth 2.
