# Known issues — feature 07, editor

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 12 open `p2-08-feature-07-editor.…` follow-up cards
> (`.f1-rewrite-validates-user-text.m*` and `.f1-…f1-template-check-not-rewritten.m*` included), under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 07
2. [Medium](#medium) — 5 entries; each can change a criterion of `feature-07-editor.md`
3. [Low](#low) — 7 entries; traces, provenance, notices, an owner-answers list

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 07, beside
  [feature-07-editor.md](feature-07-editor.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-extras-rewrite-chapter-unit
`p2-08-feature-07-editor.f1-rewrite-validates-user-text.m1-extras-rewrite-chapter-unit` · Medium · review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 1, 2026-12-22 (finding 2, Medium)
**Feature 07: rewriting a chapter's extras when the user typed its text**

AC38 calls a chapter's text "a different part" from its tips, worksheet or QnA, so a rewrite of the extras does not judge the user's chapter text; but feature-04 AC16 and A7 score per chapter, extras judged with their chapter. Example from the review: the user retypes chapter 3 (3/5 if judged), then pays to rewrite chapter 3's tips; scored as a unit, every attempt fails.

- [ ] AC1 — feature-07 says, in agreement with feature-04 AC16 and A7, what the AI judge scores when one extra of a chapter whose text the user wrote is rewritten; if that is a choice, the owner makes it (or "owner-delegated" while the delegation holds), recorded on this card for `p2-15`.

### f1.m2-unshowable-characters-on-save
`p2-08-feature-07-editor.f1-rewrite-validates-user-text.m2-unshowable-characters-on-save` · Medium · review of p2-08-feature-07-editor.f1-rewrite-validates-user-text round 1, 2026-12-22 (round 1 notes, outside the fix)
**Feature 07: an edit with characters the book cannot show**

feature-07 AC13 lets the user save past "any other free check", while feature-12 AC23 says an edit with characters the book cannot show cannot be saved (and feature-04 A9 relies on it).

- [ ] AC1 — feature-07 AC12/AC13 say an edit with a character the book cannot show cannot be saved, as feature-12 AC23 says, traced to it; or, if feature-12 changes, the two agree.

### m1-given-when-then
`p2-08-feature-07-editor.m1-given-when-then` · Medium · review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 2, Medium)
**Feature 07: every criterion in Given / when / then**

About twelve criteria of `specs/features/feature-07-editor.md` (AC3, AC7, AC8, AC10, AC14, AC18, AC22, AC28, AC30-AC32) are "Given ... then" with no "when", and AC15's second sentence has neither. A test-writer has to work out the triggering action.

- [ ] AC1 — Every criterion of the feature file has a Given, a when and a then; no behaviour changes, and the Traceability table still holds.

### m2-concurrent-paid-actions
`p2-08-feature-07-editor.m2-concurrent-paid-actions` · Medium · review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 3, Medium)
**Feature 07: a second paid AI action while one runs**

AC19 covers editing while a rewrite runs, but not starting a second paid AI action (a rewrite, a paid image swap, a check with AI) on the same version while one is still running: allow, queue or refuse. Example from the review: a chapter rewrite, then a paid image swap on V.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if the owner has delegated) whether a second paid AI action on a version or book with one running starts, waits or is refused; the feature file gets a criterion for it, traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m3-fix-window-scope
`p2-08-feature-07-editor.m3-fix-window-scope` · Medium · review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 4, Medium)
**Feature 07: which fix window a rewrite or a paid image swap opens**

"a rewrite's version starts its own 7-day fix window" (Data out, Persisted) reads as a window on the whole version, where R41 limits it to the rewritten chapter. The file is also silent on whether a paid image swap opens any fix window or counts under R50; the swap answers were routed to F6, not F10.

- [ ] AC1 — The Persisted line names the rewritten part only, as R41 says.
- [ ] AC2 — The owner chooses whether a paid image swap opens a fix window (and whether a failed fix returns its credits, R50); the feature file states it, and the answer is recorded on this card for `p2-15` and for feature-10.

## Low

