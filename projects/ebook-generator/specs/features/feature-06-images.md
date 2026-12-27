---
id: feature-06-images
title: Make and place images in one style
flow: F6
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-06 — Make and place images in one style

> Acceptance criteria for flow F6 of [SPEC.md](../SPEC.md). Behaviour only. Written by `p2-07-feature-06-images`.
> Owner answers from this card's interview are O1 to O18; O19 to O21 were delegated by the owner to the writer's
> recommended option ("owner-delegated") in [Open questions](#open-questions); `p2-15` carries
> them into SPEC.md and TRACEABILITY.md.

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [User story](#user-story)
3. [Terms used here](#terms-used-here)
4. [States and edge cases](#states-and-edge-cases)
5. [Data in / data out](#data-in--data-out)
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — all answered; O1 to O18 by the owner, O19 to O21 delegated
8. [Assumptions](#assumptions) — points with one real answer, stated by the writer, not the owner
9. [Traceability](#traceability)

## Acceptance criteria

Numbered, observable, independently checkable. "The book's style" means its style guide (see
[Terms](#terms-used-here)). The image places, their number per page and the captions' layout are F5's templates.

### A. One style per book

- **AC1** — Given the order form, when the user reaches the image style, then they see the preset styles on
  offer, each with a sample image, with their book type's default preset already chosen, and may pick another (O1,
  O13).
- **AC2** — Given an accepted order with preset style S, when the book is generated, then every AI image in it,
  the cover's included, is made with one image model, the one the tier uses when the order is accepted (R6;
  chosen in Phase 4), and with S's one style prompt and one reference image; that model is the book's image model
  from then on (C4, O1).
- **AC3** — Given a book made with style S and image model M, when any later version is made (an edit, a rewrite
  with AI, a fix, an image swap), then every AI image and restyled upload added in it is made with M, S's style
  prompt and reference image, and the book's character reference pictures (AC5), even if the tier now uses another
  model, no tier uses M any more, or the admin has retired S since (C4, O13). Only AC36 changes M, and only when M
  is a retired model (see Terms).
- **AC4** — Given the admin view, when the admin adds a preset style, then it is offered on the order form from
  then on; when the admin retires one, then it is no longer offered and the books that use it keep it (O13).
- **AC5** — Given a children's picture book in which a main character appears in more than one image, when the
  book is generated, then that character is made from one reference picture of it in every image it appears in,
  and the AI judge fails an image whose character does not match that picture (O6).
- **AC6** — Given any AI image, when the AI judge checks the version, then an image that shows lettering of any
  kind (words, labels, signs) fails; every word about an image is in its caption, in the book's language
  (O9, R4).

### B. Number and quality by tier

- **AC7** — Given an order in tier T, when the book is generated, then it holds T's number of images, AI images
  and uploads together, at T's image quality (R6, O3). The numbers per tier are set in Phase 4 (SPEC §Left to
  Phase 4).
- **AC8** — Given an order with U uploads in tier T, when the book is generated, then it holds U uploads and T's
  number of images minus U AI images: each upload takes the place of one AI image (O3).
- **AC9** — *Error path.* Given the order form in tier T, when the user tries to add more uploads than T's number
  of images, then the extra upload is not accepted and the form says how many T allows (O3).

### C. Uploads with an order

- **AC10** — Given the order form, when the user adds an upload, then it is accepted only after the user ticks
  that they own or may use it; the tick is recorded with the order and kept with the book (O10).
- **AC11** — Given a JPEG, PNG, WebP or HEIC file of 20 MB or less that the app can read, when the user uploads it,
  then it is accepted (O12).
- **AC12** — *Error path.* Given a file of another type, over 20 MB, or one the app cannot read, when the user
  uploads it, then it is refused with the reason and the accepted types and size, before any charge, and the rest
  of the form is kept (O12, F6).
- **AC13** — *Error path.* Given an upload showing content on the refused list (R16), when the user uploads it,
  then it is refused with the reason, before any charge, and the rest of the form is kept (R16, F6).
- **AC14** — Given an accepted upload that would print below 300 DPI at the size of its image place, when the user
  goes to pay (or saves a swap, AC27), then they are told which upload may print blurred, and may replace it or go
  on; nothing is refused for it (O7; `image-consistency` C7.1). Where the place is not known before paying (AC16,
  AC17), the size is that of the largest image place the book's template has, the cover's included, and the notice
  says it may print blurred if placed that large (O19).
- **AC15** — Given the user took the free preview (F2 step 4), when they add an upload, then they pick a chapter
  or the cover from the preview's contents, and the upload takes that chapter's next image place (O2, O16).
- **AC16** — Given no free preview, when the user adds an upload, then they write a few words on where it belongs,
  and the generated book has it in the chapter (or cover) those words describe; where the words fit several, in the
  first of them in book order; where they fit none, in the first chapter with a free image place. Either way the
  upload is in the book, AC17 applies when that chapter is full, and the user is told where each such upload went
  (O16, O20).
- **AC17** — Given more uploads attached to one chapter than its image places, when the book is generated, then
  each extra one is in the nearest chapter with a free image place, replacing an AI image there, and the user is
  told where each went (O17).
- **AC18** — Given an upload not marked "keep original", when the book is generated, then the upload appears
  restyled in the book's style (C4, R19).
- **AC19** — Given an upload marked "keep original", when the book is generated, then it appears unrestyled, with
  only the theme's frame and caption style (R19).
- **AC20** — Given a restyled upload, when the AI judge checks the version, then it fails one that shows refused
  content (R16) or broken figures or faces; lettering carried over from the upload does not fail it, and its fit to
  its place is not judged (O14).

### D. When an image cannot be made

- **AC21** — *Error path.* Given an order or a fix, when an AI image cannot be made or fails the AI judge, then it
  is made again, up to 2 times within the attempt; if it still fails, the attempt fails and counts as one of the 3
  more attempts (R49, R32, R39), and the order or fix then follows its own failure path (F3, F10).
- **AC22** — *Error path.* Given an order or a fix, when a restyled upload still fails after its 2 remakes, then
  the book is delivered with that upload unrestyled, with only the theme's frame and caption style, as if marked
  "keep original", and the user is told which upload and why; the attempt does not fail for it (O15).
- **AC23** — Given a generated version with AI images, when the AI judge checks it, then it fails an AI image that
  shows refused content (R16), does not fit its place or caption, or has broken figures, and AC21 applies (O5).

### E. Rewrites, fixes and checks

- **AC24** — Given a "rewrite with AI" of a chapter, its tips, worksheet or QnA, when the new version is made, then
  every image of that chapter is the same as in the version rewritten (O8, R47).
- **AC25** — Given a fix (F10) that makes images, when the fixed version is made, then those images follow AC2,
  AC3, AC5, AC6, AC23 and AC36 (C4, R12).
- **AC26** — Given a paid "check with AI" on a version (R29), when it runs, then its report includes the AI
  judge's findings on the images (AC5, AC6, AC20, AC23), and it changes no image (R29, O5).

### F. Swapping an image in the editor

- **AC27** — Given a version open in the editor, when the user swaps an image, the cover's included, then they may
  put in its place an upload (restyled, or marked "keep original") or a new AI image from a description they
  write; the page layout does not change, and saving makes a new version with its four files (O4, C5, F7).
- **AC28** — Given a swap for an upload marked "keep original", when the user saves, then no credits are taken
  (O4).
- **AC29** — Given a swap for a restyled upload or a new AI image, when the user confirms, then they first see
  its price in credits, and the credits are taken only on confirming (O4, R7).
- **AC30** — Given a swap upload, when the user adds it, then AC10 to AC14 apply as for an order (O7, O10, O12, R16).
- **AC31** — Given a new AI image from a description, when it is made, then it follows AC2, AC3, AC5, AC6 and AC36,
  and is checked as AC23 says, its caption included (O4, O5).
- **AC32** — Given a paid swap, when it is not done within 5 minutes, then the user sees that it is taking longer
  (O11, R42).
- **AC33** — *Error path.* Given a paid swap that fails (it cannot be made, or fails the AI judge), when it fails, then it gets up to 3 more attempts; when they are used up, and at the latest at 30
  minutes, its credits return at once and the version stays as it was; the book's own payment is never touched
  (O11, R38, R42).
- **AC34** — *Error path.* Given too few credits for a paid swap, when the user confirms it, then nothing is
  charged or changed, and they are offered a pack or the plan (O4, F7).
- **AC35** — Given a placed upload in the editor, when the user moves it to another image place, then the upload
  and the image in that place trade places, no image is lost, no credits are taken, and saving makes a new version
  (O16, O18).
- **AC36** — Given a book whose image model M is a retired model (its provider no longer serves it; see Terms),
  when a version that adds an image is made (a paid swap or a fix), then every AI image and restyled upload of the book is remade in that version with the
  tier's current model, S's style prompt and reference image and the book's character references, so the book
  still has one model, which becomes its image model; "keep original" uploads are untouched. Before confirming a
  paid swap the user is told this and that the price is the swap's alone, and may cancel at no cost; a fix tells
  the user in its notice. AC21–AC23 and AC33 apply to the remade images (C4, O21).

## User story

As a user ordering or editing a book, I want every picture in it to look like it belongs to one book, my own
photos included unless I say otherwise, so that the book looks professionally made and I can sell it (R21, N8).

## Terms used here

| Term | Means exactly |
|---|---|
| Style guide | A book's one image model, one style prompt and one reference image (C4). The model is the one its tier used when the order was accepted (R6, Phase 4), kept for every version unless AC36 replaces it; the style prompt and reference image come from the preset style chosen at order (O1) |
| Preset style | One of 4 to 6 styles at launch, designed in Phase 3, each with a sample; the admin may add or retire one (O13) |
| AI image | An image the app makes from a description, not from an upload |
| Restyled upload | A user's upload redrawn in the book's style (R19) |
| "Keep original" | A mark on an upload: it is not restyled and gets only the theme's frame and caption style (R19) |
| Retired model | An image model its provider no longer serves, so no image can be made with it. The app moving a tier to another model, or no tier using a model any more, does not retire it (AC3, AC36) |
| Main character | In a picture book, a character that appears in more than one image (AC5) |
| Paid swap | Replacing an image with a restyled upload or a new AI image, for credits (O4) |

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | The order form with no uploads, the type's default style chosen | Uploads are optional (R2) |
| loading | An upload in progress; a paid swap in progress, "taking longer" after 5 minutes | AC32 |
| partial | Generation's image stage on the progress page | F3 shows stages |
| error (recoverable) | An upload refused with the reason (AC12, AC13); too many uploads (AC9); a low-resolution warning (AC14); too few credits (AC34) | Nothing charged |
| error (fatal, for one action) | A paid swap that failed: credits back, version unchanged (AC33). An order or fix whose images keep failing ends by F3 or F10 (AC21) | |
| degraded | A restyled upload placed unrestyled, with the reason (AC22); an upload moved to another chapter, with where (AC17) | The book is still delivered |
| success | Every image in its template place, in the book's style or marked "keep original" | SPEC F6 Success |

## Data in / data out

**In:** a preset style (required; the type's default unless changed); per upload: the file (JPEG, PNG, WebP or HEIC,
≤ 20 MB), the rights tick (required), a chapter or the cover from the preview's contents or a few words on where
it belongs, and an optional "keep original" mark. At most the tier's number of images in uploads. In the editor:
an upload or a description for a new AI image, and the image place.
**Out:** a version whose images sit in their template places in all four files (R9), with a caption each where
the template gives one; notices: low resolution (AC14), where moved uploads went (AC17), unrestyled uploads and
why (AC22).
**Persisted:** with the book (C2): its style guide (image model and preset style), the character reference pictures (AC5), each upload as sent,
its mark, placement and rights tick, and every version's images. All of it is deleted with the account (R14).

## Out of scope

- The image places in each template, captions' layout, and the theme's frame and caption style → feature-05.
- The order form as a whole, the free preview and its limits → feature-02; generation stages and timing → feature-03.
- The editor's text edits and "rewrite with AI" → feature-07; fixes and their windows → feature-10.
- The preset styles' look and samples → Phase 3 design; image models, numbers and quality per tier → Phase 4.
- Prices of a paid swap as numbers → the admin (F11), from Phase 4's costs.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

O1 to O18 were asked of the owner with `AskUserQuestion` in this card's interview. O19 and O20 arose in round 1
of the review, and O21 in fix card `.f1-model-across-versions` (owner confirmed "go ahead with recommended" again
on 2026-12-23), after the owner told the coordinating session on 2026-12-22 to go ahead with the recommended
approach; they are the writer's recommended option, decided by that delegation, and the owner reviews them at the
Phase 2 sign-off. None is open.

| # | Question | Blocks | Asked | Answer |
|---|---|---|---|---|
| O1 | Who chooses a book's image style? | AC1, AC2 | 2026-12-22 | owner 2026-12-22: the user picks a preset style on the order form, each shown with a sample; each book type has a default |
| O2 | Where do uploads go? | AC15 | 2026-12-22 | owner 2026-12-22: the user attaches each upload to a chapter or the cover; it takes that chapter's next image place |
| O3 | Uploads within the tier's image count, or on top? | AC7–AC9 | 2026-12-22 | owner 2026-12-22: within; each upload replaces one AI image; the tier's count is the most uploads allowed |
| O4 | What can an editor swap use, and at what cost? | AC27–AC29, AC34 | 2026-12-22 | owner 2026-12-22: an upload (restyled) or a new AI image from the user's description, each for credits; a "keep original" upload is free |
| O5 | Does the validator check AI images? | AC23, AC26 | 2026-12-22 | owner 2026-12-22: the AI judge checks each AI image for refused content, fit to its place and caption, stray text and broken figures; a failing one is remade (R49) |
| O6 | Same character on every page of a picture book? | AC5 | 2026-12-22 | owner 2026-12-22: yes; one reference picture per main character, used wherever it appears; the judge checks it |
| O7 | An upload too small to print sharply? | AC14 | 2026-12-22 | owner 2026-12-22: the user is warned before paying or saving and decides; nothing is refused |
| O8 | Does a rewrite with AI remake its chapter's images? | AC24 | 2026-12-22 | owner 2026-12-22: no; the images stay; the user may swap one |
| O9 | May AI images contain words? | AC6 | 2026-12-22 | owner 2026-12-22: no; words go in captions; the judge fails stray lettering |
| O10 | Must the user confirm rights to an upload? | AC10 | 2026-12-22 | owner 2026-12-22: yes; one tick, recorded with the book |
| O11 | Rules for a paid swap that fails or is slow? | AC32, AC33 | 2026-12-22 | owner 2026-12-22: the same as a rewrite with AI (R38, R42) |
| O12 | Which upload files are accepted? | AC11, AC12 | 2026-12-22 | owner 2026-12-22: JPEG, PNG, WebP and HEIC, up to 20 MB each; others refused with the accepted list |
| O13 | How many preset styles, and who manages them? | AC1, AC3, AC4 | 2026-12-22 | owner 2026-12-22: 4 to 6 at launch, designed in Phase 3; the admin may add or retire one; a retired one stays on its books |
| O14 | Does the AI judge check a restyled upload? | AC20 | 2026-12-23 | owner 2026-12-23: yes, for refused content and broken figures or faces; carried-over lettering allowed; fit to place not judged |
| O15 | A restyled upload that still fails in an order or fix? | AC22 | 2026-12-23 | owner 2026-12-23: it goes in as "keep original" and the user is told which and why; the book is delivered |
| O16 | How does the user pick a chapter when chapters do not exist yet? | AC15, AC16, AC35 | 2026-12-23 | owner 2026-12-23: from the free preview's contents if taken, else a few words; the user may move it in the editor later, free |
| O17 | More uploads in a chapter than its image places? | AC17 | 2026-12-23 | owner 2026-12-23: the extras go to the nearest chapter with a free place, and the user is told where |
| O18 | Moving an upload onto a place that holds an AI image? | AC35 | 2026-12-23 | owner 2026-12-23: the two trade places, free; the AI image may then sit where it was not drawn for, and the user may swap it (paid) |
| O19 | The low-resolution warning when an upload's place is not known before paying? | AC14 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: measure against the largest image place the template has, cover included, and say it may print blurred if placed that large |
| O20 | A no-preview upload whose words fit several chapters or none? | AC16 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: several → the first in book order; none → the first chapter with a free image place; the user is told where each went |
| O21 | A book's image model is retired by its provider, and a swap or fix needs a new image? | AC36 | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: that version remakes all the book's AI images and restyled uploads with the tier's current model and the same style, at the swap's price alone; the user is told first and may cancel |

## Assumptions

Points with one real answer, decided by the writer of this file and not the owner:

- The image model in a book's style guide is its tier's at the time the order is accepted, not the preset's (AC2):
  SPEC leaves "AI models per tier" to Phase 4 and R6 makes tiers differ by image quality; a preset gives only the
  style prompt and reference image.
- A book keeps its style guide, model and character references included, in every version, even when its tier
  later moves to another model (AC3): C4 and KICKOFF §3 Images say the same model for every image of a book, and a
  version is still that book.
- A fix (AC25) and a new AI image in a swap (AC31) follow the same image rules as generation: C4 names every image.
- "Check with AI" reports on images (AC26): it is the AI judge (SPEC glossary), and the judge checks images (O5).
- A paid swap shows its price before it is charged (AC29): R7's rule that a user pays the price they saw.
- A version's images are the same in its screen PDF, print-ready PDF and EPUB: they are one version (R9, C2).
- Moving a placed upload in the editor (AC35) makes a new version, as every edit does (SPEC glossary "Version").

## Traceability

| AC | Source |
|---|---|
| AC1 | owner 2026-12-22 (O1, O13) |
| AC2 | SPEC C4; KICKOFF §3 Images; R6 and SPEC §Left to Phase 4 (models per tier); owner 2026-12-22 (O1); assumption above |
| AC3 | SPEC C4; KICKOFF §3 Images; owner 2026-12-22 (O6, O13); assumption above |
| AC4 | owner 2026-12-22 (O13) |
| AC5 | owner 2026-12-22 (O6) |
| AC6 | owner 2026-12-22 (O9); R4 |
| AC7 | R6; owner 2026-12-22 (O3); SPEC §Left to Phase 4 (image counts per tier) |
| AC8, AC9 | owner 2026-12-22 (O3) |
| AC10 | owner 2026-12-22 (O10); R21 |
| AC11, AC12 | SPEC F6 Failure modes; owner 2026-12-22 (O12) |
| AC13 | R16; SPEC F6 Failure modes |
| AC14 | owner 2026-12-22 (O7); owner-delegated 2026-12-22 (O19); `image-consistency` C7.1 (300 DPI per KDP; Calc, CONFIRMED) |
| AC15 | owner 2026-12-22 (O2), owner 2026-12-23 (O16); R45 |
| AC16 | owner 2026-12-23 (O16); owner-delegated 2026-12-22 (O20) |
| AC17 | owner 2026-12-23 (O17) |
| AC18, AC19 | R19; SPEC C4; KICKOFF §3 Images |
| AC20 | owner 2026-12-23 (O14); `image-consistency` C5.2 (PARTIAL: details can still change) |
| AC21 | SPEC F6 Failure modes; R49, R32, R39 |
| AC22 | owner 2026-12-23 (O15) |
| AC23 | KICKOFF §3 Content validator; owner 2026-12-22 (O5) |
| AC24 | owner 2026-12-22 (O8); R47 |
| AC25 | SPEC C4; R12; assumption above |
| AC26 | R29; owner 2026-12-22 (O5); assumption above |
| AC27 | KICKOFF §3 Editable by users (image swap; layout fixed); SPEC C5, F7; owner 2026-12-22 (O4) |
| AC28, AC29 | owner 2026-12-22 (O4); R7 (price seen first) |
| AC30 | owner 2026-12-22 (O7, O10, O12); R16 |
| AC31 | owner 2026-12-22 (O4, O5); SPEC C4 |
| AC32, AC33 | owner 2026-12-22 (O11); R38, R42 |
| AC34 | SPEC F7 Failure modes; owner 2026-12-22 (O4) |
| AC35 | owner 2026-12-23 (O16, O18) |
| AC36 | SPEC C4; KICKOFF §3 Images (same model for every image); owner-delegated 2026-12-22 (O21) |

NFRs this flow feeds but does not own: N1 (image cost is part of a Basic book's ₹10) and N2 (images are made
within the 30 minutes) are measured as F3 and Phase 4 state; N8 (looks) is scored on whole sample books in Phase 7.
SPEC F6 names no NFR of its own.
