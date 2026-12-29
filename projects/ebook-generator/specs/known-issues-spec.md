# Known issues — spec-wide (SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, cross-feature)

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 18 open follow-up cards of the spec cards that span features:
> 5 of `p2-15-spec-index`, 12 of `p2-20-spec-reconcile`, 1 of `p2-specs-owner-answers-2026-12-24`, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry. A line marked *Note (p0f-55)*
> is added, not copied.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, at every Phase 5 planning card
2. [Medium](#medium) — 11 entries; SPEC.md rules, print page counts, stale records, the back-cover cap
3. [Low](#low) — 7 entries; wording, traces, card records

## How to use this list

- Every Phase 5 planning card reads this file beside its own feature's list (`features/known-issues-fNN.md`): each
  entry names the feature files it touches. Planning takes the entries that touch its feature.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15` and `p2-20` are done; an owner answer goes into [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) or
  [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md). The cards themselves are in `board/done/` once released.

## Medium

### p2-15.m1-missing-section-3-edits
`p2-15-spec-index.m1-missing-section-3-edits` · Medium · p2-15-spec-index review round 1, 2026-12-23 (finding 4)
**p2-15: edits the feature cards asked for that SIGN-OFF.md §3 leaves out**

SIGN-OFF.md §3 is p2-20's edit list, but some edits the feature cards' notes for p2-15 asked for are not on it: (a) feature-05: the print title page, the blank last page and the wrap cover with its spine; feature-12: which side of the Urdu wrap cover the front is on (p2-09…f1-print-interior-covers); (b) feature-02: the preview is kept in the order's version only; feature-10: a whole-book fix may regenerate previewed parts (p2-05…f1.f1-previewed-vs-not-rewritten); (c) feature-04 AC4 or SPEC F7: an unshowable character blocks a save (p2-05…f1-preview-free-checks); (d) R49's wording (p2-05-feature-04-validator, assumption A1); (e) feature-05 Q5 into HANDOFF's decisions (p2-06).

- [ ] AC1 — Each of (a) to (e) is in SIGN-OFF.md §3 (or §2 if two answers clash), with its source card.
- [ ] AC2 — Every card's "Owner answers for p2-15" and "Notes for p2-15" is checked again against §2 and §3, and any other gap added.

### p2-15.m2-changed-by-gaps
`p2-15-spec-index.m2-changed-by-gaps` · Medium · p2-15-spec-index review round 1, 2026-12-23 (finding 5)
**p2-15: Changed-by entries that miss a flow or NFR**

Some ANSWERS "Changes in SPEC.md" entries, and so SPEC.md's "Changed by" lines, miss items they change: N4 lacks feature-11 #13 (SIGN-OFF.md §3 edits N4 for it); N5 lacks feature-04 D4's X11 link; F10 lacks feature-10 O2 (it narrows R50, worded in F10's failure modes); feature-04 D4 leaves out F5 (its success line requires every page to match the template); feature-02 D1 drops the N7 its card listed.

- [ ] AC1 — Each entry named in the goal names the missing item, and SPEC.md's "Changed by" lines are rebuilt from the ANSWERS columns.

*Part resolved 2026-12-29 (plan `plans/feature-02-order.md` Risk 9):* feature-02 D1's N7 is now in ANSWERS-F01-F06.md's "Changes in SPEC.md" column ("F2 step 4, R24, N7"). The other items above stay open.
- [ ] AC2 — Every ANSWERS row's "Changes" column is checked against the SPEC.md items its card names.

*Note (p0f-55):* `p2-20.m8` below says p2-20 removed the "Changed by" lines; read the two together.

### p2-20.m1-feature-05-ac28-previewed
`p2-20-spec-reconcile.m1-feature-05-ac28-previewed` · Medium · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 3)
**Feature 05 AC28 still cites the old feature-04 AC7 rule**

feature-05 AC28 says a fixed-size-place failure is fixed "never [in] a previewed part of an order's version (feature-04 AC7)". Since the owner settled X9 (2026-12-23), feature-04 AC7 regenerates a previewed part that fails its own check, so AC28 cites a rule AC7 no longer states.

- [ ] AC1 — feature-05 AC28 agrees with feature-04 AC7 as X9 settles, re-traced.

### p2-20.m2-print-interior-page-counts
`p2-20-spec-reconcile.m2-print-interior-page-counts` · Medium · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 5)
**Three criteria count pages of "the print-ready PDF", which now includes the wrap cover**

GLOSSARY.md defines the print-ready PDF as the interior plus the wrap cover. feature-04 AC13, feature-03 AC6 and feature-12 AC20 still require "the print-ready PDF" to have N to N+2 pages, so the wrap cover could be counted and a valid book fail at N+3.

- [ ] AC1 — Each of the three criteria counts the print interior PDF's pages, as N3 and feature-10 AC13 do, re-traced to feature-08 Q1.

### p2-20.m3-stale-d1-d4-d5-records
`p2-20-spec-reconcile.m3-stale-d1-d4-d5-records` · Medium · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 7)
**feature-04 D1, D4, D5 and feature-10 D1 still describe the rule before X5 and X11**

feature-10 D1 says the whole-book checks "(pages, template, disclaimer) decide"; feature-04 D5 says a whole-book fix is validated "(AC3, as AC1)", while AC3 now follows AC2; D1 and D4 still say "in a rewrite or a one-chapter fix". feature-04 Q2 and feature-11 answers 2 and 5 carry "narrowed/replaced by the owner" notes; these do not. See also `p2-11-feature-10-fixes-refunds.m2-d1-record-superseded`.

- [ ] AC1 — Each record carries a dated note that X5 or X11 (owner 2026-12-23) narrowed it, and what it now says.

### p2-20.m4-c4-swap-scope
`p2-20-spec-reconcile.m4-c4-swap-scope` · Medium · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 8)
**SPEC C4 says "the next swap or fix"; feature-06 AC36 limits it to a paid swap or an image-making fix**

SPEC C4: after its image model is retired, "the next swap or fix" remakes every image. feature-06 AC36, feature-07 AC25a and feature-10 AC13a limit this to a paid swap, or a fix that makes a new image. Under C4 a free "keep original" swap would remake every image.

- [ ] AC1 — C4 words the trigger as feature-06 AC36 does (O21).

### p2-20.m5-back-cover-description-overflow
`p2-20-spec-reconcile.m5-back-cover-description-overflow` · Medium · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 9)
**The editable back-cover description has no overflow rule**

X4 (owner 2026-12-23) makes the back cover's description editable (feature-07 AC7). Nothing caps its length; feature-07 AC9's cap covers title, subtitle and author only, and feature-05 AC30 lets a saved overflow make its box grow, which a back cover and wrap cover cannot do. The answer has more than one real option, so it goes to the owner.

- [ ] AC1 — What happens when the description overflows is settled by the owner (spec-interview) and stated in feature-07 and feature-05, traced.

*Note (p0f-55):* the owner answered on 2026-12-23 ("Character limit (Recommended)": a hard character cap with a live
counter, sized to fit the cover; HANDOFF §Decisions), and 2026-12-24 allows 1 to 4 paragraphs under it. Only the
statement in feature-07 and feature-05 remains.

### p2-20.m10-answer-holds-except-sign-off
`p2-20-spec-reconcile.m10-answer-holds-except-sign-off` · Medium · p2-20-spec-reconcile review round 2, 2026-12-23 (finding 1)
**SPEC's "the answer holds" rule lost its SIGN-OFF §2 exception**

SPEC.md Core flows says that where a flow and an owner answer differ, the answer holds. It no longer says "except the conflicts in SIGN-OFF.md §2". Answers the owner overruled on 2026-12-23 (04 Q2 by X9, 11 #2 by X1, 11 #5 by X2, 05 Q10 in part by X3) still read "owner" in ANSWERS, so read literally, X9 is reversed.

- [ ] AC1 — The rule excepts the answers SIGN-OFF.md §2 overruled, or those ANSWERS rows are marked overruled with the X that overrules them; SPEC.md stays within 300 lines.

### p2-20.m11-nfr-rows-and-answers
`p2-20-spec-reconcile.m11-nfr-rows-and-answers` · Medium · p2-20-spec-reconcile review round 2, 2026-12-23 (finding 2)
**NFR and constraint rows say less than the answers that name them**

The NFR and constraint "Changed by" lines were removed with the flows', but the "answer holds" rule covers only flows. N1 is checked on 3 measured books per tier, while 12 #10 and feature-12 AC28 need each of the nine languages. N2 and N4 leave out paid swaps (06 O11, 07 Q5) and remade files (08 Q13), and N4's Phase 7 forced failures include no swap.

- [ ] AC1 — The rule covers NFRs and constraints, or N1, N2 and N4 are brought in line with those answers; SPEC.md stays within 300 lines.

### p2-20.m12-n4-admin-free-books
`p2-20-spec-reconcile.m12-n4-admin-free-books` · Medium · p2-20-spec-reconcile review round 2, 2026-12-23 (finding 3)
**N4 and feature-10 AC32 for the admin's own free books**

The admin's own books are free (11 #7), and refunding one is refused (feature-11 AC25). If a fix of one fails inside its 7 days, or a free order fails, nothing is returned, and neither fits N4's two exceptions or AC32's. Read literally, Phase 7 sample books made from the admin account would fail them. This is a different case from p2-12…m4's.

- [ ] AC1 — N4 and feature-10 AC32 count a failure where nothing was paid as ended, traced to 11 #7; any choice with more than one real answer goes to the owner.

### owner-answers.m1-round-1-findings
`p2-specs-owner-answers-2026-12-24.m1-round-1-findings` · 1 Medium and 1 Low (the card has no `severity:` field; its Goal says so) · review of `p2-specs-owner-answers-2026-12-24` round 1 (the card has no `source:` field)
**Specs: the editor-answer wording**

`p2-specs-owner-answers-2026-12-24` passed with 1 Medium and 1 Low (quoted on its done card). Run near the Phase 4 gate with the owner's answer on part counts.

- [ ] AC1 — feature-07 AC8 scopes the rule to the owner's words (an edit adds or removes no section, step, case or page) and no longer says 'text only' unscoped, so image swaps (AC7, AC23) stay valid.
- [ ] AC2 — feature-05's Q1 row notes the course intro added by the owner on 2026-12-24, or the card records why it stays as the 2026-12-22 answer.
- [ ] AC3 — If the owner has answered the part-count question at the Phase 4 gate, AC8 states it, traced 'owner <date>'; INDEX counts exact; no TBD.

## Low

### p2-15.m3-new-r-id-wording
`p2-15-spec-index.m3-new-r-id-wording` · Low · p2-15-spec-index review round 1, 2026-12-23 (finding 6)
**p2-15: "a new R-id" in ANSWERS against SIGN-OFF.md §3**

SIGN-OFF.md §3 says answers that add a behaviour cite their ANSWERS id instead of a new R-id, while the ANSWERS rows for feature-05 D5 and feature-06 O1, O2, O6 and O10 say "a new R-id".

- [ ] AC1 — ANSWERS and SIGN-OFF.md §3 say the same about new R-ids.

### p2-15.m5-x11-one-chapter-only
`p2-15-spec-index.m5-x11-one-chapter-only` · Low · p2-15-spec-index review round 2, 2026-12-23 (finding 2)
**p2-15: X11 describes feature-04's rule as covering every fix**

X11 says feature-04 makes a template difference on a page the fix did not touch a warning. That holds only for a one-chapter fix (AC3 through AC2, D4); a whole-book fix is validated as AC1, where every page decides. Option (a) would extend D4 to whole-book fixes, and X11 should say so.

- [ ] AC1 — X11 states the one-chapter / whole-book difference, and what option (a) changes for a whole-book fix.

### p2-15.m6-card-x-count
`p2-15-spec-index.m6-card-x-count` · Low · p2-15-spec-index review round 2, 2026-12-23 (finding 3)
**p2-15: the card's record says X1–X8**

The card's "What changed" row for AC2 still says SIGN-OFF.md §2 has X1–X8; it has X1–X11 since round 1's fixes.

- [ ] AC1 — The card's record is corrected, dated, with what it said before.

### p2-20.m6-four-files-trace
`p2-20-spec-reconcile.m6-four-files-trace` · Low · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 10)
**The "four files" edits do not cite feature-08 Q1 in their trace rows**

p2-20 changed "three files" to "four files" in features 03, 06, 07, 10, 11 and 12; the changed criteria's trace rows do not cite feature-08 Q1.

- [ ] AC1 — Each changed criterion's trace row cites feature-08 Q1.

### p2-20.m7-glossary-pointer-and-mandate
`p2-20-spec-reconcile.m7-glossary-pointer-and-mandate` · Low · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 11)
**SPEC's glossary pointer overclaims; the Mandate row is shortened**

SPEC.md's Glossary section says a term used by one feature file only is also defined in GLOSSARY.md; Window, Style guide and Fixed-size place are not. GLOSSARY's Mandate row drops feature-09's "any other registered for it lives only until its payment ends".

- [ ] AC1 — The pointer says what GLOSSARY.md holds, and the Mandate row matches feature-09's definition.

### p2-20.m8-stale-p2-15-notes
`p2-20-spec-reconcile.m8-stale-p2-15-notes` · Low · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 12)
**feature-08's note to p2-15 and card p2-15.m2 are out of date**

feature-08's "For p2-15" note (lines 216–223) still says SPEC says three files. Card `p2-15-spec-index.m2-changed-by-gaps` AC1 asks to rebuild the "Changed by" lines that p2-20 removed.

- [ ] AC1 — feature-08's note says the edits were made by p2-20.
- [ ] AC2 — p2-15.m2 is re-scoped to what is still open, or closed with the reason, dated.

### p2-20.m9-f5-answer-key-f2-numbers
`p2-20-spec-reconcile.m9-f5-answer-key-f2-numbers` · Low · p2-20-spec-reconcile review round 1, 2026-12-23 (finding 13)
**SPEC F5's answer key and F2's extras numbers**

SPEC F5 says "one answer key" with no condition (feature-05 AC1 has one only with MCQs or QnA). F2 step 2 says the extras come "in fixed numbers" without the numbers (feature-05 D4: 3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements).

- [x] AC1 — F5 conditions the answer key, and F2 step 2 gives D4's numbers; SPEC.md stays within 300 lines.

*Resolved 2026-12-29 (p5-09 seeding coordinator edit, plan `plans/feature-02-order.md` Risk 9; owner-delegated 2026-12-28: recommended option):* SPEC F2 step 2 now gives the numbers and F5 conditions the answer key on MCQs or QnA; SPEC.md is 276 lines.
