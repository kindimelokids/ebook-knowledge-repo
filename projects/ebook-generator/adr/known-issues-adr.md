# Known issues — ADRs

> Medium and Low review findings on ADRs, kept here instead of as cards
> (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when the code for
> the named module is planned (Phase 5) or built (Phase 6). Each entry keeps its source and is
> copied unchanged from the verdict; its line numbers are those of the ADR as reviewed.

## INDEX
1. [ADR 0005 round 1, findings 3-6](#adr-0005-round-1-findings-3-6) — `images`: frame size call path, placeholder timing, two decisions, the map's Ports pointer
2. [ADR 0005 round 2, findings 1-2](#adr-0005-round-2-findings-1-2) — `images`, `validator`: no judge backstop on a non-Vercel worker; no read of a stored stand-in mark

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

## ADR 0005 round 2, findings 1-2

Source: `board/done/p4-15-adr-image-ai.md` §Review, round 2 (2026-12-29, `reviewer-architecture`, high), on
`adr/0005-image-ai.md` at commit `2fc724f`. Modules: `images`, `validator`, `edits` (`module-map.md`); finding 1 also
for `p4-07` (the worker's host). The round passed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0005-image-ai.md:51-54` with :57-62, :166, :225-226; `adr/0002-hosting-and-jobs.md:37-39, :133-137` | Decision 7 takes away a backstop that 6c relied on, and the ADR does not record that. In ADR 0002, the worker is the process that runs `images` (0002:37-39). The recommended worker host is H2, a container host that is not Vercel (0002:133-137, owner-delegated). On H2, `VERCEL_ENV` is never set, so 6b never fires. That leaves 6a, which stops only an unset variable. The ADR's own follow-up puts `IMAGE_PROVIDER=placeholder` in `.env.example` (:166). In round 1, the judge's real vision model would have failed any placeholder that reached production, on AC6 and AC23. Now `validator` skips every image check on a marked picture, the R16 refused-content check included, and its rule has no production refusal of its own. So 6c's "seen on its first picture" (:53-54) now means seen by the paying user. The revisit trigger (:225-226) records the host gap. It does not record that the judge no longer catches a placeholder that gets through. | Production runs the worker on H2 with an env file copied from `.env.example`, and nobody changes `IMAGE_PROVIDER`. Every picture is a stamped placeholder with `standIn: true`. The judge skips all their image checks, the order passes, and the user receives a `PLACEHOLDER` book: the outcome Decision 6 exists to prevent. Medium rather than High: the revisit trigger at :225-226 makes `p4-07`, due before launch, add that host's production marker. That is cheap, and it closes the gap first. |
| 2 | Medium | `adr/0005-image-ai.md:58-59, :164-165`; `architecture/module-map.md:47` | The mark only comes back in the answer to `make` or `restyle`. The `images` interface (`styleGuide`, `make`, `checkUpload`, `restyle`, `presets`, `deleteForBook`, `eraseUser`) has no function that reads the stored mark of an existing asset. The map follow-up says `generation` and `edits` "pass the mark from `images`" but names no such function. | f06 AC26, the paid "check with AI", judges the pictures of a version saved earlier, long after `make` answered (feature-06-images.md:118-119). In the Phase 6 build of `edits.check`, the coder has no allowed way to get each picture's mark. Either `images` gains a function nobody planned, or every local paid check reports every placeholder as failing AC6 and AC23. `edits` is outside the core slice (module-map.md:142), so the next map revision catches this. |
