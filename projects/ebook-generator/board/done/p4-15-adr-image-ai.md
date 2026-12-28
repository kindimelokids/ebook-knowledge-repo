---
id: p4-15-adr-image-ai
title: "ADR: the image AI provider"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0005-image-ai.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T00:03:16+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-15-adr-image-ai — ADR: the image AI provider

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `images` port has no deciding card. `p4-09` measures consistency and cost; this decides.

## Acceptance criteria

- [x] AC1 — `adr/0005-image-ai.md` follows `factory/templates/adr.md` and decides the image ai provider, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact. (ticked 2026-12-29 by p0f-60; evidence: pre-flight table)
- [ ] AC2 — It names the provider and model with `p4-09`'s measured consistency result and cost per image. (stays unticked: deferred by the owner on 2026-12-28 to the provider ADR that follows `p4-09`; noted 2026-12-29 by p0f-60)
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it. (ticked 2026-12-29 by p0f-60; evidence: pre-flight table)
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count. (ticked 2026-12-29 by p0f-60; evidence: pre-flight table)

**Reading of AC1 and AC2 under the owner's 2026-12-28 decisions** (HANDOFF §Decisions; handoff log below): the image AI
provider cannot be measured or chosen before `p4-09`, which the owner deferred until before launch. So AC1's "decides"
is met by deciding placeholder pictures behind the `images` port, with the provider recorded as deferred; AC2 is
**deferred to the provider ADR that follows `p4-09`**, and ADR 0005 lists the questions `p4-09` must settle. Not a
change to the criteria: a record of how the owner's decisions apply to them, for the reviewer and the `p4-12` gate.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; the module-map items n/a: no map change) on 2026-12-29, 5 items fixed; walked again after the round-1 fix on 2026-12-29, 1 item fixed (a stale pointer to `p4-09`'s emptied card, restored by `1ee502c`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0005-image-ai.md` follows `factory/templates/adr.md` (Decision :30, Consequences :140, Alternatives rejected :125, Context :174, Evidence :185, Revisit when :218); decides placeholder pictures behind `images` (:32–:63, spec :64–:88, settings :90–:105); every fact E1–E23 has a URL or committed path and date (:185–:216) | yes, as read above |
| AC2 | Provider and model deferred to `p4-09` by the owner (E2, :190); questions it must settle Q1–Q10 (:107–:123); provider ADR as a follow-up (:162–:163) | deferred (owner 2026-12-28) |
| AC3 | Module `images` named (:32–:35, :93); vendor types inside its adapter only (:151–:152, :155–:156); ten rejected alternatives, each with a trigger (:127–:138); Revisit when (:218–:228) | yes |
| AC4 | `adr/INDEX.md` line 11, 228 lines; `wc -l projects/ebook-generator/adr/0005-image-ai.md` → 228 | yes |

Numbers re-run on 2026-12-29: frame pixels and ppi (`python3`, the ADR's §Arithmetic: 2067, 2130, 2001 × 600, 297.3,
288.5 ppi, aspects 1.667, 2.107, 1.543, 3.335); `p4-04`'s `images.py` re-run (E22: 126 files, 45,556,536 bytes,
265,626–735,380, 129.44 s); `summary.json` 45,556,553 ÷ 126 = 361,560; DeepSeek price page read (E19). Round-1 fix
added no number; Vercel's system variables page read (E23).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (fresh `reviewer-architecture`, high, 2026-12-29), 2 High, 3 Medium, 1 Low:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `adr/0005-image-ai.md:73-74` (also :135, :143, :184) | The ADR says the AI judge "never" looks at a placeholder, because "a placeholder exists only where no image AI is set". That reasoning is wrong. The judge's image checks (f06 AC6, AC23) run on `validator` → `ai-text` and use a vision-capable text model. They do not use the image AI. Locally that model is DeepSeek by owner decision, and the ADR's own E19 shows Vision ✓ for `deepseek-flash`. Today's read of the price page shows the same tick. Sonnet 5.5 is "one setting away", and it can see images too. The constraint at :135 then forbids `validator` from branching on `placeholder`. | A local end-to-end order on DeepSeek or Sonnet goes like this. Every picture carries the `PLACEHOLDER` band and the place labels, so the judge fails each one for lettering (AC6) and for not fitting its place (AC23). AC21's remakes fail the same way, and the order ends unfulfilled under F3. That breaks the owner's 2026-12-28 aim of the product "running end to end in local". The ADR claims this cannot happen, so the Phase 6 build will find it late. |
| 2 | High | `adr/0005-image-ai.md:49-50` with :83 | Decision 6's production guard fails open. An unset `IMAGE_PROVIDER` defaults to `placeholder`, and start-up is refused only when `APP_ENV` is set to `production`. `APP_ENV` appears nowhere else in either repo. Nothing in the ADR says who sets it or what happens when it is missing. Vercel sets its own variables (`VERCEL_ENV`, `NODE_ENV`), not this one. | At launch (`p4-07` is deferred, so hosting is set up later), the production deploy leaves out both `APP_ENV` and `IMAGE_PROVIDER`. The app starts on the placeholder, and paying users receive books stamped `PLACEHOLDER`. That is exactly what Decision 6 says it prevents ("no paying user gets a placeholder book"), and it costs refunds. The guard only works if someone remembers a variable, which gives no more protection than remembering `IMAGE_PROVIDER`. |
| 3 | Medium | `adr/0005-image-ai.md:57, :133, :138-140`; `architecture/module-map.md:85` | Callers must pass each place's pixel size "taken from `layout`'s theme". But `generation`, the main caller of `make`, may not import `layout` under the map's allowed calls, and neither may `images` (:81). The follow-up names only the change to `make`'s signature, not the missing call path. | In the Phase 6 build of order images, `generation` has no allowed way to get the frame size. The coder has to break the import rule, or stop for a map change that no card exists for yet. |
| 4 | Medium | `adr/0005-image-ai.md:69` (also :118, :191) | "About a second" per picture is `p4-04`'s 1.03 s, which is spread over batches of 12 pictures per Chrome launch. The port's `make` makes one picture per call. One picture with one launch, re-run today on this Mac: 3.81, 3.73 and 3.70 s. | Following the ADR's own example of a 30-picture local book, the pictures take about 110 s, not about 30 s. The "change our mind" trigger in the alternatives table (:118) is measured against the batched number, so it would not fire when it should. No NFR is affected, because the slowdown is local only. |
| 5 | Medium | `adr/0005-image-ai.md:43-48, :134` | Two decisions in one ADR. "The port carries reference pictures, callers may not skip them" is a decision about the port's interface, separate from the placeholder. Decision 5 also says the later provider ADR "does not supersede this one". | Revisit trigger :198 / risk G1 is the case where `p4-09` finds no affordable model that takes references. The provider ADR then has to overturn Decision 4 and the constraint at :134. Accepted ADRs cannot be edited, so it must supersede 0005 as a whole, including the placeholder. That contradicts Decision 5. |
| 6 | Low | `architecture/module-map.md:158` | The map's Ports row still says the image AI provider is "Decided by `p4-15` (ADR 0005)". ADR 0005 does not decide the provider, and its follow-ups (:137-143) do not list fixing this pointer. | A reader looking for the provider decision lands on 0005 and has to follow it on to an ADR that has not been carded yet. |

Notes: All four ACs checked; deferring AC2 and the provider choice is the owner's 2026-12-28 decision, not a finding. Template followed; six rejected alternatives, each with a trigger; vendor types stay in the `images` adapter. Arithmetic checks out (2067×1240, 1394×661, 2130×1380, 2001×600, 297.3 and 288.5 ppi); `adr/INDEX.md` count 202 correct. Re-ran `p4-04`'s `images.py` in a scratch copy: 126 files, 45,556,478 bytes, 265,623 to 735,380 bytes each, 134.96 s, confirming E5 and E22 within noise. Frames in `tokens.md` match E4; verification verdicts for C1.x, C4.7, C5.4, C7.1, C7.2 match; DeepSeek page matches E19; no accepted ADR contradicted. Not verified: DeepSeek vision input over the API (page only); Chrome JPEG output across versions for the "Repeatable" row.
````

**Round 1 fix (2026-12-29, s-Prashants-MacBook-Pro-fe54cef2): Highs 1 and 2 only.** Findings 3-6 copied verbatim
to `adr/known-issues-adr.md` (listed in `adr/INDEX.md`), not fixed.

| # | Before | Change | After |
|---|---|---|---|
| High 1 | :73-74 said the judge "never" sees a placeholder because no image AI is set; :135 forbade any branch on `placeholder` outside `images` and `app`, so `validator` had no way to tell a stand-in, and a local order on DeepSeek or Sonnet would fail every picture (AC6, AC23) and end unfulfilled | New Decision 7: the port's answer carries a vendor-neutral `standIn` mark (true from the placeholder, false from every real adapter), stored with the asset and passed by callers to `validator`; the rule for `validator`: a marked picture is not sent to the model, each image check (f06 AC5, AC6, AC20, AC23) is recorded `skipped: stand-in`, neither pass nor fail, starting no remake. Spec row "Stand-in mark"; the paragraph under the spec rewritten; constraint, accepted cost and module-map follow-up added; three rejected alternatives (placeholders drawn to pass, one off switch, `validator` asking `images`) | `adr/0005-image-ai.md` :55–:63, :83, :86–:88, :146–:147, :155–:156, :164–:165, :135–:137 |
| High 2 | :49-50 with :83: unset `IMAGE_PROVIDER` meant `placeholder`; refused only if `APP_ENV=production`, which no one sets, so a deploy missing both ran on placeholders | Decision 6 fails closed: (a) `IMAGE_PROVIDER` has no default, unset or empty stops start-up, placeholder only where written explicitly (local `.env.local`); (b) still refused when the host reports `VERCEL_ENV=production` (E23, Vercel's own variable); (c) the mark and band show any that got through. Settings row, Decision 3, a revisit trigger for another host, a follow-up for `.env.example`, and a rejected alternative (`APP_ENV` / `NODE_ENV`) | `adr/0005-image-ai.md` :40, :49–:54, :97, :138, :166, :211, :225–:226 |

Also changed, not a finding: `p4-09`'s card was restored by `1ee502c` after round 1, so the three pointers to its
emptied text now point to the card (:109–:110, :163, E12).

- Round 2: PASS (fresh `reviewer-architecture`, high, 2026-12-29), 0 Critical, 0 High, 2 Medium:

````
VERDICT: PASS

Round 2 found both round-1 Highs fixed, and the fix adds no new Critical or High. It does add two new Mediums. They belong in `adr/known-issues-adr.md`, not in this loop.

- High 1: fixed. Decision 7 (:55-62) says the image checks run through `validator` → `ai-text`, not the image AI. The port's answer now carries a vendor-neutral `standIn` mark (:57-58, :83, :152). `validator` skips a marked picture's checks for f06 AC5, AC6, AC20 and AC23, records them as skipped, and starts no AC21 remake (:59-62). The module map allows every call the fix relies on (module-map.md:82, :85, :87). Rejected alternatives at :135-137 correct. Skip recorded as an accepted cost (:146-147); map change a follow-up (:164-165).
- High 2: fixed. An unset or empty `IMAGE_PROVIDER` now stops start-up (:49-51, :97). 6b relies on `VERCEL_ENV=production`; the cited Vercel page (E23, :211) matches word for word, including "Both build and runtime" and the "Enable access to System Environment Variables" checkbox. Non-Vercel hosts and the checkbox off are a revisit trigger (:225-226). `APP_ENV`/`NODE_ENV` rejected with reason and trigger (:138).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `adr/0005-image-ai.md:51-54` with :57-62, :166, :225-226; `adr/0002-hosting-and-jobs.md:37-39, :133-137` | Decision 7 takes away a backstop that 6c relied on, and the ADR does not record that. In ADR 0002, the worker is the process that runs `images` (0002:37-39). The recommended worker host is H2, a container host that is not Vercel (0002:133-137, owner-delegated). On H2, `VERCEL_ENV` is never set, so 6b never fires. That leaves 6a, which stops only an unset variable. The ADR's own follow-up puts `IMAGE_PROVIDER=placeholder` in `.env.example` (:166). In round 1, the judge's real vision model would have failed any placeholder that reached production, on AC6 and AC23. Now `validator` skips every image check on a marked picture, the R16 refused-content check included, and its rule has no production refusal of its own. So 6c's "seen on its first picture" (:53-54) now means seen by the paying user. The revisit trigger (:225-226) records the host gap. It does not record that the judge no longer catches a placeholder that gets through. | Production runs the worker on H2 with an env file copied from `.env.example`, and nobody changes `IMAGE_PROVIDER`. Every picture is a stamped placeholder with `standIn: true`. The judge skips all their image checks, the order passes, and the user receives a `PLACEHOLDER` book: the outcome Decision 6 exists to prevent. Medium rather than High: the revisit trigger at :225-226 makes `p4-07`, due before launch, add that host's production marker. That is cheap, and it closes the gap first. |
| 2 | Medium | `adr/0005-image-ai.md:58-59, :164-165`; `architecture/module-map.md:47` | The mark only comes back in the answer to `make` or `restyle`. The `images` interface (`styleGuide`, `make`, `checkUpload`, `restyle`, `presets`, `deleteForBook`, `eraseUser`) has no function that reads the stored mark of an existing asset. The map follow-up says `generation` and `edits` "pass the mark from `images`" but names no such function. | f06 AC26, the paid "check with AI", judges the pictures of a version saved earlier, long after `make` answered (feature-06-images.md:118-119). In the Phase 6 build of `edits.check`, the coder has no allowed way to get each picture's mark. Either `images` gains a function nobody planned, or every local paid check reports every placeholder as failing AC6 and AC23. `edits` is outside the core slice (module-map.md:142), so the next map revision catches this. |

Notes: Scope: the card, fix commits 240a1e3, e99e281, 2fc724f, Decisions 6 and 7 and their rejected alternatives, known-issues-adr.md, adr/INDEX.md, checked against f06 AC5, AC6, AC20, AC21, AC23, AC26, the module map's images and validator rows and allowed calls, ADR 0002 Decision 1 and §Hosting, and the Vercel page read today. Counts correct (228 and 22). Round-1 findings 3-6 copied word for word and not made worse. Prototype not re-run (no new number). Not verified: `next start` sets `NODE_ENV=production` (tagged UNVERIFIED, supports a rejected alternative only).
````

Closure: Passed. Findings 1-2 (Medium) to `adr/known-issues-adr.md`

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide placeholder pictures for local use behind the `images` port; the provider choice waits for `p4-09`.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: wrote `adr/0005-image-ai.md` (202 lines, proposed): placeholder pictures behind the `images` port, chosen by `IMAGE_PROVIDER`, refused in production; provider deferred to `p4-09` with Q1–Q10; author's choices owner-delegated 2026-12-28: recommended option. Found `p4-09`'s card text emptied by `ba64af6` (only its last log line left): to restore before it runs. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). ADR 0005 (202 lines, proposed): placeholder pictures behind the images port, chosen by IMAGE_PROVIDER, refused in production; provider deferred to p4-09 with Q1-Q10; AC2 deferred by the owner 2026-12-28
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 1 FAIL recorded; fixed High 1 (stand-in mark, Decision 7, the rule `validator` follows) and High 2 (guard fails closed, Decision 6); findings 3-6 to `adr/known-issues-adr.md`. ADR now 228 lines. Ready for round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). round 1 Highs 1-2 fixed: standIn mark for the judge (Decision 7), production guard fails closed (Decision 6); findings 3-6 in adr/known-issues-adr.md; ADR 228 lines
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: after the rebase onto ADR 0002 (worker runs `images`), Decision 6b and its revisit trigger name every process that wires the adapter, the worker included; no line numbers moved (228 lines).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 PASS recorded; findings 1-2 (Medium) copied verbatim to `adr/known-issues-adr.md`. Released to done.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Passed: round 2 VERDICT: PASS
- 2026-12-29 p0f-60: ticked AC1, AC3, AC4 (pre-flight table says met) and marked AC2 as deferred to the provider ADR after `p4-09` (owner 2026-12-28), so the criteria match the table. Review section untouched.
