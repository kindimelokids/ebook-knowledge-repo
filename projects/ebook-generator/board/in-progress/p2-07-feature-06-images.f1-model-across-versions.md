---
id: p2-07-feature-06-images.f1-model-across-versions
title: "Feature 06: one image model per book across its versions"
phase: 2
agent: spec-writer
status: in-progress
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

- [ ] AC1 — Given the reproduction, when AC2, AC3, AC25, AC31, the Terms and the Assumptions are read together,
      then they name one model for every image of a book in every version, and say what happens to a later
      version's images when the tier's model has changed or the book's model is no longer offered.
- [ ] AC2 — The **class** is addressed, not only this instance: every other part of a book's style guide that
      a later version reuses (style prompt, reference image, character references AC5) is checked for the same
      gap, and what was found is stated.
- [ ] AC3 — A regression check fails without the fix: a criterion whose test fails if an image of a later
      version (swap, fix) is made with a different model from the book's other images, contrary to C4.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-06-images.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` C4, §Left to Phase 4; `KICKOFF.md` §3 Images | one model per book; models per tier |
| `projects/ebook-generator/board/done/p2-07-feature-06-images.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-07-feature-06-images`
- Round 2: pending — fresh

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: created by split.sh from p2-07-feature-06-images round 2 (depth 1).
- 2026-12-23 s-Prashants-MacBook-Pro-41ad84a8: claimed.
