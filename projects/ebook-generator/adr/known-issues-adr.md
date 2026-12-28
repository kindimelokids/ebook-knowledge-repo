# Known issues — ADRs

> Medium and Low review findings on ADRs, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when the code for
> the named module is planned (Phase 5) or built (Phase 6). Each entry keeps its source and is
> copied unchanged from the verdict; its line numbers are those of the ADR as reviewed.

## INDEX
1. [ADR 0005 round 1, findings 3-6](#adr-0005-round-1-findings-3-6) — `images`: frame size call path, placeholder timing, two decisions, the map's Ports pointer

## ADR 0005 round 1, findings 3-6

Source: `board/*/p4-15-adr-image-ai.md` §Review, round 1 (2026-12-29, `reviewer-architecture`, high), on
`adr/0005-image-ai.md` at commit `cda0d1f`. Modules: `images`, `generation`, `validator` (`module-map.md`). Its Highs 1
and 2 were fixed on the card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | `adr/0005-image-ai.md:57, :133, :138-140`; `architecture/module-map.md:85` | Callers must pass each place's pixel size "taken from `layout`'s theme". But `generation`, the main caller of `make`, may not import `layout` under the map's allowed calls, and neither may `images` (:81). The follow-up names only the change to `make`'s signature, not the missing call path. | In the Phase 6 build of order images, `generation` has no allowed way to get the frame size. The coder has to break the import rule, or stop for a map change that no card exists for yet. |
| 4 | Medium | `adr/0005-image-ai.md:69` (also :118, :191) | "About a second" per picture is `p4-04`'s 1.03 s, which is spread over batches of 12 pictures per Chrome launch. The port's `make` makes one picture per call. One picture with one launch, re-run today on this Mac: 3.81, 3.73 and 3.70 s. | Following the ADR's own example of a 30-picture local book, the pictures take about 110 s, not about 30 s. The "change our mind" trigger in the alternatives table (:118) is measured against the batched number, so it would not fire when it should. No NFR is affected, because the slowdown is local only. |
| 5 | Medium | `adr/0005-image-ai.md:43-48, :134` | Two decisions in one ADR. "The port carries reference pictures, callers may not skip them" is a decision about the port's interface, separate from the placeholder. Decision 5 also says the later provider ADR "does not supersede this one". | Revisit trigger :198 / risk G1 is the case where `p4-09` finds no affordable model that takes references. The provider ADR then has to overturn Decision 4 and the constraint at :134. Accepted ADRs cannot be edited, so it must supersede 0005 as a whole, including the placeholder. That contradicts Decision 5. |
| 6 | Low | `architecture/module-map.md:158` | The map's Ports row still says the image AI provider is "Decided by `p4-15` (ADR 0005)". ADR 0005 does not decide the provider, and its follow-ups (:137-143) do not list fixing this pointer. | A reader looking for the provider decision lands on 0005 and has to follow it on to an ADR that has not been carded yet. |
