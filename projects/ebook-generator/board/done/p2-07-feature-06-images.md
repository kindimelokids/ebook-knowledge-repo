---
id: p2-07-feature-06-images
title: "Feature file 06: Make and place images in one style"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-41ad84a8
claimed_at: 2026-12-22T10:37:37+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-07-feature-06-images — Feature file 06: Make and place images in one style

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-06-images.md` holds the acceptance criteria for flow F6 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F6 in SPEC.md, and every requirement (R-id) and NFR that F6 names. → carried by
      `p2-07-feature-06-images.f1-model-across-versions` (C4's one model per book across versions; round 2 finding 1).
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-06-images.md` (269 lines after round-1 fixes, INDEX first) from `factory/templates/feature.md`: SPEC F6's trigger (generation, rewrite, upload, swap), steps (one style guide C4, restyle or "keep original" R19, tier count and quality R6), success (every image in its template place, in style or "keep original") and both failure modes (image cannot be made → R49 then F3/F10; unreadable or refused upload → refused before any charge, R16) are AC2–AC3, AC18–AC19, AC7–AC8, AC21–AC23, AC12–AC13 | Read SPEC F6 line by line against the AC list; R6, R16, R19, C4 each cited in Traceability |
| AC2 | 35 criteria, each Given / when / then; 7 marked error paths (AC9, AC12, AC13, AC21, AC22, AC33, AC34), plus the warning AC14 and the degraded AC17 | `grep -c "Given"`; error paths marked *Error path* |
| AC3 | Every AC has a row in Traceability: an R-id, SPEC C4/C5/F7, KICKOFF §3, `image-consistency` C7.1 (Calc, High) or C5.2 (PARTIAL, weakened form), or an owner answer O1–O18 with its date; points with one real answer are under Assumptions, not credited to the owner; no TBD | `grep -i tbd` empty; Traceability has AC1–AC35 |
| AC4 | No library, model, schema or API named; SPEC.md, TRACEABILITY.md, specs/INDEX.md, HANDOFF.md untouched; the gaps SPEC leaves are recorded below under "Owner answers for p2-15" | `git diff --stat` shows only the feature file and this card |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High — AC2 took the image model from the preset, credited to O1 | Yes: AC2 said "S's one model"; O1's text names no model; SPEC §Left to Phase 4 gives models per tier | AC2: one image model, the tier's (R6, Phase 4), with S's style prompt and reference image; Terms "Style guide" says the same; the point is stated under Assumptions (one real answer from R6 and SPEC), not credited to the owner | Read AC2, Terms, Assumptions; `grep "S's one model"` finds nothing |
| 2 High — AC14's printed size unknown at pay for AC16/AC17 uploads | Yes: with no preview the place is chosen during generation, after payment, and generation never waits (R24) | AC14: where the place is unknown before paying, measure against the largest image place of the book's template, cover included, and the notice says "if placed that large" (O19, owner-delegated 2026-12-22) | Read AC14 with AC16, AC17; O19 row in Open questions |
| 3 High — AC16 silent on words that fit several chapters or none | Yes: AC16 named only "the chapter those words describe" | AC16: several → the first in book order; none → the first chapter with a free image place; AC17 when that chapter is full; the upload is always in the book and the user is told where each went (O20, owner-delegated 2026-12-22) | Read AC16 with AC8, AC17; O20 row |

