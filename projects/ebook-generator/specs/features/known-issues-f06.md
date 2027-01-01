# Known issues — feature 06, images

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 15 open `p2-07-feature-06-images.…` follow-up cards
> (`.f1-model-across-versions.m*` included), under `factory/standards/review-loop.md` §Follow-up cards. One entry per
> card: its id, severity, source, title, Goal and acceptance criteria, copied word for word. "This card" in a criterion
> means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 06
2. [Medium](#medium) — 10 entries; each can change a criterion of `feature-06-images.md`
3. [Low](#low) — 5 entries; traces, template order, wording, tables
4. [p6-f05-07-lay-out-picture-book round 1, finding 9](#p6-f05-07-lay-out-picture-book-round-1-finding-9) — the picture book's worksheet drawing box is empty: no drawing is made for it

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 06, beside
  [feature-06-images.md](feature-06-images.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.
- The image model is deferred (`p4-09`, HANDOFF §Decisions 2026-12-28); entries on a model (f1.m1, f1.m2, f1.m4) are
  read again once it is chosen.

## Medium

### f1.m1-fix-scope-on-retired-model
`p2-07-feature-06-images.f1-model-across-versions.m1-fix-scope-on-retired-model` · Medium · review of p2-07-feature-06-images.f1-model-across-versions round 1, 2026-12-23 (finding 2, Medium)
**Feature 06: a fix's scope when AC36 remakes every image**

A fix that triggers AC36 remakes images in every chapter, while feature-10 limits a fix to "the parts the fix may change" (its AC11, and AC13, which runs the AI judge only on those parts); the p2-15 note records only that feature-10's notice must mention the remake.

- [ ] AC1 — feature-06 AC36 and feature-10's fix scope agree on which images a fix under a retired model remakes and judges, or the conflict is recorded on this card for p2-15 with the option chosen (owner asked, or delegated recommended option).
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### f1.m2-failed-restyle-under-ac36
`p2-07-feature-06-images.f1-model-across-versions.m2-failed-restyle-under-ac36` · Medium · review of p2-07-feature-06-images.f1-model-across-versions round 1, 2026-12-23 (finding 3, Medium)
**Feature 06: a failed restyle during an AC36 remake**

AC36 does not say whether an upload placed unrestyled after a failed restyle (AC22) is remade or left like a true "keep original" upload, and it cites AC22, which covers only an order or a fix, for a paid swap's remakes.

- [ ] AC1 — AC36 says what happens to an AC22 upload, and what a restyle that keeps failing during a paid swap's AC36 remake does (placed unrestyled, or the swap fails under AC33); owner asked or delegated where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### f1.m4-retired-vs-outage
`p2-07-feature-06-images.f1-model-across-versions.m4-retired-vs-outage` · Medium · review of p2-07-feature-06-images.f1-model-across-versions round 2, 2026-12-23 (finding 1, Medium)
**Feature 06: a retired model versus a temporary outage**

The "Retired model" Terms row (a model its provider "no longer serves, so no image can be made with it") does not say whether a temporary outage counts, and AC36 starts on exactly that condition.

- [ ] AC1 — The file says when a model counts as retired, so that a temporary outage leads to AC33's retries and not to AC36's whole-book remake; owner asked, or the delegated recommended option taken, where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m1-restyled-upload-remakes
`p2-07-feature-06-images.m1-restyled-upload-remakes` · Medium · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 4, Medium)
**Feature 06: a failing restyled upload's remakes**

No criterion says a failing restyled upload is remade: AC21 covers only "AI image", the Terms table says an AI image is not made from an upload, and AC22 assumes "its 2 remakes". Unclear whether a restyle that cannot be made at all takes the AC22 or the AC21 path.

- [ ] AC1 — A criterion states that a restyled upload that cannot be made, or fails the AI judge (AC20), is remade up to 2 times within the attempt (R49), and which path (AC21 or AC22) each kind of failure takes.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m2-move-low-res-warning
`p2-07-feature-06-images.m2-move-low-res-warning` · Medium · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 5, Medium)
**Feature 06: low-resolution warning when an upload is moved**

AC14 warns only on paying or saving a swap; AC35's move-and-save is not a swap, though O7 says "before paying or saving".

- [ ] AC1 — Moving an upload to a larger image place (AC35) gives the AC14 warning before saving, or the file says why not, traced to O7.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m3-refused-description
`p2-07-feature-06-images.m3-refused-description` · Medium · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 6, Medium)
**Feature 06: a paid swap's description asking for refused content**

A swap's new AI image from a user's description has no R16 refusal before charge: refused content only fails at the judge (AC31), then AC33 runs 3 more attempts and returns the credits with no reason given.

- [ ] AC1 — A description asking for refused content (R16) is refused with the reason before any charge, or the file states the behaviour the owner chooses; asked of the owner if it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m4-captions-on-rewrite
`p2-07-feature-06-images.m4-captions-on-rewrite` · Medium · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 7, Medium)
**Feature 06: captions after a rewrite, and images without a caption place**

AC24 keeps a rewritten chapter's images the same but says nothing of their captions, which hold every word about an image (AC6) and may change with the chapter text. AC6 does not say where words go when the template gives an image no caption place.

