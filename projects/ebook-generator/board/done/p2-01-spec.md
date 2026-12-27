---
id: p2-01-spec
title: Write SPEC.md from the verified research and the owner's answers
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p1-08-research-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T00:05:34+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-01-spec — Write SPEC.md from the verified research and the owner's answers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Phase 2 starts from one document that says what v1 of the ebook generator does, for whom, and how each
requirement will be checked. Every product decision the research could not make has been asked of the owner and
answered; nothing is guessed. The feature files follow on their own cards, one per feature this spec lists.

## Acceptance criteria

- [ ] AC1 (split: `p2-01-spec.f1-unticked-sensitive-wait`) — Every open product question is asked of the owner (`spec-interview` skill, up to 4 at a time), and
      every answer is recorded in SPEC.md's Traceability table as `owner <date>`. Nothing in KICKOFF §3, or in
      HANDOFF's decisions since KICKOFF, is asked again.
- [x] AC2 — `specs/SPEC.md` follows `factory/templates/spec.md`: scope (in and out of v1), roles, the main flows,
      and the list of features, each with the feature file it will get.
- [x] AC3 — Every NFR has a number and a way to verify it. Every requirement traces to a KICKOFF §3 or §6 line,
      a research claim that `research/INDEX.md` lets a spec cite (a `PARTIAL` one only in its safe form), or an
      owner answer with its date.
- [ ] AC4 (split: `p2-01-spec.f1-unticked-sensitive-wait`) — No `TBD`, no open question, and no implementation choice (no library, provider or service named as
      the way to build it). Anything Phase 4 must decide is listed as such, with the research row it rests on.
- [x] AC5 — One card per feature file is filed in `board/todo/`, and `board/HANDOFF.md` gives the next action.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/skills/spec-interview/SKILL.md` | how to ask |
| `factory/templates/spec.md` | the shape |
| `KICKOFF.md` §3, §6 | settled; never asked again |
| `board/HANDOFF.md` §Decisions made since KICKOFF | settled since |
| `research/INDEX.md` | what may be cited; the risks; the open questions |

## Out of scope

- The feature files themselves → one card each, filed under AC5.
- Prices in rupees: KICKOFF §3 sets them from measured costs in Phase 4.
- Choosing providers, libraries or hosting set-ups → Phase 4 ADRs.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | 21 questions asked in 6 rounds of `AskUserQuestion`, each with options and a recommendation; nothing in KICKOFF §3 or the HANDOFF decisions re-asked (KICKOFF's restyling of uploads was kept, with a "keep original" exception asked). Every answer is an R-id with "owner 2026-12-22" | Traceability table: R3–R27 |
| 2 | SPEC.md on the template: scope in and out, three roles, flows F1–F12, feature index | Read against `factory/templates/spec.md` |
| 3 | N1–N7 each with a number and a way to verify; R1–R27 each with a source; research cited only as `CONFIRMED` or in its safe form (C4.2, C1.3, C5.2) | Each cited id looked up in its verification file |
| 4 | No `TBD`; no library or provider named (grep); Phase 4 decisions listed in §Left to Phase 4 with what they rest on | `grep -iE 'TBD|razorpay|stripe|chrome|…'` finds nothing |
| 5 | Cards `p2-02` to `p2-13`, one per feature file; `specs/INDEX.md`; HANDOFF state, next action, board | `cleanup.sh`: findings 0 |

Pre-flight fixed: the template's "amit <date>" is written "owner 2026-12-22" (the glossary says who that is), and
the per-type default reader levels are left to the book-types feature file, not guessed here.


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Critical | specs/SPEC.md:85-88, 103-105; KICKOFF.md:55 | F4 runs an AI judge and regenerates failing parts on every edited version; F7 and C5 say a text edit costs no AI; nothing says what happens when a user's edit fails, or pushes the book past N+2 pages | A user's own rewrite is replaced by AI and an AI call is paid; feature-04 and feature-07 write criteria that break each other |
| 2 | High | specs/SPEC.md:146-156; KICKOFF.md:132 | KICKOFF §6's NFR "visually appealing ('visual & practical' style)" is absent | Phase 7 never checks visual appeal; a plain text-only book passes |
| 3 | High | specs/SPEC.md:155 | N6 has no number for any reader level or language | Any threshold satisfies N6; it cannot fail |
| 4 | High | specs/SPEC.md:152, 154, 109 | N3 and N5 check pages of every file, but text EPUBs reflow and have no fixed pages | A page check on a reflowing EPUB has no result; every text book could fail |
| 5 | High | specs/SPEC.md:167 vs 156, 225 | C6 (KICKOFF: disclaimer mandatory) vs R24/N7 (only when ticked); not reconciled | An unticked diabetes book fails under C6 and passes under N7 |
| 6 | Medium | specs/SPEC.md:81-82, 118-119 | Failure returns only credits; a per-book buyer paid money | F3 returns nothing to a per-book buyer |
| 7 | Medium | specs/SPEC.md:67-68 | KICKOFF's "QnA" input missing from F2 | Order form may leave out open questions |
| 8 | Medium | specs/SPEC.md:150 vs 169 | N1 reads ₹20 as cost, C8 as price | ₹19.90 cost meets N1 but loses money at ≈ ₹20 price |
| 9 | Medium | specs/SPEC.md:165, 99; HANDOFF decisions | Two owner answers narrow KICKOFF §3 but are not recorded as decisions; C4 lacks the exception | Later phases design restyling for every upload |
| 10 | Medium | specs/SPEC.md:178-179 | "R1", "R2" in Left to Phase 4 mean INDEX risks, but clash with SPEC's own R-ids | A reader follows the wrong R1 |
| 11 | Medium | specs/SPEC.md:168 | C7's "retried, then paused" is one provider's behaviour | feature-09 encodes one provider's retry rule |
| 12 | Medium | specs/SPEC.md:92-127 | F5–F12 have no Trigger / Steps / Success / Failure modes | Feature cards must invent error paths |
| 13 | Medium | board/todo/p2-02…p2-13 | Cards load only SPEC.md; all edit the feature index in parallel; none updates specs/INDEX.md | p2-06 guesses templates; merge conflicts |
| 14 | Low | specs/SPEC.md:40 vs 162 | "the hosting" left to Phase 4 while C1 locks Vercel | A hosting ADR re-opens a locked decision |
| 15 | Low | board/HANDOFF.md:57-58 | p2-01 listed in in-progress and review | Next session misreads the board |
| 16 | Low | specs/SPEC.md:189, 193 | Tier names and the four reader levels not traced | Possible guesses reach the form |

Notes: research ids all CONFIRMED or PARTIAL in safe form; 12 cards match the feature index. Not checkable: the interview itself; feature.md template.
```
**Fixes before round 2**

