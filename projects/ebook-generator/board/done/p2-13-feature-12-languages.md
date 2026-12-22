---
id: p2-13-feature-12-languages
title: "Feature file 12: Use the app and its books in nine languages"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-80319b02
claimed_at: 2026-12-22T10:39:19+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-13-feature-12-languages — Feature file 12: Use the app and its books in nine languages

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
   - [What changed, per criterion](#what-changed-per-criterion)
   - [Fixes before round 2](#fixes-before-round-2)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-12-languages.md` holds the acceptance criteria for flow F12 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F12 in SPEC.md, and every requirement (R-id) and NFR that F12 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F12, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/competitors.md` C5.2 | the research rows F12 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-12-languages.md` (235 lines) from `factory/templates/feature.md`: INDEX, user story, 29 criteria, states, data, out of scope, open questions, traceability. Covers F12's trigger (AC1–AC4, AC11), steps (AC5–AC9, AC14, AC17), success (AC7, AC18, AC19) and failure mode (AC21), R4 (AC11–AC17), R5 (AC1–AC8, AC27) and N5 (AC19); also N3 (AC20), N1 (AC28), N6 (AC29) | reading F12 in SPEC.md line by line against the file |
| AC2 | Every criterion is Given / when / then; error paths AC21–AC24 | grep of `- **AC` lines |
| AC3 | Traceability table maps every AC to R-ids, SPEC flows, `competitors` C5.2/C5.4 (CONFIRMED in `verification-competitors.md`), `book-design` C7.2, or owner 2026-12-22; ten owner answers asked with `AskUserQuestion` (below); points with one real answer marked "Assumption"; no `TBD` | `grep -n TBD` empty; Open questions table |
| AC4 | No library, schema or API named; fonts, checks and storage left to Phase 4 ADRs (Out of scope). SPEC.md, TRACEABILITY.md, specs/INDEX.md not edited; the gaps for `p2-15` are listed in the handoff log | `git diff --stat` shows only the feature file and this card |

## Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) disclaimer with no approved wording in the book's language | Yes: AC25/AC26 covered edits only; nothing said the first wording of a topic is approved in every language | New AC26a: each of the three topics (R24) has approved wording in all nine before the app opens to users, so AC26 always has a wording. A choice: owner-delegated 2026-12-22, recommended option (Open questions row 12) | Reading AC25, AC26, AC26a with N7 and AC14 together: every ticked or flagged book in any language has an approved page in its language |
| 2 (High) English as a book's subject fails every attempt | Yes: AC22 had no exception; a Hindi "spoken English" book could only fail and be refunded after payment | New AC22a: English set apart as example, quotation or code stays in English letters and is not counted by AC22; English in running text still fails. AC15 now says such English is not a term. A choice: owner-delegated 2026-12-22, recommended option (row 11) | Walking the reviewer's two examples through AC15, AC22, AC22a: both pass; a stray English sentence in running text still fails |

Mediums and Low: finding 3 (code in the book's script) is closed by finding 2's change to AC15, so it has no card; findings 4–9 are filed in `board/todo/` as `p2-13-feature-12-languages.m4-native-digits`, `.m5-showable-set`, `.m6-shaping-check`, `.m7-browser-language-list`, `.m8-same-script-languages`, `.m9-native-speaker-wording`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 4 items fixed (status set back to
      `draft`; AC21's fix path named R39/R41/R50; AC24's trace marked as an assumption; AC17's page order made observable).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent on pinned copy a33be54

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-12-languages.md:136-141 | AC25/AC26 say nothing for a ticked or flagged book in language X when no wording for its topic was ever approved in X | Tamil medical wording never approved; a ticked Tamil book: an English page breaks AC14, no page breaks N7, failing validation refunds a paid order |
| 2 | High | feature-12-languages.md:124-126 | AC22 fails any whole English sentence outside brackets, with no exception for English as subject matter (English-learning books, code, quotations) | A Hindi "Spoken English" or Tamil "Python" book is accepted and paid, then every attempt fails and it is refunded after up to 24 h: refused after payment, against F2 |
| 3 | Medium | feature-12-languages.md:86-88 | AC15 puts every English technical term in the book's script; program code and commands not exempt | `print` written in Tamil script; code samples cannot run as printed |
| 4 | Medium | feature-12-languages.md:63-65 | AC9 "never a script's own digits" vs AC5/AC14 "as typed"; no check or failure path for AI-written native digits | A Devanagari digit typed in a title: AC9 and AC14 tests expect opposite outcomes |
| 5 | Medium | feature-12-languages.md:127-129 | AC23 never says which set of characters "the book's language cannot show" | Tamil title edited to Devanagari, or author's name in Latin: save or refuse? |
| 6 | Medium | feature-12-languages.md:104-107 | AC18 requires correct conjuncts and Urdu joining, but the validator check and AC21 cover only characters that "cannot show" | Malayalam conjuncts drawn unjoined pass the validator and are delivered |
| 7 | Medium | feature-12-languages.md:37-40 | AC1 "the browser's preferred language" is singular; browsers send an ordered list | French first then Hindi: Hindi or English? |
| 8 | Medium | feature-12-languages.md:183 | "Hindi and Marathi told apart" out of scope is the author's decision, not owner-cited nor marked Assumption | A Marathi order delivered largely in Hindi passes every check |
| 9 | Low | feature-12-languages.md:146-147 | AC27 says "one fluent reader per language"; the owner's option was "Native speaker per language" | A fluent non-native reader signs off Urdu screens |

Checked and fine: 236 lines, INDEX first, no TBD, no library/schema/API; F12 trigger, steps, success, failure mode, R4, R5, N5 covered; error paths AC21–AC23; every AC traced; owner citations match the handoff log; C5.2, C5.4 CONFIRMED, C7.2 PARTIAL used only via N5. Not checked: git diff (no shell).
```

- Round 2: 2026-12-22, fresh independent `reviewer-spec` agent on pinned copy 0bf3215

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | feature-12-languages.md:138-140 | AC24 still warns on any whole English sentence a user types; AC22a exempts set-apart English only for generated or AI-rewritten versions, yet the trace says it is the same free check on every version | A user adds a set-apart Python block to a Tamil "Python for beginners" book: AC24 expects a warning, AC22a's rule does not count it; two test-writers assert opposite things |
| 2 | Medium | feature-12-languages.md:129-134 | "Set apart ... as a quotation" does not say whether an English sentence in quotation marks inside the running text counts as set apart | Hindi lesson line `कहिए: "How are you?"`: running text fails AC22 and refunds after retries; set apart passes; both readings allowed |
| 3 | Medium | feature-12-languages.md:97-102, 129-134 | AC17 gives left-to-right order only to numbers and English terms inside an Urdu line, nothing for a set-apart English or code block on a mirrored page | `print("hi")` in a right-to-left block shows with punctuation moved, breaking AC22a's "exactly as written" |
| 4 | Low | feature-12-languages.md:246 | AC22a's trace cites "F2 (a topic not refused before payment is not refused after it, R16)", but neither F2 nor R16 states that rule | p2-15 copying the trace credits R16 with a rule it does not contain |

Notes: Round 1 finding 1 (High) fixed: AC26a gates launch on all 27 topic-language wordings approved, AC26 keeps the last approved; recorded as delegated item 12. Finding 2 (High) fixed: AC22a and AC15 let set-apart code, quotations and taught English pass; running-text English still fails; recorded as delegated item 11; new findings 1-3 come from this fix, none blocks the fixed scenario. Card AC1-AC4 met; every AC traced, no TBD; C5.2, C5.4 CONFIRMED, C7.2 PARTIAL used only via N5; no library, schema or API; 254 lines, INDEX first; no unrecorded contradiction with KICKOFF or SPEC; round-1 m4-m9 stay Medium. Not verified: git diff (no shell).
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: wrote `specs/features/feature-12-languages.md`; to review.

  **Owner answers for p2-15** (all "owner 2026-12-22", asked by this card; carry into SPEC.md and TRACEABILITY.md):
  1. Urdu books are fully right to left: text, mirrored layout and page order; binding on the right in the
     print-ready PDF; the EPUB turns pages right to left (feature AC17; F12, R4).
  2. A user's edit holding characters the book's language cannot show cannot be saved; the editor names them.
     Narrows R28 (AC23; F7, F12).
  3. Books in the eight Indian languages write technical terms in the book's script, the English term optionally
     in brackets; a whole sentence or paragraph in English fails the free checks (AC15, AC22; F4).
  4. Digits 0 to 9 in every language, in books and on screens (AC9).
  5. A visitor's language is the browser's if one of the nine, else English; a switcher on every page; the choice
     carries into sign-up and stays changeable (AC1–AC4; F1, R5).
  6. Disclaimer wording: the admin writes it once, the app translates it into the other eight, the admin approves
     or edits each; used only once approved (AC25, AC26; R13, F11, N7).
  7. Screens and emails: one fluent reader per language reads them all and signs off before launch (AC27; R5).
  8. A book's price does not depend on its language (AC12; R7, F2).
  9. Urdu books use the Nastaliq style (AC17).
  10. N1's ≤ ₹10 for a 50-page Basic book holds in each of the nine languages, measured in each in Phase 4 (AC28;
      N1, R34).

  Also for `p2-15`: the glossary may want "app language" and "book language" (defined at the top of the feature file).
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: released to review/ (round 1). AC1: feature-12-languages.md covers F12 trigger/steps/success/failure, R4, R5, N5; AC2: 29 Given/when/then, error paths AC21-AC24; AC3: traceability per AC, ten owner answers 2026-12-22, no TBD; AC4: no implementation, SPEC not edited, owner answers listed for p2-15
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: released to in-progress/. round 1 FAIL: fixing findings 1 and 2 (High)
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: round 1 FAIL (2 High); fixed both with owner-delegated choices
  (the coordinating session relayed the owner's "Go ahead with your recommended approach"). Added to
  **Owner answers for p2-15**:
  11. (delegated) English as a book's subject in an Indian-language book (code, commands, quoted or taught English):
      allowed in English letters when set apart as example, quotation or code; English in running text still fails
      (feature AC15, AC22a; F4). Options weighed: (a, recommended) allow it set apart; (b) refuse such topics for the
      eight Indian languages at the topic check, before payment; (c) drop the English-sentence check. Recommended
      because (a) keeps the owner's rule against stray English and still sells English-learning and programming books
      in Indian languages, which (b) would refuse and (c) would let stray English through.
  12. (delegated) The disclaimer wording of each of the three topics is approved in all nine languages before the
      app opens to users (feature AC26a; R13, N7, F11). Options weighed: (a, recommended) all 27 approved before
      launch; (b) use the English wording in a language with none approved; (c) refuse ticked or flagged orders in
      that language until approved. Recommended because SPEC already has the wording approved before launch, the
      topics are fixed at three, and (b) breaks the book-language rule while (c) refuses paying users.
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: released to review/ (round 2). round 1 High findings 1-2 fixed: AC26a, AC22a, AC15
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: round 2 PASS. Its Medium and Low findings 1-4 are filed as `p2-13-feature-12-languages.m10-edit-set-apart-english`, `.m11-inline-quotation`, `.m12-urdu-code-direction`, `.m13-ac22a-trace`.
- 2026-12-22 s-Prashants-MacBook-Pro-80319b02: released to done/. round 2 PASS
