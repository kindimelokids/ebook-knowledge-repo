---
id: p2-07-feature-06-images.f1-model-across-versions
title: "Feature 06: one image model per book across its versions"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-07-feature-06-images]
repo: knowledge-repo
severity: High
parent: p2-07-feature-06-images
depth: 1
source: review of p2-07-feature-06-images round 2, 2026-12-23
created: 2026-12-23
claimed_by: s-Prashants-MacBook-Pro-41ad84a8
claimed_at: 2026-12-23T00:53:27+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-07-feature-06-images.f1-model-across-versions — fix surviving finding: model-across-versions

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-07-feature-06-images`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/features/feature-06-images.md:39-43, :127-128, :149, :225 | Round-1 fix 1 moved the image model out of preset S to "the one the tier uses" (AC2), but AC3 still says later versions are made only "from S", and the Terms define S as giving only the style prompt and reference image; AC31 (swap) and AC25 (fix) "follow AC2", which in the present tense means the tier's model at swap time. No criterion now keeps a book's model the same across its versions, though C4 / KICKOFF §3 Images ("same model ... for every image") require one model per book; the Terms ("a book's one image model") and the Assumption ("keeps its style guide in every version") imply it does, so the file contradicts itself whenever a tier's model changes. The gap was introduced by the fix (before it, "S's one model" carried the model through AC3) | A Standard book is generated in January with model M1; in June Phase 4 or a deploy moves Standard to M2. The user swaps an image (versions are kept, swaps allowed any time). An implementation following AC31 → AC2 literally makes the swap with M2 and passes every test written from AC2/AC3/AC31, while the book now mixes two models, breaking C4; one that keeps M1 contradicts AC2's text. A test-writer cannot write the expected result without asking |

## Reproduction

```sh
cd projects/ebook-generator/specs/features
grep -n "AC2 —\|AC3 —\|AC25 —\|AC31 —\|Style guide" feature-06-images.md
```

Observed 2026-12-23: AC2 makes the model "the one the tier uses"; AC3 carries only "S" (style prompt and reference
image) into later versions; AC25 and AC31 "follow AC2". Nothing says which model a later version's image uses when
the tier's model has changed since the book was made, and the Terms and Assumptions imply the book's first model.
Note for whoever takes this: what happens when the book's model is no longer offered at all (retired by its
provider) may be a choice for the owner; ask it (or take the recommended option where the owner has delegated).

## Acceptance criteria

- [x] AC1 — Given the reproduction, when AC2, AC3, AC25, AC31, the Terms and the Assumptions are read together,
      then they name one model for every image of a book in every version, and say what happens to a later
      version's images when the tier's model has changed or the book's model is no longer offered.
- [x] AC2 — The **class** is addressed, not only this instance: every other part of a book's style guide that
      a later version reuses (style prompt, reference image, character references AC5) is checked for the same
      gap, and what was found is stated.
- [x] AC3 — A regression check fails without the fix: a criterion whose test fails if an image of a later
      version (swap, fix) is made with a different model from the book's other images, contrary to C4.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `feature-06-images.md`: AC2 fixes the model as the tier's when the order is accepted, and makes it the book's image model; AC3 makes every later version's AI images and restyled uploads use that model M (with S and the character references) even if the tier has moved on; new AC36 says what happens when M is no longer offered (O21, delegated); AC25 and AC31 cite AC36; Terms "Style guide", Persisted and Assumptions say the same | Reproduction re-run: AC2, AC3, AC25, AC31, Terms and Assumptions now name one model per book in every version; AC36 covers a retired model |
| AC2 | Class checked: every part of the style guide a later version reuses. Style prompt and reference image: AC3 already kept S, and AC4 lets the admin only add or retire a preset, never edit one, so S cannot drift. Character references (AC5): were kept only at generation; AC3 now carries them, and AC36 reuses them. Restyled uploads made in later versions: AC3 now names them, as they use the image model too. Nothing else found | Read AC2–AC5, AC18, AC25, AC31, AC36, Terms, Persisted |
| AC3 | AC3's "made with M ... even if the tier now uses another model": a test of a swap after the tier's model changes fails if the swap's image uses the new model, and AC36 is the only way M changes, so the test has one expected result | Read AC3 with AC36 and the round-2 failure scenario |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High — "no longer offered" undefined, so the AC3/AC36 boundary is open when the app moves every tier off M | Yes: AC36 said "no longer offered" with no owner of the offer; AC4 uses the same words for the app's own retiring | New Terms row "Retired model": a model its provider no longer serves; the app moving a tier, or no tier using it, does not retire it. AC36 now applies only to a retired model; AC3 adds "no tier uses M any more" to the cases that keep M; O21's question says "retired by its provider", the case it was decided on (the card's reproduction) | Re-ran the finding's scenario: Standard moves to M2, no tier uses M1, the provider still serves M1 → AC3 applies, the swap uses M1; one expected result. Only when the provider stops serving M1 does AC36 apply |

Findings 2 and 3 (Medium) and 4 (Low) are cards `p2-07-feature-06-images.f1-model-across-versions.m1` to `.m3` in `board/todo/`.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-06-images.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` C4, §Left to Phase 4; `KICKOFF.md` §3 Images | one model per book; models per tier |
| `projects/ebook-generator/board/done/p2-07-feature-06-images.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 2 items fixed (AC36 first placed before AC35, moved after it; AC25 and AC31 did not cite AC36).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-06-images.md:142-147, :43-46, :47-48, :158, :228 | The fix sorts later versions into two cases: AC3 (the "tier now uses another model" → keep M) and AC36 ("M is no longer offered" → remake every image with the tier's current model), but never says what "no longer offered" means: offered by whom, observed how. The card's reproduction says "retired by its provider"; the file never does, and elsewhere in the file "no longer offered" means the app stopped offering something (AC4: an admin-retired preset "is no longer offered"). Read that way, a deploy that moves every tier off M also makes M "no longer offered", so the AC3/AC36 boundary is undefined in exactly the finding's scenario, and AC3's "Only AC36 changes M" makes AC36 win whenever it applies, so the ambiguity decides the result. Fix-card AC1 (say what happens when the tier's model has changed or the model is no longer offered) and AC3 (a test with one expected result) are not met | The finding's own scenario, with three tiers on distinct image models (R6): a Standard book made in January with M1; in June a deploy moves Standard to M2 and no tier uses M1 any more, though the provider still serves it. The user swaps an image. Implementation A reads "offered" as offered by the app: AC36 applies, and it remakes every AI image and restyled upload with M2 for the swap's price alone. Implementation B reads it as offered by the provider: AC3 applies, and the swap uses M1. Both match the text; a test-writer cannot pick the expected result (M1, or a full remake with M2) without asking, and every Standard book with a later swap or fix lands on A's or B's very different cost (N1) |
| 2 | Medium | specs/features/feature-06-images.md:142-147; card Handoff log (p2-15 note) | A fix that triggers AC36 remakes images in every chapter, while feature-10 limits a fix to "the parts the fix may change" (AC11, and AC13, which runs the AI judge only on those parts); the p2-15 note records only that feature-10's notice must mention the remake, not this conflict over a fix's scope | A book-window fix names chapter 5 only and M is retired: under feature-06 AC36/AC23 chapter 3's images are remade and judged; under feature-10 AC13 chapter 3 is a part the fix may not change and is not AI-judged |
| 3 | Medium | specs/features/feature-06-images.md:105-107, :142-147 | AC36 does not say whether an upload placed unrestyled because its restyle failed (AC22, "as if marked keep original") is remade or left like a true "keep original" upload, and it cites AC22, which covers only "an order or a fix", for a paid swap's remakes | During a paid swap under AC36 one restyled upload keeps failing: one reading places it unrestyled (AC22), another fails the whole swap (AC33), so the swap can never succeed |
| 4 | Low | specs/features/feature-06-images.md:271, :276 | AC25 and AC31 now cite AC36 but their Traceability rows do not list O21 (owner-delegated) | A reader tracing AC31 to its sources misses the delegated decision it now depends on |

Notes: Graded the pinned copy only: fix card (finding verbatim vs the parent's round-2 block, AC1–AC3), parent round-2 verdict, feature-06 (285 lines, INDEX first, AC1–AC36 numbered in order, AC36 traced, no TBD, no implementation choice), SPEC F6/C4/§Left to Phase 4/glossary, KICKOFF §3 Images, feature-07 AC23–AC25, feature-10 AC1–AC15; TRACEABILITY.md has no feature-06/C4 rows. The original gap is closed when M stays offered and only the tier moves: AC2 fixes M at acceptance, AC3 + "Only AC36 changes M" carry it into every version. O21 is labelled owner-delegated, kept apart from O1–O18, with options weighed on the card. The fix-card AC2 class check (style prompt, reference image, character references, restyled uploads) is stated and holds. Did not re-raise .m1–.m10. Could not see the owner's delegation itself, only its record.
```
- Round 2:

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-06-images.md:164, :143-148 | The "Retired model" row says a model its provider "no longer serves, so no image can be made with it" but does not say whether a temporary outage counts; AC36 starts on exactly that condition | The provider fails every call to M1 for two hours and a user confirms a paid swap: reader A takes "no image can be made with it" literally, applies AC36, remakes every AI image and restyled upload with M2 and changes the book's model for good; reader B takes "no longer" as permanent: AC33 retries, then returns the credits |
| 2 | Low | specs/features/feature-06-images.md:239-241 | The Assumption says a book keeps its style guide, model included, "in every version", with no "unless AC36", while the Terms row (:159) and AC3 (:46-47) carve the exception out | Someone reading only the Assumptions concludes a book's model never changes, contradicting AC36 for a retired model; AC36 is binding, so it misleads a reader without changing behaviour |