Findings 4–8 (Medium) and 9–10 (Low) are cards in `board/todo/`, `p2-07-feature-06-images.m1` to `.m7`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F6, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/image-consistency.md` C5.2 | the research rows F6 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 4 items fixed (AC23's Given was not a state; AC6 listed "numbers", which the owner did not; AC33 cited remakes R49 does not give a swap; AC35 invented what fills a moved upload's place, now asked as O18).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-06-images.md:38-39, :142 | AC2 and the "Style guide" term make the book's image **model** come from the preset style S ("S's one model"; "taken from the preset style chosen at order (O1)"). O1's recorded answer (line 188) speaks only of a preset with a sample and a default per type, not of models. Tying the model to the preset is the writer's decision credited to the owner, and it cuts across R6 (tiers differ by image quality) and SPEC §Left to Phase 4 ("AI models per tier") | Phase 4 picks a cheaper image model for Basic and a better one for Premium. A test written from AC2 then demands that a Basic and a Premium book with the same preset S use the same model, so the test fails or Phase 4 is bound by a choice nobody made |
| 2 | High | specs/features/feature-06-images.md:72-74 (with :76-81) | AC14 warns of an upload under 300 DPI "at the size the template prints it" when the user goes to pay. For uploads whose image place is decided only during generation, after payment (the no-preview "few words" path AC16, and extras moved by AC17), that size is not known at pay time, and generation never waits for the user (R24, N4), so no later warning is possible either | A user with no preview uploads a 900 px photo and writes "near the start". At pay time the app cannot tell whether it will land in a small inline place or a full-page or cover place; the AC14 test has no defined expected result; if it lands full page it prints blurred with no warning, breaking O7 ("warned before paying or saving") |
| 3 | High | specs/features/feature-06-images.md:76-78 | AC16 places a no-preview upload in "the chapter (or cover) those words describe", but says nothing of words that match no chapter or several. A realistic input on the default (no preview) path; generation cannot stop to ask; no state in the table covers it | The user writes "my dog, somewhere nice" for a book on tax law. One build drops the upload (the book holds U-1 uploads, against AC8), another puts it on the cover, and the user is never told where it went (unlike AC17). A test-writer cannot write the expected outcome without asking, which defeats the card's goal |
| 4 | Medium | specs/features/feature-06-images.md:86-97 | No criterion says a failing restyled upload is remade: AC21 covers only "AI image", and the Terms table (line 144) says an AI image is not made from an upload; AC22 assumes "its 2 remakes" exist. Unclear whether "cannot be made" (the restyle itself fails) counts as failing | A test-writer has no criterion asserting the 2 remakes, and must guess whether a restyle error takes the AC22 or the AC21 path |
| 5 | Medium | specs/features/feature-06-images.md:72-73, :129-131 | AC14 warns only on pay or on saving a swap; AC35's move-and-save is not a swap, but O7 says "before paying or saving" | The user moves an 800 px upload from a small place to a full-page place and saves: no warning, a blurred print |
| 6 | Medium | specs/features/feature-06-images.md:120-121, :124-126 | A swap's new AI image "from a description they write" has no R16 refusal before charge: refused content only fails at the judge (AC31), then AC33 gives up to 3 more attempts and returns the credits, with no reason given | A user asks for refused content: credits taken, 4 attempts run, credits back, and the user is never told why, unlike F2's and F6's "refused with the reason, before any charge" |
| 7 | Medium | specs/features/feature-06-images.md:103-104, :47-49 | AC24 keeps a rewritten chapter's images "the same", but not whether their captions stay too, though captions hold every word about an image (AC6) and are chapter text the rewrite may change. Separately, AC6 does not say where the words go when the template gives no caption (line 168 "where the template gives one") | A rewrite changes captions so unchanged images no longer match them; or a picture-book image has no caption place and AC6's "every word about an image is in its caption" cannot be met |
| 8 | Medium | specs/features/feature-06-images.md:120-122 (SPEC.md:120) | No criterion asserts SPEC F6's success "every image is in the place the template gives it"; it appears only in the States table and Data out | A build that drops an AI image into the wrong place passes every AC (only AC23's judge-fit check, for AI images, might catch it) |
| 9 | Low | specs/features/feature-06-images.md:17-26 | INDEX order and sections differ from `factory/templates/feature.md` (Acceptance criteria first; Terms and Assumptions added); card AC1 says "follows" the template | A reader expecting the template's order finds sections moved; harmless but non-conforming |
| 10 | Low | specs/features/feature-06-images.md:67-69, :112, :117 | Some small writer's choices carry owner/SPEC citations ("the rest of the form is kept" cited to O12, F6; "the cover's included" for a swap cited to O4); AC29 reads "when the user confirms, then they first see its price" | Minor attribution and wording slips; a tester may read AC29 as showing the price after confirming |

Notes: Reviewed the pinned copy only: feature file (255 lines, INDEX, no TBD), SPEC F2-F7, F10, NFRs, glossary, C4, TRACEABILITY R-ids, KICKOFF §3/§6, C7.1 (CONFIRMED) and C5.2 (PARTIAL, used in weakened form). F6's steps, both failure modes, R6, R16, R19 and C4 are each covered. Owner answers that differ from SPEC (trigger without rewrite; O15 exception) are recorded for p2-15 as the card allows. Could not see the interview; for O1 I judged only that its recorded text does not mention the model (finding 1). Whether every template image place prints at one size depends on feature-05, not yet written; finding 2 falls if they do not, and the cover alone already differs.
```
- Round 2:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-06-images.md:39-43, :127-128, :149, :225 | Round-1 fix 1 moved the image model out of preset S to "the one the tier uses" (AC2), but AC3 still says later versions are made only "from S", and the Terms define S as giving only the style prompt and reference image; AC31 (swap) and AC25 (fix) "follow AC2", which in the present tense means the tier's model at swap time. No criterion now keeps a book's model the same across its versions, though C4 / KICKOFF §3 Images ("same model ... for every image") require one model per book; the Terms ("a book's one image model") and the Assumption ("keeps its style guide in every version") imply it does, so the file contradicts itself whenever a tier's model changes. The gap was introduced by the fix (before it, "S's one model" carried the model through AC3) | A Standard book is generated in January with model M1; in June Phase 4 or a deploy moves Standard to M2. The user swaps an image (versions are kept, swaps allowed any time). An implementation following AC31 → AC2 literally makes the swap with M2 and passes every test written from AC2/AC3/AC31, while the book now mixes two models, breaking C4; one that keeps M1 contradicts AC2's text. A test-writer cannot write the expected result without asking |
| 2 | Medium | specs/features/feature-06-images.md:79-80, :248 | AC15 lets a previewed user attach an upload to chapter 1, where it "takes that chapter's next image place" and so replaces an AI image (AC8); R45, which AC15 cites, says the paid book keeps chapter 1 as previewed. If the preview's chapter 1 has images, the two conflict (whether it does is feature-02's scope, unsettled, so conditional) | The user previews, sees chapter 1 with its AI images, attaches a photo to chapter 1: a test from AC15 expects the photo in chapter 1, a test from R45 expects chapter 1 unchanged |
| 3 | Medium | specs/features/feature-06-images.md:79-88 | Uploads may be attached to "the cover" (AC15, AC16), but the overflow rule (AC17, which AC16 cites) covers only "one chapter"; neither says which upload is the "extra" one | Two uploads both attached to the cover (one image place): AC8 keeps both in the book, but which goes on the cover and where the other goes is undefined; the tester guesses |
| 4 | Low | specs/features/feature-06-images.md:166, :175-177 | AC16 now tells the user where each no-preview upload went, but the States "degraded" row and Data out list only AC17's notice | A reader planning notices from the States/Data tables omits the AC16 notice |