### f1.f1.m1-scenario-a-criterion
`p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten.m1-scenario-a-criterion` · Low · review of p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten round 1, 2026-12-22 (finding 1, Low)
**Feature 07: a rewrite that shifts an AI-made page off its template**

AC38's template clause sits under a Given that needs a part the user wrote; the scenario of an AI-made chapter 7 page shifted off its template by a chapter 5 rewrite has no criterion of its own (its result, a warning, follows from AC18 and feature-04 AC2/D4).

- [ ] AC1 — A criterion (or AC21/AC38 reworded) covers a template difference on a page not rewritten, whoever wrote it, with its result traced to feature-04 AC2 and D4.

### f1.f1.m2-q13-provenance
`p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten.m2-q13-provenance` · Low · review of p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten round 1, 2026-12-22 (finding 2, Low)
**Feature 07: Q13 names p2-05 where D4 came from p2-05-…f1**

Q13's prose and row say it was settled "in `p2-05`" and name only D1 in the prose; D4, which narrows it, was delegated in `p2-05-feature-04-validator.f1-preview-free-checks` (its handoff log, entry 8).

- [ ] AC1 — Q13's prose and row name `p2-05` for D1 and `p2-05-…f1` for D4, so p2-15 finds each one's options.

### f1.f1.m3-ac38-trace-r28
`p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten.m3-ac38-trace-r28` · Low · review of p2-08-feature-07-editor.f1-rewrite-validates-user-text.f1-template-check-not-rewritten round 1, 2026-12-22 (finding 3, Low)
**Feature 07: AC38's trace lists R28 twice**

AC38's Traceability row cites R28 twice.

- [ ] AC1 — AC38's row cites R28 once.

### m4-failure-notice-in-app
`p2-08-feature-07-editor.m4-failure-notice-in-app` · Low · review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 5, Low)
**Feature 07: what a user in the app sees when a paid AI action fails**

AC37 tells a user who is away that a paid AI action ended; no criterion says what a user still in the app sees when one fails and its credits return (AC18 covers success only).

- [ ] AC1 — A criterion says what the user in the app is shown when a paid AI action ends with its credits returned, traced to a source or an owner answer.

### m5-deletion-during-paid-action
`p2-08-feature-07-editor.m5-deletion-during-paid-action` · Low · review of p2-08-feature-07-editor round 1, 2026-12-22 (finding 6, Low)
**Feature 07: account deletion while a paid AI action runs**

Out of scope sends "account deletion while a paid AI action runs" to feature-01, but R48 and F1 cover only "an order or fix still running"; nothing records the gap for `p2-15`.

- [ ] AC1 — The owner chooses what happens to a running rewrite, paid image swap or check with AI when the account is deleted (it ends by its own rules, or stops with its credits forfeited with the rest); feature-07 or feature-01 states it, and the answer is recorded on this card for `p2-15`.

### m7-report-names-part
`p2-08-feature-07-editor.m7-report-names-part` · Low · review of p2-08-feature-07-editor round 2, 2026-12-22 (finding 3, Low)
**Feature 07: unsourced 'naming the part' in AC13 and AC29**

AC29 ("naming the part each finding concerns") and AC13 ("naming its part") have no source; R29, F4 and the glossary say only that the check reports what it finds.

- [ ] AC1 — Either the owner chooses whether warnings and the check's report name the part each concerns, and AC13 and AC29 trace to that answer, or the phrase is removed.

### m8-q12-in-owner-list
`p2-08-feature-07-editor.m8-q12-in-owner-list` · Low · review of p2-08-feature-07-editor round 2, 2026-12-22 (finding 4, Low)
**p2-08: delegated answer 12 sits outside the owner-answers list**

Q12 (delegated) is appended to `p2-08`'s handoff log after the "released to in-progress/" line, not inside the "Owner answers for p2-15" list, which stops at 11; `p2-15` may miss where a keep-original swap goes.

- [ ] AC1 — Q12 ("owner-delegated 2026-12-22: recommended option": a free keep-original swap joins the user's unsaved edits) is item 12 of the "Owner answers for p2-15" list on `p2-08`'s card, so `p2-15` carries it into SPEC.md with the other eleven.