Notes: Graded the pinned copy only: fix card (finding vs the parent's round-2 block, AC1–AC3, round-1 verdict and fix table), parent round-2 verdict, feature-06 (287 lines, INDEX first, AC1–AC36 in order, no TBD, no implementation choice), SPEC F6/C4, KICKOFF §3 Images, feature-07 and feature-10 model references, TRACEABILITY (no feature-06/C4 rows). The finding is gone: AC2 fixes M at acceptance, AC3 keeps M when the tier changes or no tier uses M, AC36 applies only when the provider has retired M; the scenario (Standard → M2, provider still serves M1, swap) gives one expected result, M1. Round-1 High 1 fixed at :164, :46-47, :143. Fix-card AC2 (class) and AC3 (one-result regression) hold; O21 labelled owner-delegated, apart from O1–O18, options on the card; feature-07 AC25 ("its one model") agrees with AC3; the retired-model change is recorded for p2-15. Did not re-raise .m1–.m10 or f1.m1–.m3; none worse. Could not see the owner's delegation itself, only its record.
```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: created by split.sh from p2-07-feature-06-images round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: claimed at the coordinating session's request; fixed in `feature-06-images.md` (284 lines).

  **Owner answers for p2-15** (from this card):
  - O21 (delegated, "owner-delegated 2026-12-22: recommended option"; the owner said "go ahead with recommended" again on 2026-12-23) — A book's image model is no longer offered and a paid swap or a fix needs a new image. Weighed: (a, recommended) that version remakes every AI image and restyled upload of the book with the tier's current model and the same style prompt, reference image and character references, so the book keeps one model; the user is told before a paid swap (price is the swap's alone; may cancel free), and a fix says so in its notice; (b) only the new image uses the new model, with the same reference image; (c) no new AI images or restyles for that book. Chose (a): (b) breaks KICKOFF §3 Images and C4 ("same model for every image"), which may not be re-decided; (c) strands paid swaps and could stop a fix the user is owed (R12). → SPEC C4 (a book's model is fixed at order and replaced only this way), F6, F7.
  - Also recorded, not a choice: a book's image model is the tier's when the order is accepted and stays for every version (AC2, AC3; C4, KICKOFF §3 Images).

  **Another feature file must change (for p2-15, not edited here):** `feature-07-editor.md` AC24/AC25 (restyled-upload and new-AI-image swaps) should say that when the book's image model is no longer offered, the swap remakes all the book's AI images and restyled uploads as feature-06 AC36 says, with the notice and free cancel before confirming. `feature-10-fixes-refunds.md`: a fix that makes images under a retired model does the same and says so in its notice.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to review/ (round 1). AC1: AC2/AC3/AC25/AC31/Terms/Assumptions name one model per book; AC36 retired model (O21 delegated). AC2: style prompt, reference, character refs, restyles checked. AC3: AC3 test has one expected result
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to in-progress/. round 1 FAIL: fixing finding 1 (High)
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: round 1 FAIL (1 High); back to in-progress; finding 1 fixed ("Retired model" defined; no new choice: O21 was decided on the provider-retired case); findings 2–4 filed as `.m1`–`.m3`.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to review/ (round 2). round-1 High fixed: Retired model defined (provider no longer serves it); AC3 keeps M when no tier uses it
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: round 2 PASS; its Medium and Low filed as `.m4` and `.m5`.
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: released to done/. round 2 PASS
