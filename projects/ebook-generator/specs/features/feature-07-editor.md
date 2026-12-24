---
id: feature-07-editor
title: Edit a book and make a new version
flow: F7
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-07 — Edit a book and make a new version

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
   - [A. Open, draft, save](#a-open-draft-save) AC1–AC6
   - [B. What the user may edit](#b-what-the-user-may-edit) AC7–AC10
   - [C. Checks after a user's own edit](#c-checks-after-a-users-own-edit) AC11–AC15
   - [D. Rewrite with AI](#d-rewrite-with-ai) AC16–AC22, AC38
   - [E. Swap an image](#e-swap-an-image) AC23–AC28
   - [F. Check with AI](#f-check-with-ai) AC29–AC32
   - [G. Every paid AI action: cost, time, failure, notice](#g-every-paid-ai-action-cost-time-failure-notice) AC33–AC37
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Assumptions](#assumptions) — points with one real answer, stated, not asked
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — all answered by the owner
8. [Traceability](#traceability)

Terms are SPEC.md's glossary. Here also: **V** is the version the user opened; **N** is the pages ordered;
a **paid AI action** is a rewrite with AI, a paid image swap (AC24, AC25) or a check with AI; a **user's own
edit** is any change typed or uploaded by the user that no AI makes, a "keep original" upload included.

## User story

As a user, I want to change the words and pictures of a book I own, and to pay for an AI rewrite or an AI check
when I want one, so that the book says what I want while keeping its look, its page count and every earlier
version.

## Acceptance criteria

### A. Open, draft, save

- **AC1** — Given a signed-in user and any version V of their own book in My Library, when they choose to edit V,
  then the editor opens V's content and shows its page count and the allowed range N to N+2.
- **AC2** — Given the editor open on V, when the user changes an editable part and saves, then a new version
  appears in My Library with its screen PDF, print-ready PDF and EPUB, holding the change; V is unchanged and
  each of V's four files still downloads.
- **AC3** — Given a user's own edit saved as in AC2, then the user's credit balance is the same as before, and
  the admin view's cost of making that book (F11) shows no AI cost for the new version.
- **AC4** — Given a book with versions V1, V2 and V3, when the user edits V1 and saves, then the new version is
  V1's content plus the edits, and V1, V2 and V3 are unchanged.
- **AC5** — Given unsaved edits on V, when the user leaves the editor (closes the tab, signs out, or loses the
  connection) and later opens V to edit again, then the unsaved edits are offered back, and stay until the user
  saves them (AC2) or discards them; discarding shows V's content again and makes no version.
- **AC6** — Error path: Given a book of another user, when a user tries to open it in the editor, then they are
  refused and see none of its content, and no version of it changes.

### B. What the user may edit

- **AC7** — Given the editor on V, then the user can change, where V has that part: the title, subtitle and
  author; each chapter's text, a course chapter's one-line intro included; its tips, worksheet text and QnA text;
  its MCQs (question, options and the marked answer); its "how much did you learn" checklist statements; the back
  cover's description, of 1 to 4 paragraphs (feature-05 AC6, D1; owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md)
  X4; owner 2026-12-24); every image's caption, which is editable text; and any image, the front cover's included,
  by a swap (section E). A part the book does not have (an extra not ordered; a checklist in a picture book) is not
  offered.
- **AC8** — Given the editor on V, then it offers no way to change the cover layout, the page layout, the book
  type's sections, the number or order of chapters, or the disclaimer page and its wording. A user's edit
  changes text only: it adds or removes no section, step, case or page; a change of shape goes through Rewrite
  with AI (section D; owner 2026-12-24).
- **AC9** — Given the title, subtitle or author field, when the user types past the length the fixed cover
  fits, then the editor shows the limit and takes no more characters; every saved cover matches its template.
- **AC10** — Given a user's own edit saved, then every word the user typed is in the new version as typed: no
  check and no step of the app changes, corrects or replaces it.

### C. Checks after a user's own edit

- **AC11** — Given the editor on V, while the user edits, then the page count shown is the count the version
  would have if saved now.
- **AC12** — Error path: Given edits that would give the book fewer than N or more than N+2 pages, when the user
  saves, then nothing is saved and no version is made; the editor says the page count and the allowed range,
  and keeps the edits for the user to change.
- **AC13** — Given edits within N to N+2 pages that fail any other free check (for example: readability for
  the book's reader level and language, a required section left empty, an MCQ with no marked answer), when the
  user saves, then each failure is listed as a warning naming its part, and the user may go back and fix it or
  save anyway; saving anyway makes the version as in AC2.
- **AC14** — Given a user's own edit saved, then only the free checks run on the new version: no AI judge runs
  and no credits are spent, and the version shows its free checks' result and no AI judge result.
- **AC15** — Given a book that has a disclaimer page, when the user saves an edit, then the new version still
  has the page, with the wording in force when the book was ordered (feature-04 D2), counted within N to N+2. Given an unticked book with no
  disclaimer page, a user's own edit adds none, whatever the user wrote; only the paid check with AI (section F)
  judges the content, and it adds nothing either.

### D. Rewrite with AI

- **AC16** — Given a saved version V, when the user chooses "rewrite with AI" on one chapter, or on one chapter's
  tips, worksheet or QnA, gives instructions and confirms the cost (AC33), then the rewrite acts on that one part,
  following the user's instructions; every other part of the book is as in V, except as AC17 and AC20 say.
- **AC17** — Given a chapter rewrite of a book whose order included MCQs or the checklist, when it succeeds, then
  that chapter's MCQs and checklist in the new version are remade to match the new chapter text, at no extra
  cost; that chapter's tips, worksheet and QnA are as in V.
- **AC18** — Given a rewrite that succeeds, then its version has passed the validator as feature-04 AC2 says: the
  free checks on the whole version, and the AI judge on the rewritten part (with the MCQs and checklist AC17
  remakes), its repetition judged against the rest of the book; it is laid out in its type's template (F5) and
  appears in My Library as a new version with its four files, made from V; the user sees that it passed.
- **AC19** — Given a rewrite running on V, when the user meanwhile edits and saves V or another version, then
  that save succeeds as in AC2, and the rewrite still ends as its own new version made from V, without the edits
  saved meanwhile; every version stays in My Library.
- **AC20** — Given an unticked book, when the AI judge finds medical, legal or financial content in the
  rewritten version, then the disclaimer page is added, within N to N+2 pages, and the user is told why; but if
  the user confirmed at order time that the book is not, the version is delivered as it is and the finding is
  recorded and shown to the admin.
- **AC21** — Given a rewritten version whose rewritten part (with what AC17 remakes) fails a check, its
  template on its own pages included, that is outside N to N+2 pages, or that has a character that cannot be
  shown on any page (feature-04 AC13, AC15), when the attempt continues, then only the rewritten part is
  regenerated, lengthened or shortened, up to 2 times within the attempt; if it still fails, the attempt has
  failed (AC36), and no file with a page outside N to N+2 or a character that cannot be shown is delivered.
- **AC22** — Given a rewrite that succeeds, then the user's balance is lower by the cost shown (AC33) and by
  nothing else; the book's own payment is not touched.
- **AC38** — Given V with a part the user wrote that fails a free check (saved past a warning, AC13) or that the
  AI judge would score low, when the user rewrites a different part with AI, then that part is not judged by
  the AI judge, not regenerated and not changed; a free check that fails only on it is shown to the user as a
  warning, as after their own edit, and does not fail the attempt; so is a difference from the template
  (feature-04 AC14) on a page not rewritten. The rewrite succeeds or fails on its own part, the page count, and
  a character that cannot be shown on any page (AC21), as feature-04 AC2, D1 and D4 say.

### E. Swap an image

- **AC23** — Given any image, the front cover's included, when the user swaps it for their own upload marked
  "keep original", then the upload is placed as it is, with only the theme's frame and caption style, as a
  user's own edit: it joins the user's unsaved edits, is saved with them as in AC2, and costs nothing.
- **AC24** — Given any image, when the user swaps it for their own upload not marked "keep original" and confirms
  the cost (AC33), then the upload is restyled to the book's one style guide, and the result is saved at once as
  its own new version made from the version the swap started on, with the new image in the old one's place; the
  user's unsaved edits are untouched.
- **AC25** — Given any image, when the user describes a new image and confirms the cost (AC33), then a new AI
  image in the book's style guide (its one model, style prompt and reference image) is made and saved as in AC24.
- **AC25a** — Given a book whose image model is retired (feature-06 AC36), when the user starts a swap of AC24 or
  AC25, then before confirming they are told that the swap remakes every AI image and restyled upload of the book
  with the tier's current model, for the swap's price alone, and may cancel free; confirmed, the saved version
  has every such image remade (feature-06 O21; owner 2026-12-23, X6).
- **AC26** — Error path: Given an upload the app cannot read, or one showing refused content (the public list),
  when the user swaps it in, then it is refused with the reason, nothing is charged, and no version changes.
- **AC27** — Error path: Given a description asking for refused content (the public list), when the user asks
  for a new AI image, then it is refused with the reason, before any charge, and no version changes.
- **AC28** — Given a version made by a paid image swap, then only the free checks run on it, as for a user's own
  edit (AC13, AC14).

### F. Check with AI

- **AC29** — Given any version of the user's book, when the user confirms a "check with AI" (AC33), then the AI
  judge checks that version for accuracy, simplicity at its reader level, repetition, fit to the topic, and
  medical, legal or financial content, and the user gets a report of what it found, naming the part each
  finding concerns.
- **AC30** — Given a check with AI that has ended, then no version was made or changed, no text was replaced,
  and no disclaimer page was added, even when the report finds medical, legal or financial content.
- **AC31** — Given a finished check, then its report is kept with the version it checked, and the user can open
  it again from that version at any time.
- **AC32** — Given a check that ends with a report listing problems, then the check has not failed: its credits
  are not returned.

### G. Every paid AI action: cost, time, failure, notice

- **AC33** — Given a paid AI action chosen, before the user confirms it, then its cost in credits is shown, and on
  confirming exactly that many credits leave the balance.
- **AC34** — Error path: Given a balance below the action's cost, when the user confirms, then nothing is charged
  and nothing starts, and the user is offered a credit pack or the plan.
- **AC35** — Given a paid AI action that succeeds on its first attempt, then it ends within 5 minutes of the user's
  confirmation; given one not ended at 5 minutes, then the user sees that it is taking longer.
- **AC36** — Error path: Given an attempt that fails (it cannot finish; or, for a rewrite, its version does not
  pass the validator after AC21, as AC38 limits it), then up to 3 more attempts are made. When they are used up, or at 30 minutes
  from confirmation if that is sooner: the action's credits return to the balance at once, and returned plan
  allowance credits never expire; no new version is made, then or later; the version it started from is
  unchanged; and the book's own payment is not touched.
- **AC37** — Given the user is away from the app while a paid AI action runs, when it ends, done or with its
  credits returned, then the user gets an in-app notice and an email, in the app language they chose, saying
  which.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | Parts the book does not have are not offered | AC7 |
| loading | V's content opening; a paid AI action "working", then "taking longer" after 5 minutes | AC1, AC35 |
| partial / in progress | Unsaved edits, offered back after leaving; a paid AI action running while the user edits | AC5, AC19 |
| error (recoverable) | Page count outside N to N+2: cannot save; other failed checks: warnings; too few credits: pack or plan; refused upload or description; failed paid action: credits back | AC12, AC13, AC34, AC26, AC27, AC36 |
| error (fatal) | Another user's book: refused | AC6 |
| success | A new version with its four files in My Library; a check's report, kept | AC2, AC18, AC24, AC31 |

Edge cases: an edit to an older version (AC4); a rewrite and a user's save at the same time (AC19); a cover
image swap (AC7, AC23); a rewrite that finds sensitive content (AC20); a check that finds problems (AC32); a
paid action still running at 30 minutes (AC36).

## Data in / data out

**In:** the version opened; for a user's own edit, the new text of an editable part (title, subtitle and author
no longer than the cover fits) or an upload with its "keep original" mark; for a rewrite, the part and the
user's instructions; for a paid image swap, an upload or a description; for a check, the version.
**Out:** a new version with its screen PDF, print-ready PDF and EPUB (F8); for a check, a report; in-app notices
and emails for paid AI actions; credits taken, or returned on failure.
**Persisted:** every version, unchanged once made; unsaved edits per version until saved or discarded; each
check's report with its version; a rewrite's version starts its own 7-day fix window (R41, F10).

## Assumptions

Each point has one real answer, given by the source named; none is an owner answer. (S4 was withdrawn in the
round-1 fix: its price is the owner's answer Q3, and where the swap goes is Q12.)

| # | Assumption | From |
|---|---|---|
| S1 | The disclaimer page, the book type's sections, and the number and order of chapters are not editable (AC8) | SPEC Roles (a user cannot remove a disclaimer page); C3, C5, KICKOFF §3 Editable (the list of editable parts; layout fixed) |
| S2 | Editing an older version makes a new version from it, and no version is ever changed (AC4) | SPEC glossary "Version"; C2 |
| S3 | A paid AI action shows its credit cost before the user confirms, and charges exactly that (AC33) | R7: a user is charged the price they saw before ordering |
| S5 | A version made by a paid image swap gets only the free checks (AC28), and a description is checked against the refused list before any charge (AC27) | F4's trigger names generated and rewritten versions only; R16 |
| S6 | A user's own edit never adds a disclaimer page (AC15) | R28 (free checks only), R29 (the check with AI changes nothing) |

## Out of scope

- Fixing a version for free within 7 days, and a rewrite's own fix window → feature-10.
- What the validator's free checks and AI judge measure, and their limits → feature-04.
- The four templates and how a version is laid out → feature-05.
- How images are made and restyled, and the style guide → feature-06.
- Downloads and file formats → feature-08. Buying credits → feature-09. Account deletion while a paid AI action
  runs → feature-01. Prices of paid AI actions as numbers → the admin (F11), from Phase 4 costs.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

Q1-Q11 were asked of the owner on 2026-12-22 through the spec interview, and the owner picked each answer;
where the label alone is short, the option's own words are quoted. Q12 is "owner-delegated 2026-12-22:
recommended option": the owner told the coordinating session to take the recommended option, and reviews it
at the Phase 2 sign-off. Q13 was not asked here: `p2-05` settled it for feature-04 the same way (its D1), and
this file follows it. None is open.

| # | Question | Blocks | Asked of the owner on | Answer |
|---|---|---|---|---|
| Q1 | What happens to a chapter's MCQs and checklist when the chapter is rewritten with AI? | AC17 | 2026-12-22 | "Remade with it": the rewrite "also remakes that chapter's MCQs and checklist to match the new text, in the same price. Tips, worksheet and QnA stay as they are" |
| Q2 | May the user edit MCQs and checklist statements by hand? | AC7 | 2026-12-22 | Yes, both |
| Q3 | What may an image be swapped for, and does it cost? | AC23–AC25 | 2026-12-22 | "Upload or AI, both paid": "Swap for the user's own upload (restyled for credits, or 'keep original' for free) or for a new AI image from the user's description, for credits" |
| Q4 | May the user edit a book while a rewrite runs? | AC19 | 2026-12-22 | Yes; the rewrite ends as its own version, made from the version it started on |
| Q5 | What happens when a paid image swap fails? | AC36 | 2026-12-22 | As for a rewrite (R38, R42) |
| Q6 | What happens to unsaved edits when the user leaves? | AC5 | 2026-12-22 | Kept as a draft until saved or discarded |
| Q7 | A title, subtitle or author too long for the cover? | AC9 | 2026-12-22 | Capped to what fits |
| Q8 | How is a user who left told a paid AI action ended? | AC37 | 2026-12-22 | In-app notice and email |
| Q9 | Where does a paid image swap's result go? | AC24 | 2026-12-22 | Its own new version, as a rewrite |
| Q10 | May the user swap the front cover's image? | AC7, AC23 | 2026-12-22 | Yes, like any image; the cover layout stays |
| Q11 | Is a check with AI's report kept? | AC31 | 2026-12-22 | Kept with the version it checked |
| Q12 | Does a free "keep original" swap join the user's unsaved edits, or become its own version at once? | AC23 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: it joins the unsaved edits and is saved with them |
| Q13 | In a rewrite, are parts that were not rewritten (the user's own text included) judged, and may they be regenerated? | AC18, AC21, AC38 | not asked here: settled by feature-04 D1 | owner 2026-12-23 (delegated 2026-12-22: recommended option, kept), decided in `p2-05` (feature-04 AC2, D1, narrowed by D4): only the rewritten part is judged and regenerated; a check failing only elsewhere is a warning, a template difference included, except the page count and a character that cannot be shown, which decide on any page |

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F7 trigger; R18, R28 (page count shown while editing) |
| AC2 | SPEC F7 success; C2, C5; R9; F8 |
| AC3 | C5; KICKOFF §3 Editable (text edits re-render with no AI cost); F11 (cost of each book) |
| AC4 | S2 |
| AC5 | owner 2026-12-22 (Q6) |
| AC6 | SPEC Roles (a user cannot see or change another user's books) |
| AC7 | SPEC F7 steps; C5; KICKOFF §3 Editable; R33, R46; owner 2026-12-22 (Q2, Q10); feature-05 D1; owner 2026-12-23 (X4); owner 2026-12-24 (captions editable; the course chapter intro; back cover 1 to 4 paragraphs) |
| AC8 | S1; SPEC Scope "not in v1" (cover and page layout); owner 2026-12-24 (text only; shape changes through Rewrite with AI) |
| AC9 | owner 2026-12-22 (Q7); N5 |
| AC10 | SPEC F7 ("the app never replaces the user's text"); R28 |
| AC11 | R28; R18 |
| AC12 | SPEC F7 failure modes; R18, R28; N3 |
| AC13 | R28; R31 (the free checks check readability); F4 free checks |
| AC14 | R28, R29; N6 (on a user's own edit, only through the paid check) |
| AC15 | N7, N3, R13; S6; feature-04 D2 |
| AC16 | R47; C5; SPEC glossary "Rewrite with AI" |
| AC17 | owner 2026-12-22 (Q1); card AC5 (`p2-19` round 1, finding 5) |
| AC18 | SPEC F7 steps and success; F4 trigger; F5; R10; feature-04 AC2 and D1 (owner-delegated 2026-12-22, Q13) |
| AC19 | owner 2026-12-22 (Q4) |
| AC20 | R36; F4 failure modes; N7 |
| AC21 | R49, R47; F4; F5 failure modes; N3, F12; feature-04 AC2, AC13, AC15, AC19, D1 and D4 (owner-delegated 2026-12-22, Q13) |
| AC22 | R38 (the book's payment untouched); S3 |
| AC23 | R19; C4; owner 2026-12-22 (Q3: "'keep original' for free"; Q10); owner-delegated 2026-12-22 (Q12) |
| AC24 | owner 2026-12-22 (Q3, Q9); C4 |
| AC25 | owner 2026-12-22 (Q3, Q9); C4; KICKOFF §3 Images |
| AC25a | feature-06 O21, AC36; C4; owner 2026-12-23 (X6) |
| AC26 | SPEC F6 failure modes; R16 |
| AC27 | R16; S5 |
| AC28 | S5; R28 |
| AC29 | R29; SPEC F4 steps (the AI judge); SPEC glossary "Check with AI" |
| AC30 | R29; SPEC glossary "Check with AI" (never adds a disclaimer page) |
| AC31 | owner 2026-12-22 (Q11) |
| AC32 | SPEC F7 failure modes ("a check that reports problems has not failed") |
| AC33 | S3; R7 |
| AC34 | SPEC F7 failure modes |
| AC35 | R42; N2; owner 2026-12-22 (Q5, for image swaps) |
| AC36 | R38, R42, R44; N4; SPEC F7 failure modes; owner 2026-12-22 (Q5, for image swaps) |
| AC37 | owner 2026-12-22 (Q8); R5; R17 (the same notice for a finished book) |
| AC38 | feature-04 AC2, AC14, D1 and D4 (owner-delegated 2026-12-22, Q13); N3, F12; R28 (save past warnings); SPEC F7 ("the app never replaces the user's text"); R28, R47 |
