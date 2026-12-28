---
id: p4-13-adr-render-engine
title: "ADR: the render engine for PDF (EPUB later)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0003-render-engine.md]
depends_on: [p4-03-page-fit, p4-04-renderer-bench, p4-10-print-files]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T03:19:01+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-13-adr-render-engine — ADR: the render engine for PDF (EPUB later)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `render` port has no deciding card. The benchmark, page-fit, Vercel and print-file cards measure; this card decides from their numbers.

## Acceptance criteria

- [x] AC1 — `adr/0003-render-engine.md` follows `factory/templates/adr.md` and decides the render engine for pdf (epub later), citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It shows the chosen engine meets the page-fit, script (Hindi, Urdu RTL), print-file and time-per-book numbers those cards measured, or names which it misses and what the team accepts.
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-29, 3 items fixed (a citation of the `UNSOURCED` research claim C5.5 replaced by C1.3 and C1.6; E23 cited where it applies; two README figures corrected after re-running: 4-12%, the Kohinoor font name). ADR checklist only: the card produces an ADR and its prototype, and updates no module map. Every number in the ADR and the prototype README re-run on 2026-12-29 (Q1-Q3 three times, the `p4-04` bench once, 301 pages three times; `p4-03` maxima recomputed from its CSVs; the rate and Prince's price re-fetched).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0003-render-engine.md` follows `factory/templates/adr.md` (frontmatter :1-9, INDEX :13, Decision :28, Consequences :95, Alternatives :84, Evidence :131, Revisit :161); every fact cites E1-E25 (:135-159), each with a prototype path or URL and a date; prototype `prototypes/render-engine/README.md`, app `card/p4-13-adr-render-engine` (`1b981bf` question, `ead176a` code, `23e6413`/`3542516` D2 before it ran) | yes |
| AC2 | `adr/0003-render-engine.md:69-82` (Urdu row :76 on Q5's measurement, E25): page fit, overflow, Hindi, Urdu RTL, print rules (met; rows 5 and 12 advice, accepted), time (301 pages 1.35 s; 6 renders 8.1 s), memory, cost; what is `UNVERIFIED` named per row | yes |
| AC3 | Module `render` and its adapter path, vendor types kept inside: `adr/0003-render-engine.md:30-41` (Decision 1-2); six rejected alternatives with triggers :84-93; Revisit when :161-169 | yes |
| AC4 | `adr/INDEX.md` row 0003, 169 lines (`wc -l adr/0003-render-engine.md`) | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

**Round 1 fix record (High 1 only; findings 2-7 to `adr/known-issues-adr.md` §ADR 0003 round 1, unfixed):**
- *Before:* Decision 6 had an all-Urdu PDF get `/Direction /R2L` from an unchosen post-render tool, because "Typst writes `/L2R`" (E6), inferred from `p4-04`'s mixed book with per-chapter language; the Urdu row was "Met with Decision 6's post-step"; a follow-up named the tool.
- *Change:* measured Q5 (app `dd0ca55` question, `d0402e3` code, results after; `c7cd593` an every-page reader added after them, marked): five files G1-G5. A root `set text(lang: "ur")` before any content writes `/R2L` and `/Lang` ur, also with an English title page in `text(lang: "en")`; per-chapter language or a root rule after page 1 writes `/L2R`; `binding: auto` follows each page's language and flips in a mixed book. Two runs, identical.
- *After:* Decision 6 is a template rule (root `text(lang)` first, local `lang` for other-language pages, binding set explicitly, never `auto`), no post-step; the Urdu row cites E25; the post-step follow-up and Decision 2's "post-steps" are gone; E6 now says it was the mixed book; E25 added; README §Q5.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (reviewer-architecture, fresh, high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0003-render-engine.md:57-58 (Decision 6); also :72, :113, E6 :136 | Decision 6 says an all-Urdu book needs a post-render step because "Typst writes `/L2R` (E6)". E6 (`renderer-bench/README.md`:94-95) measured one mixed book, mostly English, with the language set per chapter. It inferred the all-Urdu case without testing it, and this card's README lists that case under "Not tested". Typst 0.15.1 takes `/Direction` from the document-level `text(lang)`. I checked this on 2026-12-29 with the sha256-checked binary. A file starting `#set text(lang: "ur")` writes `/Direction/R2L`. The same file starting `#set text(lang: "ur")` with English content also writes `/R2L`. A mostly-Urdu file with no document-level `ur` and an English title page first writes `/L2R`. The cited source does not support the claim the decision rests on. | The `render` build card follows Decision 6. It picks and ships a PDF post-processor: a new binary on the host (ADR 0002 constraint 6) that rewrites print files after Typst and outside the print-rule check. It does so for something one root-level `set text(lang:)` already gives. The rule that actually sets the direction (document-level language) is not recorded. A template that sets the language per chapter, as the bench did, keeps `/L2R`. The Urdu row's "Met with Decision 6's post-step" rests on a tool that has not been chosen, not on a measurement. |
| 2 | Medium | adr/0003-render-engine.md:87 (with :86, :98, :160) | WeasyPrint's only stated reason for rejection is that it failed to install on this Mac. Its trigger, "passes rows 7-9 and 13 where Typst fails one", can never fire: D2 passes all four. The one rule Typst cannot meet (row 12, PDF/X; accepted cost :98) is one WeasyPrint's docs list. They give `pdf/x-1a, pdf/x-3, pdf/x-4, pdf/x-5g` and `device-cmyk()` (https://doc.courtbouillon.org/weasyprint/stable/api_reference.html, fetched 2026-12-29). | A printer answers that PDF/X is required (Revisit :160). The table then points the team only to Prince (USD 3,800, licence-marked PDFs). The free HTML/CSS engine, in the language the Phase 3 themes are already written in, is never weighed. The owner's bulk review sees the options weighed without this one. Contained, because the Revisit trigger reopens the decision. |
| 3 | Medium | adr/0003-render-engine.md:33-40, :107-108 | Decision 2 changes two module-map contracts and records them only as an uncarded follow-up. It adds `overflows` to `render`'s return. It also puts "the element library that draws each of the four types' element kinds" in `render`'s adapter, while the map gives `layout` "the four templates, themes and fonts" and `validator` reads template values from `layout` (N5). At the same time it says it "moves no responsibility between modules". | A Phase 5 planner of `validator` loads `module-map.md`, sees `render → {bytes, pages}`, and plans no overflow check. That is the case p4-03 showed page counts cannot see. Separately, a look value written into the Typst element library and not passed as a token is invisible to `validator`'s N5 comparison against `layout`'s template values. |
| 4 | Medium | adr/0003-render-engine.md:28-63 | The ADR holds eight decisions: engine and binary, port and `RenderInput` contract, font policy, CMYK policy, overflow mechanism, R2L post-step, EPUB deferral, version pin. `factory/templates/adr.md` §Rules says "One decision per ADR", because such decisions "cannot be superseded independently". | The printers answer p4-10's open question with "RGB accepted". Decision 4 must change, and the only way is to supersede ADR 0003 whole, including the engine choice and the port contract. |
| 5 | Low | adr/0003-render-engine.md:75 | The worst-case time uses 6 renders. p4-03's loop is up to 6 fit renders plus the contents render. Decision 5's overflow query adds a compile per render (the README says it compiles again). | Worst case at 301 pages locally is about 14 compiles, roughly 19 s, not 8.1 s. N2 and the 300 s step limit are not at risk. |
| 6 | Low | adr/0003-render-engine.md:30-31, E19 :149 | The pinned sha256 `7f9fdd95…e0fa` belongs to the `typst-x86_64-apple-darwin` archive. I checked it against my download. | Decision 1 says "the release binary checked by its sha256 (E19)". A Linux host (p4-07) needs a different archive whose hash this ADR does not record, so the check cannot be followed there as written. |
| 7 | Low | adr/0003-render-engine.md:30 | The wrap cover is assigned to Typst, but no wrap cover was made (README "Not tested"). The needs table has no wrap-cover row and no `UNVERIFIED` tag. | A reader of the needs table takes all three PDFs as shown. The spine-width page with bleed is assumed. Low risk, since Typst sets custom page sizes. |

Notes: ADR checklist only (module-map, schema, cost-model items n/a). Typst 0.15.1 x86_64-apple-darwin sha256 matched. Re-ran in a temp copy: Q1 D1 and D2 grades and checks identical except path; Q2 overflow marks byte-identical (`typst eval 'query(<overflow>)…'` same; E-all2.png matches); Q3 F-cmp.txt, F-fonts.json, pics.json identical; Q4(b) 301 pages 1.44-1.49 s wall, ~7.2 CPU s, 1.22 GB. Q4(a) not re-run. Recomputed p4-03 maxima (5 at ±15%, 6 at +25%, 0/252 misses), Chrome 1.32-2.60 s and 1.39-1.45 s start-up, $0.00106/1000 pages, ₹0.03, 20.3 s. Git order correct. Typst lists no PDF/X. Not verified: Prince price page, live research URLs.
````
- Round 2: PASS (reviewer-architecture, fresh, high, 2026-12-29)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/adr/0003-render-engine.md:37-39 (Decision 2), with :57-62 (Decision 6) | Decision 6 now needs a book-level input: a root `set text(lang: <book language>)` and a binding side "from the book's direction". The `RenderInput` contract in Decision 2 still lists only "language and direction per run". It has no book language or book direction field. The fix added the dependency but did not change the contract. | The `layout` build card follows Decision 2's field list and emits a language for each run only. The `render` adapter then has to work out the book language itself. If it takes the first run, an Urdu book that opens with an English title page gets a root `en`. That is case G3/G5: `/Direction /L2R`, `/Lang en`. The binding side is set from the wrong direction too. Contained: Decision 6 says "book language" in words, so a careful builder would add the field. |
| 2 | Low | adr/0003-render-engine.md:62 (Decision 6), E25 :159; prototypes/render-engine/README.md:28 and :121-123 | The ADR says `binding: auto` "follows each page's language" (README: "the language of each page's content"). Q5's own G4 contradicts this. Page 1 there is English content in `text(lang: "en")` but stays right-bound (outside edge left). So auto follows the language in force where the page starts, not the language of the content on it. | A reader could take the wording as a rule about content. No wrong build follows from it, because Decision 6 bans `auto` anyway. |

Round-1 High 1 is fixed, checked against the file: Decision 6 (:57-62) is a template rule (root `set text(lang:)` before any content, local `lang` for other-language pages, explicit binding side); the post-render tool is gone; Decision 2 (:33-35) no longer mentions post-steps; the post-step follow-up (:117) removed; the Urdu row (:76) cites E25; E6 (:140) narrowed to the mixed book. No new Critical or High. Findings 2-7 in known-issues-adr.md §ADR 0003 round 1 as written, none made worse.

Notes: ADR checklist only. Typst 0.15.1 sha256 matched. Re-ran run_r2l.sh: r2l.json and r2l-bleed-all-pages.json identical (G1/G4 /R2L ur; G2/G3/G5 /L2R en). Git order correct (dd0ca55, d0402e3, c7cd593 marked as later, results b82fa7a0). Extra temp probe: binding: right alternates as right-bound on G1, G3, G4; binding: left as left-bound; neither changes /Direction, so "explicit binding: right is untested" holds. Line counts match (169/130/174). Not verified: Hindi under root lang "hi".
````

Closure: Passed. Findings 1-2 to `adr/known-issues-adr.md`

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: ADR 0003 proposed (Typst for every PDF, pinned 0.15.1 binary as a child process inside `render`'s adapter; EPUB later). Prototype `prototypes/render-engine/` (app `card/p4-13-adr-render-engine`): Typst print interior D2 passes all print rules both p4-10 files failed; overflow marks; fonts from a folder byte-identical; p4-04 re-run; 301 pages 1.35 s. Also edited `adr/INDEX.md` (own row, as p4-14/p4-15 did) and `prototypes/INDEX.md` (row 7), both free once p4-06 closed. Follow-ups not carded: module-map row (`overflows`, engine-neutral templates), production fonts and licences, EPUB ADR.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). ADR 0003 proposed: Typst 0.15.1 for every PDF, binary as child process inside render adapter; EPUB later. Prototype render-engine: print rules pass (D2), overflow marks, fonts from folder, 301 pages 1.35 s
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 1 FAIL; High 1 fixed on measurement (Q5: root `text(lang)` sets `/Direction`; Decision 6 now a template rule, no post-step); findings 2-7 verbatim to `adr/known-issues-adr.md`; INDEX counts 0003 169, known-issues 130, render-engine README 174.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). round 1 High 1 fixed: Q5 measured, root text(lang) sets /Direction /R2L; Decision 6 now a template rule with explicit binding, no post-step; findings 2-7 to known-issues-adr
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 PASS; findings 1-2 to `adr/known-issues-adr.md` §ADR 0003; HANDOFF §Next action line; closing to done. Prototype branch `card/p4-13-adr-render-engine` stays pushed, unmerged (throwaway code).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Passed: round 2 VERDICT: PASS