- [ ] AC1 — AC24 says what happens to a rewritten chapter's image captions, and AC6 says what happens when the template gives no caption place; owner asked where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m5-placement-criterion
`p2-07-feature-06-images.m5-placement-criterion` · Medium · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 8, Medium)
**Feature 06: a criterion for 'every image in its template place'**

No criterion asserts SPEC F6's success state that every image is in the place the template gives it; it is only in the States table and Data out.

- [ ] AC1 — A Given / when / then criterion asserts that every image of a version, AI images and uploads, is in an image place the template (feature-05) gives it.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m8-preview-chapter1-uploads
`p2-07-feature-06-images.m8-preview-chapter1-uploads` · Medium · review of p2-07-feature-06-images round 2, 2026-12-23 (finding 2, Medium)
**Feature 06: an upload attached to a previewed chapter 1**

AC15 lets a previewed user attach an upload to chapter 1, where it replaces an AI image (AC8); R45, which AC15 cites, says the paid book keeps chapter 1 as previewed. If the preview's chapter 1 has images (feature-02's scope), the two conflict.

- [ ] AC1 — AC15 says what happens to an upload attached to a previewed chapter 1, consistent with R45 and feature-02's preview; owner asked (or delegated recommended option) where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m9-cover-overflow
`p2-07-feature-06-images.m9-cover-overflow` · Medium · review of p2-07-feature-06-images round 2, 2026-12-23 (finding 3, Medium)
**Feature 06: more uploads attached to the cover than it has image places**

Uploads may be attached to "the cover" (AC15, AC16), but the overflow rule AC17 covers only "one chapter", and neither says which upload is the "extra" one.

- [ ] AC1 — The file says which upload takes the cover when several are attached to it, and where the others go; the same "which is extra" rule for a chapter; owner asked (or delegated) where it is a choice.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Low

### f1.m3-o21-in-traceability
`p2-07-feature-06-images.f1-model-across-versions.m3-o21-in-traceability` · Low · review of p2-07-feature-06-images.f1-model-across-versions round 1, 2026-12-23 (finding 4, Low)
**Feature 06: O21 in AC25's and AC31's Traceability rows**

AC25 and AC31 now cite AC36, but their Traceability rows do not list O21 (owner-delegated).

- [ ] AC1 — The Traceability rows of AC25 and AC31 list O21.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### f1.m5-assumption-unless-ac36
`p2-07-feature-06-images.f1-model-across-versions.m5-assumption-unless-ac36` · Low · review of p2-07-feature-06-images.f1-model-across-versions round 2, 2026-12-23 (finding 2, Low)
**Feature 06: the style-guide Assumption should name AC36's exception**

The Assumption says a book keeps its style guide, model included, "in every version" with no "unless AC36", while the Terms row and AC3 carve that exception out.

- [ ] AC1 — The Assumption names AC36's exception for a retired model.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m6-template-order
`p2-07-feature-06-images.m6-template-order` · Low · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 9, Low)
**Feature 06: section order and headers as in the feature template**

The INDEX puts Acceptance criteria before User story and adds Terms and Assumptions sections; card AC1 says the file follows `factory/templates/feature.md`.

- [ ] AC1 — The feature file's sections follow `factory/templates/feature.md`, or the departure is one the template allows and the file says so; terms and assumptions still have a place.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m7-small-attributions
`p2-07-feature-06-images.m7-small-attributions` · Low · review of p2-07-feature-06-images round 1, 2026-12-23 (finding 10, Low)
**Feature 06: small attribution and wording slips**

"The rest of the form is kept" (AC12, AC13) is cited to O12 and F6, and "the cover's included" for a swap (AC27) to O4, though they are the writer's; AC29 reads "when the user confirms, then they first see its price".

- [ ] AC1 — Each writer's choice is under Assumptions or traced to a source that says it; AC29 says the price is shown before the user confirms.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

### m10-ac16-notice-in-tables
`p2-07-feature-06-images.m10-ac16-notice-in-tables` · Low · review of p2-07-feature-06-images round 2, 2026-12-23 (finding 4, Low)
**Feature 06: AC16's notice in the States and Data tables**

AC16 tells the user where each no-preview upload went, but the States "degraded" row and Data out list only AC17's notice.

- [ ] AC1 — The States table and Data out list AC16's notice beside AC17's.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## p6-f05-07-lay-out-picture-book round 1, finding 9

Noted 2027-01-02 by `p6-f05-07-lay-out-picture-book` for feature 06 (pictures). The finding, verbatim:

> | 9 | Low | `book.typ` `picture-worksheet` | The sketch box is empty white, where the sample draws a dashed kite, while the item still says "Colour the kite". | Part of the same "no drawing is made" choice as deviation (2). Note it for feature 06. |

For feature 06: the picture book's worksheet box (`--wk-w` × `--wk-h`, 0.9 × 1.8 in) and the title page's vignette (`--vig-size`, 2.6
in) are places the approved sample fills with a drawing. Neither is a place `layout.imagePlaces('picture-book', 'screen')` lists, so no
picture is made for them and they are drawn empty (the box) or left out (the vignette). Making them pictures is a feature-06 decision:
a new place each, counted in R (plan §Type interface), or left as they are.