Notes: Graded the pinned copy only: card (AC1–AC4, round-1 findings, fix table), feature file (270 lines, INDEX first, no TBD), SPEC F2–F7, F10, glossary, C4, Left to Phase 4, TRACEABILITY R-ids, KICKOFF §3/§6, C5.2 (PARTIAL, safe form), C7.1 (CONFIRMED), template. Round-1 Highs 2 (AC14, O19) and 3 (AC16, O20) are fixed in the file; fix 1 removed the credit to O1 and is now an Assumption, but opened finding 1. O19/O20 are labelled owner-delegated, distinct from O1–O18, and used consistently with the card's record. F6's steps, both failure modes, R6, R16, R19, C4 are covered at generation time. Did not re-raise round-1 findings 4–10 (.m1–.m7). Could not see the interview. Finding 2 hinges on whether the free preview has images (feature-02).
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-41ad84a8: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: wrote `feature-06-images.md` after an interview of 18 questions in 7 `AskUserQuestion` calls.

  **Owner answers for p2-15** (O1–O13 owner 2026-12-22, O14–O18 owner 2026-12-23; each is in the feature file's
  Open questions table). What each changes outside this file:
  - O1, O13 — The order form offers 4 to 6 preset image styles (designed in Phase 3), each with a sample, with a default per book type; the admin may add or retire one, and a retired one stays on its books. → SPEC F2 step 1 (a style field), F11 steps, glossary ("Style guide", "Preset style"), a new R-id.
  - O2, O16, O17 — The user attaches each upload to a chapter or the cover: from the free preview's contents if taken, else in a few words; extra uploads for one chapter go to the nearest chapter with a free image place, and the user is told. → SPEC F2 step 2, a new R-id.
  - O3 — Uploads count within the tier's image count; each replaces one AI image; the tier's count is the most uploads allowed. → R6, F2 failure modes.
  - O4, O11 — An editor swap may use an upload (restyled) or a new AI image from the user's description, each for credits; a "keep original" upload is free. A paid swap follows the rewrite's rules: 5 minutes, "taking longer", up to 3 more attempts, credits back when used up or at 30 minutes, version unchanged. → SPEC F7 steps and failure modes, R38/R42 (extend to paid swaps), N2/N4, glossary ("Paid swap"), F11 (its price).
  - O5, O14 — The AI judge checks each AI image (refused content, fit to place and caption, stray text, broken figures) and each restyled upload (refused content, broken figures or faces; carried-over lettering allowed). → SPEC F4 steps, R10, glossary "AI judge".
  - O6 — In picture books each main character has one reference picture used in every image it appears in; the judge checks it. → SPEC F6 steps, new R-id.
  - O7 — An upload under 300 DPI at its printed size: warned, the user decides; nothing refused. → SPEC F6 / F2.
  - O8 — A rewrite with AI leaves the chapter's images as they were. → SPEC F6 trigger (drop "rewritten with AI"), R47.
  - O9 — AI images carry no lettering; words go in captions in the book's language. → SPEC F6, F12.
  - O10 — The user ticks that they own or may use each upload; recorded with the book. → SPEC F2, new R-id.
  - O12 — Uploads: JPEG, PNG, WebP or HEIC, up to 20 MB each. → SPEC F6 failure modes.
  - O15 — In an order or fix, a restyled upload still failing after its 2 remakes goes in unrestyled ("keep original" treatment) and the user is told; the attempt does not fail. → SPEC F6 failure modes (an exception to "an image that cannot be made → the failure path").
  - O18 — Moving an upload in the editor onto a place holding an AI image makes the two trade places, free. → SPEC F7 steps.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to review/ (round 1). AC1: F6 trigger/steps/success/failures and R6, R16, R19, C4 covered by AC1-AC35; AC2: all GWT, 7 error paths; AC3: Traceability row per AC, owner O1-O18 dated, assumptions separate, no TBD; AC4: no implementation, SPEC untouched, gaps recorded for p2-15
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to in-progress/. round 1 FAIL: fixing findings 1-3 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: round 1 FAIL (3 High); back to in-progress; findings 1–3 fixed; 4–10 filed as `.m1`–`.m7`.

  **Owner answers for p2-15, continued: delegated** (the owner told the coordinating session on 2026-12-22 to go ahead
  with the recommended approach; recorded as "owner-delegated 2026-12-22: recommended option"):
  - O19 (delegated) — Low-resolution warning for an upload whose place is unknown before paying (no preview, or moved by AC17). Weighed: (a, recommended) measure against the largest image place in the book's template, cover included, warn "may print blurred if placed that large"; (b) warn after delivery, in the book-ready notice, naming the upload and its place; (c) no warning for those uploads. Chose (a): it keeps O7's "warned before paying" for every upload, and an over-cautious warning costs the user nothing, as nothing is refused. → SPEC F2/F6 (with O7).
  - O20 (delegated) — A no-preview upload whose words fit several chapters or none. Weighed: (a, recommended) several → the first in book order, none → the first chapter with a free image place, the user told where each went; (b) none → the cover; (c) none → the upload is left out and the user told. Chose (a): every upload paid for appears in the book (AC8), the cover is too prominent to fill by guess, and telling the user lets them move it free (AC35). → SPEC F2 step 2 (with O16).
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to review/ (round 2). round-1 Highs fixed: AC2 model is the tier (assumption), AC14 unknown place (O19 delegated), AC16 several/none (O20 delegated)

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| model-across-versions | `p2-07-feature-06-images.f1-model-across-versions` |

See standards/review-loop.md#the-split.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: fix card `.f1-model-across-versions` filled in (finding verbatim, reproduction, ACs); round-2 Medium/Low filed as `.m8`–`.m10`; AC1 unticked, carried by `.f1`.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to done/. round 2 split into 1 fix card(s)