Findings 1, 2, 3 and 5 needed the owner: asked on 2026-12-22 in two rounds of `AskUserQuestion` (6 questions).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 Critical | F4's trigger said "every edited or rewritten version" and regenerated failing parts; F7 and C5 say edits cost no AI | F4 runs in full only on generated and AI-rewritten versions. F7: a user's own edit gets the free checks only; it must stay within N to N+2 pages to save; other failures are warnings; the app never replaces the user's text; an optional paid "check with AI" reports and changes nothing (R28, R29, owner) | Read F4, F7, C5, N3, N6 together: no part runs AI on a free edit |
| 2 High | No NFR for KICKOFF §6 "visually appealing" | N8: 5 people score 10 sample books for looks, average ≥ 4 of 5, none under 3 (R30, owner) | `grep '^| N8'` |
| 3 High | N6 had no number | N6: the AI judge scores simplicity at the reader level, 4 of 5 or more, in all nine languages (R31, owner) | `grep '^| N6'` |
| 4 High | N3 and N5 checked pages of every file, including reflowing EPUBs | N3 and N5 count pages in the two PDFs and a fixed-layout EPUB; a reflowing EPUB is checked for the same content (N3) and the template's text styles (N5) | `grep '^| N[35]'` |
| 5 High | C6 (mandatory) vs R24 and N7 (tick only) | Owner chose: the tick adds the page; if the AI check judges an unticked book sensitive, the user must tick or confirm, and the confirmation is recorded (R24). C6 and N7 say so, and HANDOFF's decisions record that this narrows KICKOFF §3 | Read C6, R24, N7, HANDOFF decisions 2026-12-22 |

Findings 6 to 16 (Medium and Low) are not fixed in the loop: filed as `p2-14-spec-leftovers`, to be done before the feature-file cards.

- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | specs/SPEC.md:175 (C6), 233 (R24), 92-93 (F4) vs 158 (N2), 160 (N4), 77-80 (F3) | The AI check "stops an unticked book it judges sensitive until the user ticks or confirms", with no time limit and nothing for a user who never answers; N2 and N4 promise every order ends within 30 minutes; a tick after rendering adds a page and can break N3 | An unticked diabetes book is flagged at minute 12 while the user is away; at minute 30 N4 wants it ended and C6 says it is stopped; p2-04 and p2-05 choose different outcomes |
| 2 | Medium | specs/SPEC.md:161 (N5); research/book-design.md:119 (C7.2) | N5 makes a reflowing EPUB's text styles match the template; KDP wants default font size and line height in reflowable books | Either KDP uploads break its rule or N5 fails every text EPUB |
| 3 | Medium | specs/SPEC.md:87-88, 162, 240; KICKOFF.md:60 | Readability moved to the AI judge only; KICKOFF §3 lists it among programmatic checks; not recorded as a narrowing | A later phase builds a free readability check the spec lacks, or flags a contradiction |
| 4 | Low | specs/SPEC.md:109 | "The editor shows the page count while the user edits" is not in R28 | feature-07 writes an unsourced criterion |
| 5 | Medium | specs/SPEC.md:163, 175, 233 vs 111, 238 | "the AI check", the paid "check with AI" and "the AI judge" are not distinguished; whether the paid check triggers R24's stop is undefined | p2-05 and p2-08 write opposite criteria |

Notes: round 1's findings 1-4 are gone in the file; finding 5's wording is reconciled but its fix produced finding 1. AC2, AC3, AC5 hold; AC1 and AC4 fail on finding 1. Not checkable: the interview; feature.md.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: card created; Phase 2 started at the owner's request ("Start Phase 2").
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed in the new checkout `knowledge-repo-spec` (the main checkout held another session's uncommitted work). Interview done, SPEC.md written, evidence recorded. Next: independent review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL; fixing Critical and High
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 Critical, 4 High). Asked the owner 6 questions; fixed all five. Mediums and Lows are `p2-14`. Next: round 2 by a fresh reviewer.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round 2: fixes of the Critical and Highs

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| unticked-sensitive-wait | `p2-01-spec.f1-unticked-sensitive-wait` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL (1 High). Split onto `p2-01-spec.f1-unticked-sensitive-wait`; AC1 and AC4 unticked for it. Its Mediums and Low are AC10 to AC13 of `p2-14`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
