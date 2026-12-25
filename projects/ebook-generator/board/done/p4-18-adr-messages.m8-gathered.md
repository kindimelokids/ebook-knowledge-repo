---
id: p4-18-adr-messages.m8-gathered
title: "Messages ADR: stop trimming facts (split evidence), restore Decision 6's marker"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/adr/0008-findings-and-evidence.md]
depends_on: [p4-18-adr-messages.m7-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:46:28+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-18-adr-messages.m8-gathered — Messages ADR: stop trimming facts (split evidence), restore Decision 6's marker

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m7-gathered` round 1 (quoted on its done card). 0008 sits at 300 lines and each card has trimmed facts to fit; split it instead (e.g. Evidence into adr/0008-evidence.md, linked) so nothing more is lost.

## Acceptance criteria

- [x] AC1 — Findings 1-4 of `p4-18-adr-messages.m7-gathered`'s round 1 are closed: Decision 6 carries '(author's choice)' and its Revisit-when pointer again; a phone-only account under F4 (b) gets one text per notice; the four trimmed phrases are restored; f01's silence on address changes is stated as silence, not a ban.
- [x] AC2 — 0008 is split so that no restored fact needs a trim (each file ≤300 lines, both INDEXes exact, every E-number still resolves); OQ2 still equals ADR 0007's OQ1; the m6 inline check still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m7-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-25, 3 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 0 Low), reviewer-architecture, 2026-12-25, pinned 42c57ff
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | none | - | - | no finding |
  Split checked by script: 297 + 62 lines, INDEX rows exact; every E and F resolves; links and anchors work; no outside link into old anchors; E1-E32 and F1-F2 byte-identical; trimmed phrases restored; later meaning changes kept; Decision 6 "(author's choice; Revisit when)"; phone-only one keyed text; f01 silent; OQ2 = 0007 OQ1; m6 check PASS.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m7-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): split ADR 0008: Findings for the owner and Evidence moved to new `adr/0008-findings-and-evidence.md` (62 lines, own INDEX; E1-E32 and F1-F4 resolve, ADR links by reference); `adr/0008-email-and-sms.md` 297 lines; adr/INDEX.md has both rows, counts exact. Restored from the pre-trim text (2e98ab4, 962ec84): Who chose what, Decisions 1-6 (Decision 6 with "(author's choice; Revisit when)"), Decision 7's header, Deciding, Storing's sum sentence, Price, the Findings intro, OQ6 and the intro line, Consequences (DLT, constraints, template count, test card, open risks), Context, Revisit when, the four f12 Spec fit rows. F4 (b) and Decision 7: a phone-only account gets one keyed text per notice; the extra unkeyed text only for an account with an email. f01's silence on address changes stated as silence. OQ2 = 0007 OQ1; m6 inline check PASS. Pre-flight: fixed over-wide link lines, anchors and E-refs checked by script.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. 0008 split: Findings and Evidence to 0008-findings-and-evidence.md (62); ADR 297; trimmed text restored from 2e98ab4/962ec84 with later meaning changes kept; Decision 6 author's choice back; phone-only gets one text; f01 silent on address change.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS, no findings. All 0008 cards done.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
