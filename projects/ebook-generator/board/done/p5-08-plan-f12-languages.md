---
id: p5-08-plan-f12-languages
title: "Plan feature 12 (languages), English and Hindi, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-12-languages.md, projects/ebook-generator/plans/feature-12-languages.md]
depends_on: [p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-07-plan-f01-accounts]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T08:55:36+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-08-plan-f12-languages — Plan feature 12 (languages), English and Hindi, for the core-first slice

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
   - [Carried from p5-01](#carried-from-p5-01)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Feature 12's core part is English and Hindi everywhere: scripts, characters, every message, fonts per script in the layout, readability limits in the validator, the app language (`languages`, carried by `layout`, `validator`, `accounts`, `notifications`, `messaging`; module map F12 and §Core-first slice). After this card the board holds the build cards that make the core slice work in Hindi as well as English.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-12-languages` only and writes no code.

## Why these dependencies

`depends_on: [p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-07-plan-f01-accounts]`: Hindi's readability limits go into the `validator` cards `p5-03` plans, its fonts per script into the `layout` cards `p5-04` plans, and the app language into the `accounts` cards `p5-07` plans. This plan adds to each and must `depends_on` those cards. The rest follow through them.

## Acceptance criteria

- [ ] AC1 — Given `projects/ebook-generator/specs/features/feature-12-languages.md`, when the plan is written, then `projects/ebook-generator/plans/feature-12-languages.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: English and Hindi: scripts and showable characters, digits, every message, Devanagari shaping in the layout, readability limits, the app language; Hindi's native reader before the core launch (owner 2026-12-23).
- [ ] AC2 — Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [ ] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [ ] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [ ] AC6 — Given the owner's 2026-12-23 decision (native readers: Hindi before the core launch), then the plan names the card or the gate step at which a native Hindi reader checks the core slice's books and screens.
- [ ] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

### Carried from p5-01

- [ ] AC8 — Given plan `plans/feature-02-order.md` Risk 14 (owner-delegated 2026-12-28: recommended option; Risk 9), then this card words in `feature-12-languages.md` AC1 that the page language follows the first language of the browser's ordered list that the app offers, else English (known-issues-f12 m7 (a)), and in AC9 that a page count typed in a script's own digits is read as that number and shown back in 0-9 (m4 (a)), each with its trace to the answer.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the sequence, cutting cards, module exclusivity, Done when |
| `factory/templates/plan-table.md` | the plan's shape; prose plans are rejected |
| `factory/templates/task-card.md` | every card this plan writes |
| `factory/standards/task-sizing.md` | what one card holds |
| `factory/standards/review-loop.md` §Finding every list | the rule; **re-run it**: the lists named below are today's `find`, a copy that may be stale |
| `factory/standards/definition-of-done.md` §Plan | the gate this card closes on |
| `factory/agents/reviewer-plan.md` | the pre-flight checklist |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions made since KICKOFF | rows: 2026-12-23 core first, individual seller, current usage limit; 2026-12-24 phone matters; 2026-12-28 local first, review depth by risk, lean review; 2026-12-29 G1-G12, D1-D10. Never re-ask them |
| `projects/ebook-generator/architecture/module-map.md` | §Modules, §Allowed calls, §Flows to modules, §Core-first slice, §Rules every module keeps |
| `projects/ebook-generator/specs/features/feature-12-languages.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §F12, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0003-render-engine.md` | `set text(lang:)`, fonts per script, direction by template rule |
| `projects/ebook-generator/adr/0004-text-ai.md` | marks and languages in the writer and judge |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | messages in the user's language |
| `projects/ebook-generator/plans/feature-04-validator.md`, `feature-05-book-types.md`, `feature-01-accounts.md` | the cards this plan adds to and `depends_on` |
| `projects/ebook-generator/design/book-themes/` INDEX | the Hindi samples |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §1, §2, §4, §5, §6 (`validator`, `messaging`, `layout`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding), §6 (`layout`) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-12-languages` outside the core-first slice: the other seven languages and Urdu right to left (Urdu's native reader before it ships, owner 2026-12-23). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 7 items fixed (the re-run `find` after
  pulling showed known-issues-f08 §4, added by `p5-06`'s review while this plan was written and tagged `languages`,
  `orders`, `app`, `tests`: now loaded by cards 01, 04-09 and accounted, finding 14 made card 09 AC5 leave out
  `p6-f03-16` AC2's paid DeepSeek run; reading every skipped section's `Modules:` line found known-issues-f03 §5 (`orders`,
  `catalog`) and adr §4 (`catalog`) missing for card 05: both loaded and accounted; the plan's card-criterion numbers for
  04 and 09 corrected to the cards as written; Risk 17's coordinator edits given deadlines (f08 §4 finding 5's lesson);
  Risk 12 closed, `p6-f08-10` unrenamed; the open-card count corrected to 126).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-12-languages.md:1-201` (INDEX :3; phase table :24-42, no prose plan; core only, English and Hindi: scripts per book 01, 02; showable characters and fonts 04 with `p6-f04-11`; digits 03, 08 with `p6-f02-08`; every message 08; Devanagari shaping on a real render 04; readability limits `p6-f04-09` (row AC19); the app language 05, 06, 07; the Hindi native speaker Risk 14 :195) | yes |
| AC2 | `plans/feature-12-languages.md:80-110` (AC1-AC29 each a named card, an earlier plan's card, or later with its carrier: AC8, AC17 the Urdu launch; AC23, AC24 feature 07's plan; AC25 feature 11's wording card; AC28 Phase 7's owner spend) | yes |
| AC3 | `plans/feature-12-languages.md:62-78`; `python3 excl.py board` (scratchpad `p508/`) over 126 open cards in `todo/`, `in-progress/`, `review/`, parent and child paths shared: 0 unordered pairs with a `p6-` card, no missing dependency, 6 among factory and planning cards (Risk 18); `python3 walk.py board p6-f12-` (ranges, continuation lists, `f10`+ ids; parser self-tested): every card a criterion names is in that card's `depends_on` closure, 0 violations. Modules created: `tests/f12-language` 01, `tests/f12-fonts` 04, `tests/f12-catalogue` 08, `tests/f12-e2e` 09; every other module and route exists upstream (Risk 17 names the map rows) | yes |
| AC4 | `plans/feature-12-languages.md:112-168` (18 lists named: whole, sections, or skipped with the reason; every skipped section's `Modules:` line read; every entry loaded: criterion, spec edit or dropped); `find` re-run and `known-issues-rule.sh` exit 0 at start and before release | yes |
| AC5 | `board/todo/p6-f12-01…09` (every task-card field; ≤5 Given/when/then criteria; modules from the map; Files to load by section, with each card's lists by the rule for its modules; depends_on; test-writer 01 before 02; reviewer Opus 5.5 `high`, authors Sonnet 5.5 `medium`, no payment, refund or deletion code; every card runs on the fakes and local stand-ins, 04 and 09 with the pinned real Typst) | yes |
| AC6 | `plans/feature-12-languages.md:195` (Risk 14: the Phase 7 core-launch checklist step, reading 08's `strings:export` sheet, 09's emails, the core screens and the Hindi sample books) | yes |
| AC7 | `git show --stat` of this card's commit: `feature-12-languages.md` (spec, 281 lines), the plan (201), `plans/INDEX.md` row 9, the 9 new cards, this card; nothing in `../ebook-app`; edits outside listed in plan Risk 17 (:198) and the handoff log | yes |
| AC8 | `specs/features/feature-12-languages.md:38` (AC1, the browser's ordered list), :64 (AC9, typed and AI digits), traces :253, :260 | yes |

`factory/scripts/tests/any-tool.sh` exit 0; `factory/scripts/tests/known-issues-rule.sh` exit 0.

**Round 2** (2026-12-29), fixing round 1's Highs 1-2 and the cheap Mediums the coordinator named:

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High (letter runs fail formulas, acronyms, units, names) | yes: the round-1 rule in node (`rule-r1.mjs`) fails `y = mx + c`, `DNA RNA ATP`, `10 kg, 5 km, 3 cm` with Latin, `α + β + γ = 180°` with Greek | plan row `language` steps (0), (3), (4): prose elements only; counting words exclude single letters, digits or symbols, units after a number, acronyms, capitalised non-first words; N = 3; Risk 21 weighs (a) structural, (b) flag-then-judge (≈ ₹0.12 a flagged part), (c) as was; spec AC22; 01 AC1-AC4, 02 AC3 | node run below: every finding-1 example passes in hi and en, bare and with `.` |
| 2 High (span order unspecified; quoted code) | yes: `"name = input("Enter your name: ")"` fails with Latin | step (1): one left-to-right scan with a stack and a straight-quote open/close rule; 03 AC2 asks code, formulas and titles inside “ ” | node: both code-line forms pass, also inside a Hindi sentence |
| 4 Medium (♥️ in no course-theme face) | taken from the reviewer's cmap read | 04 AC2 uses ©️ (U+00A9 U+FE0F) instead | © is in both font samples (plan row font samples) |
| 5 Medium (inch mark, no space after `.`/`।`) | yes: both pass under round 1 | step (1) straight-quote rule; step (2) splits with or without a space | node: `वह 5" …`, `…step.यह है।`, `यह है।This …` fail with Latn |
| 10 Medium (false invariant) | yes: `“यह” is a very good book.` fails | 01 AC3 rewritten to invariants true by construction; the case is an expected failure in 01 AC4 | node: fails with Latn, as 01 AC4 says |
| 11 Medium (f04-11 AC5 pointed at a later card) | yes: 04 follows f04-11 through f05-07 | Risk 5 and the accounting row: the coordinator narrows f04-11 AC5 to its own code | `walk.py`: 0 violations |
| 14 Low (`index`) | yes | `index` and `length` in code points of the original Text; masking keeps offsets | 01 AC2 asserts the slice; node prints index and text |
| 8, 9, 13 (filed, then fixed) | yes | 08 AC1 kind keys; 02 Goal and Risk 1 claim; `POST /api/lang` answers `303` to `back`, 05 AC2 | known-issues-f12 round 1 status line |
| 3, 6, 7, 12 | filed | known-issues-f12 §p5-08-plan-f12-languages round 1, module-tagged, INDEX line 4; named in cards 02-08's known-issues-f12 row | `known-issues-rule.sh` exit 0 |

Checks after round 2: `excl.py` over 126 open cards, 0 pairs with a `p6-` card, 6 factory/planning pairs (Risk 18);
`walk.py … p6-f12-` 0 violations; `any-tool.sh` and `known-issues-rule.sh` exit 0; `find` re-run: 18 lists. The node
run of the final rule (`node rule.mjs 3`, scratchpad `p508/`; N = 2 gives 73/76, N = 4 gives 74/76):

```
ok [Deva] "y = mx + c" -> pass
ok [Latn] "y = mx + c" -> pass
ok [Deva] "x + y + z = 10" -> pass
ok [Latn] "x + y + z = 10" -> pass
ok [Deva] "(a + b)² = a² + 2ab + b²" -> pass
ok [Latn] "(a + b)² = a² + 2ab + b²" -> pass
ok [Deva] "Hyper Text Markup Language" -> pass
ok [Latn] "Hyper Text Markup Language" -> pass
ok [Deva] "pip install numpy pandas" -> pass
ok [Latn] "pip install numpy pandas" -> pass
ok [Deva] "HTML, CSS, JavaScript" -> pass
ok [Latn] "HTML, CSS, JavaScript" -> pass
ok [Deva] "10 kg, 5 km, 3 cm" -> pass
ok [Latn] "10 kg, 5 km, 3 cm" -> pass
ok [Deva] "DNA RNA ATP" -> pass
ok [Latn] "DNA RNA ATP" -> pass
ok [Deva] "Clean Code by Robert Martin" -> pass
ok [Latn] "Clean Code by Robert Martin" -> pass
ok [Latn] "α + β + γ = 180°" -> pass
ok [Deva] "α + β + γ = 180°" -> pass
ok [Deva] "y = mx + c." -> pass
ok [Deva] "10 kg, 5 km, 3 cm." -> pass
ok [Deva] "DNA RNA ATP." -> pass
ok [Deva] "Clean Code by Robert Martin." -> pass
ok [Deva] "HTML, CSS, JavaScript." -> pass
ok [Deva] "Hyper Text Markup Language." -> pass
ok [Latn] "x + y + z = 10." -> pass
ok [Latn] "(a + b)² = a² + 2ab + b²." -> pass
ok [Latn] "α + β + γ = 180°." -> pass
ok [Deva] "x + y + z = 10." -> pass
ok [Deva] "(a + b)² = a² + 2ab + b²." -> pass
ok [Deva] "α + β + γ = 180°." -> pass
ok [Latn] "y = mx + c." -> pass
ok [Latn] "10 kg, 5 km, 3 cm." -> pass
ok [Latn] "DNA RNA ATP." -> pass
ok [Latn] "Clean Code by Robert Martin." -> pass
ok [Latn] "HTML, CSS, JavaScript." -> pass
ok [Latn] "Hyper Text Markup Language." -> pass
ok [Latn] "\"name = input(\"Enter your name: \")\"" -> pass
ok [Latn] "“name = input(\"Enter your name: \")”" -> pass
ok [Deva] "\"name = input(\"Enter your name: \")\"" -> pass
ok [Deva] "“name = input(\"Enter your name: \")”" -> pass
ok [Deva] "यह कोड लिखें: “name = input(\"Enter your name: \")” और चलाएँ।" -> pass
ok [Deva] "यह कोड लिखें: \"name = input(\"Enter your name: \")\" और चलाएँ।" -> pass
ok [Deva] "चलाएँ: “pip install numpy pandas.”" -> pass
ok [Deva] "print(\"Hello, world!\")" -> pass
ok [Deva] "यह एक अध्याय है। This is a very important step. आगे बढ़ें।" -> Latn
ok [Deva] "वह 5\" स्क्रीन है। This phone is very cheap. \"अच्छा\"" -> Latn
ok [Deva] "This is a very important step.यह है।" -> Latn
ok [Deva] "यह है।This is a very important step." -> Latn
ok [Deva] "Python is easy to learn." -> Latn
ok [Deva] "“यह” is a very good book." -> Latn
ok [Deva] "Mix the flour and the water well!" -> Latn
ok [Deva] "कहिए: \"How are you?\"" -> pass
ok [Deva] "“This is a very important step.”" -> pass
ok [Deva] "(This is a very important step.)" -> pass
ok [Deva] "«This is a very important step.»" -> pass
ok [Deva] "‘This is a very important step.’" -> pass
ok [Deva] "कंप्यूटर (Computer) एक मशीन है।" -> pass
ok [Deva] "हम Python में कोड लिखते हैं।" -> pass
ok [Deva] "It is." -> pass
ok [Latn] "The word नमस्ते means hello." -> pass
ok [Latn] "राम घर जाता है।" -> Deva
ok [Deva] "இது ஒரு நல்ல புத்தகம்." -> Taml
ok [Latn] "ॐ नमः शिवाय" -> pass
ok [Deva] "He said \"this is wrong. यह गलत है।" -> Latn
ok [Deva] "pip install numpy pandas." -> Latn
ok [Deva] "Introduction to Algorithms by Cormen." -> Latn
ok [Deva] "Read “Introduction to Algorithms” by Cormen." -> pass
ok [Deva] "पानी 100°C पर उबलता है। इसे H₂O कहते हैं।" -> pass
ok [Deva] "अपने कंप्यूटर पर टर्मिनल (Terminal) खोलें और “python --version” लिखें।" -> pass
ok [Latn] "In yoga, the pose called Tadasana (ताड़ासन) means mountain pose." -> pass
ok [Latn] "Say “नमस्ते, आप कैसे हैं?” to greet someone politely." -> pass
ok [Latn] "Use 2 cups of atta and 1 tsp of salt." -> pass
ok [Deva] "Don’t do this, it is very bad." -> Latn
ok [Deva] "" -> pass
N=3: 76/76 as expected
```

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-12-languages.md:56 (row `language`, steps 3-4); board/todo/p6-f12-01-language-check-tests.md:57 (AC3 pins it) | The rule treats any 3 or more letter runs that are all in one other script as a foreign "sentence". So text that is not a sentence fails whenever it sits in its own Text (a paragraph, list item, MCQ option or checklist line): a formula, a list of acronyms, an acronym spelled out, a list of units, a multi-word name, the title of a reference book. That goes against the AC22 this card edited ("a whole sentence or paragraph … written in a script other than the book's"; "a word or term in another script … does not count"). Single-letter variables count as words, so for formulas the rule refuses letters by their script. | I ran the rule as written in node 24. In a Hindi book these fail with `Latn`: `y = mx + c`, `x + y + z = 10`, `(a + b)² = a² + 2ab + b²`, the MCQ option `Hyper Text Markup Language`, `pip install numpy pandas`, `HTML, CSS, JavaScript`, `10 kg, 5 km, 3 cm`, `DNA RNA ATP`, `Clean Code by Robert Martin`. In an English book `α + β + γ = 180°` fails with `Grek`. A Hindi maths, science or computer Basic course would regenerate chapters as a matter of course. Seven chapters at ₹2.31 each at peak (Risk 15) add about ₹16 to C ₹16.14, against the ₹23 price. A chapter still failing after 2 regenerations fails the attempt, and F3 ends in a refund. Risk 15 prices a `language` failure as a rare event. |
| 2 | High | plans/feature-12-languages.md:56 step (1); board/todo/p6-f12-03-writer-keeps-the-book-language.md:49 (AC2) | The rule does not say in what order the six mark pairs are removed, or how they nest, and straight `"` cannot nest. Card 03 tells the writer to put code in "quotation marks" without saying which, and card 01 AC1 has no test with quoted code that holds a string. | Read as one left-to-right scan, the code line `"name = input("Enter your name: ")"` in a Hindi book leaves `Enter your name:` exposed and fails with `Latn`. Removing brackets first passes it (node, both orders). AC22a names "Python for beginners" with code set apart in quotation marks as a book that passes. The regeneration feedback names text the AI has already quoted, so the same failure is likely to repeat until the refund. |
| 3 | Medium | plans/feature-12-languages.md:57 (writer rule (b) "for `en` neither line is added"), :182 (Risk 1); p6-f12-03:49 (AC2); p6-f12-02:52 (AC3) | AC22 now fails a Devanagari sentence in an English book. But the English writer is never told to set such text apart (card 03 AC2 forbids adding the line), and AC22a's set-apart rule covers only Indian-language books that show English. The plan also leaves open whether an English book's `RenderInput` draws Devanagari at all (p6-f04-11 AC1 hedges it). My cmap read found that Charter and Avenir Next map no U+0915. So "single words and terms pass" (Risk 1, 02 AC3) is shown only for `language`, not for `characters`. | An English "Bhagavad Gita for beginners" book: a shloka in its own paragraph, or `ॐ नमः शिवाय`, fails `language` (node). Put in quotes, it can still fail `characters` if the English theme fonts lack Devanagari, so the book is regenerated until the Devanagari is gone or it is refunded. |
| 4 | Medium | board/todo/p6-f12-04-theme-fonts-draw-every-character.md:51 (AC2) | AC2's sample includes ♥️ (U+2665 U+FE0F) and requires that no page draws `.notdef`. No face of the course theme maps U+2665: I parsed the cmaps of Charter.ttc, Avenir Next.ttc, Kohinoor.ttc and Devanagari Sangam MN.ttc and U+2665 is missing from all four. AC1 adds fallback fonts only for the sample code points, and Risk 13 does not mention a symbols font. | AC2 cannot pass unless 04 adds a symbols font nobody planned, or changes its own fixture. |
| 5 | Medium | plans/feature-12-languages.md:56 steps (1)-(2) | The rule misses real failures. A stray or odd straight `"` (an inch mark, or an unclosed or mismatched quote) pairs with the next `"` and removes everything between them. A full stop or `।` with no space after it does not split. Card 01 AC4 names that case as a fixture but gives no expected result. | `वह 5" स्क्रीन है। This phone is very cheap. "अच्छा"` passes in a Hindi book (node), and so does `This is a very important step.यह है।`. A whole English sentence is delivered. |
| 6 | Medium | plans/feature-12-languages.md:58, :185 (Risk 4); p6-f12-04:59 (AC4) | `compose` drops the isolates U+2066-U+2069 and U+202A-U+202E for every language, Urdu included once it launches. For Urdu, isolates are the recommended way to embed left-to-right runs (AC8, AC17). Card 04's out of scope tells the Urdu launch only to add a sample, not to revisit this rule. | A user's Urdu title with isolates around "(C++)" shows right on screens, which keep it code point for code point (card 07 AC1). In the PDF its brackets and punctuation are reordered. |
| 7 | Medium | plans/feature-12-languages.md:55; p6-f12-06:45, :52 (AC1, AC3) | `setAppLanguage(userId, lang) → {lang} \| {error: 'not-offered'}` has no refusal while the account is closing. architecture/account-deletion.md:94 lists `setAppLanguage` as refused while waiting (owner Q4), and module-map.md:39 says such writes lock the user's row. | The deletion plan will have to change a return shape and a `POST /api/lang` answer that 06 and its tests have already fixed, or a closing account's language changes against Q4. |
| 8 | Medium | board/todo/p6-f12-08-every-word-in-english-and-hindi.md:46 (AC1) | AC1 requires every catalogue key to be named by a literal `t(` call under `src`. `messaging` takes its email words from `kind` (`send(contact, lang, kind, params)`, module-map :37), and texts come through `languages.sms(kind, …)`. Keys built from a kind are not literals. | If emails or state labels are looked up by a key built from the kind, the test fails for every one of them. 08 can then pass only by editing `messaging` or `notifications`, which it does not declare, or by weakening its own AC. |
| 9 | Medium | p6-f12-02:36 (Goal "text the user typed … never judged"); plan :182 (Risk 1 (b)) | The check judges every Text of `content.body`, and the schema records nothing about who wrote a Text. So "user text is never judged" holds only for `profile` and `cover`. | Once F7 exists: a user's English sentence, saved with AC24's warning, makes every later AI rewrite of another chapter fail `language` on a part that is not regenerated (AC21). The attempt fails and the credits go back, every time. Feature 07's planner reads the claim and does not plan for this. |
| 10 | Medium | board/todo/p6-f12-01-language-check-tests.md:57 (AC3) | One stated invariant is false under the rule: "a Text in which every sentence has a word in the book's script never fails". It fails when that word sits inside a span the check removes. | `“यह” is a very good book.` in a Hindi book fails (node). A property test that writes such Texts fails against a correct 02, so card 01 or 02 spends a review round on it. |
| 11 | Medium | plans/feature-12-languages.md:186 (Risk 5 "p6-f04-11 AC5 may point to 04 AC2, AC3") | p6-f04-11 (chain depth 38) closes before 04 (depth 44, which follows it through f05-07). If its AC5 points to 04, it is a criterion met by a later card's code. | f04-11's reviewer cannot check AC5 when f04-11 closes, so it closes with that criterion unproven. |
| 12 | Low | plans/feature-12-languages.md:198 (Risk 17 deadlines) | "Before p6-f04-11 is claimed" is not checked by `claim.sh` or by any test. It depends on HANDOFF being read. | Little harm if missed: f04-11 is 38 deep, only `p6-f02-01` can be claimed today, and the unedited hedges are harmless. |
| 13 | Low | plans/feature-12-languages.md:53; p6-f05-…:AC2 | `POST /api/lang` answers `204`, yet 05 AC2 says the page is "re-shown". A plain form post that gets a 204 stays where it is. The interface does not say whether the client reloads (JSON) or the server redirects (303). | Without client code the switcher appears to do nothing. |
| 14 | Low | plans/feature-12-languages.md:56 (`index`) | It does not say whether `index` counts code points in the original Text or in the text after spans are removed. | After removal, the index cannot locate the sentence for regeneration feedback or for AC24's editor warning. |

Notes: Loaded the card, plan, 9 cards, f12 spec, module-map, theme tokens, ADR 0003, f04 plan and cards, earlier plans' cards, every known-issues list (step 3 literal). find returns 18 lists; known-issues-rule.sh and any-tool.sh exit 0; accounting complete; f04 §8 findings 1-5 each accounted. Exclusivity over 126 open cards (parent/child shared): no p6- pair, no cycle, no missing dep; 6 p0f/p5 pairs match Risk 18. Closure walk (ranges, / and continuation lists, f10+, AC/Why/Goal): 0 violations. No f12 card in any other card's closure. Every card ≤5 ACs and all fields. Costs check out (₹16.14/7 = ₹2.31, ₹75.70/43 = ₹1.76, cost-model:80, :89); leaving AC28 for later agrees with G3. Nothing reintroduces single-character class refusal, but finding 1 does the same to formulas. Native digits → 0-9 allowed by AC9 (owner 2026-12-22). Dropping bidi in compose and rendering through render from tests/f12-fonts are within declared modules (layout owns themes and fonts, module-map:45). OFL fallback needs no owner decision; production fonts stay a HANDOFF item. pickLang order, cookie and route exact apart from 7 and 13. Not checked: Typst output, ebook-app fonts (no binary; theme folders not written). cmap results from the macOS faces the tokens name.
````

- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-12-languages.md:56 (step 1); specs/features/feature-12-languages.md:152 (AC22a) | The straight single quote `'` is not one of the masked pairs, but AC22a says that anything in quotation marks is set apart. Only ‘ ’ and the straight `"` are masked. | In a Hindi spoken-English book, `अब दोहराएँ। 'I am going to school.' 'She is a teacher.'` fails `language` twice with `Latn` (node). This needs the writer to ignore 03 AC2's “ ” rule, but then it means regeneration and possibly a refund. Card 01 has no such fixture, so nothing exposes it before Phase 7. |
| 2 | Medium | board/todo/p6-f12-01-language-check-tests.md:63 (AC3) | One rewritten invariant is still false: "a Text holding no `”` wrapped in “ ” never fails". It does not hold when the Text contains a `“`: the inner `“` takes the closing `”`, and the outer `“` never closes. So round 1 finding 10's fix ("true by construction") is incomplete. | `“This is a very good book. “x”` fails with `Latn` in a Hindi book (node). A property test whose alphabet includes the marks fails against a correct card 02, and 01 or 02 loses a review round on it. |
| 3 | Medium | plans/feature-12-languages.md:200 (Risk 17, "SIGN-OFF's delegated list gets Risks 1-10") | Risk 17 does not send Risk 21 (or Risk 13) to SIGN-OFF's delegated list, although both are owner-delegated. Risk 21 narrows owner answer 3 (specs/ANSWERS-F07-F12.md:141, "a whole English sentence fails the free checks"). | The owner's bulk review never sees that these now pass in a Hindi book: whole English sentences in list items, checklists, MCQ options, headings and captions; sentences with fewer than 3 counting words (`I am fine.`, `Thank you.`, `It is.`); a paragraph with no closing mark (all pass in node). |
| 4 | Low | plans/feature-12-languages.md:56 (step 3, "2 or more letters") | Only `\p{L}` counts as a letter, so Devanagari words of one consonant plus a vowel sign (है, मैं, जा, दो, हूँ, हैं) never count. | In an English book, `मैं घर जा रहा हूँ।`, `आप कैसे हैं?` and `मुझे पानी दो।` pass (node), although AC22 says Devanagari sentences in an English book fail. An AI drifting into Hindi in an English book is unlikely, and the miss softens known-issues-f12 finding 3. |
| 5 | Low | plans/feature-12-languages.md:56 (steps 1-2) | A full stop or danda inside a masked span does not end a sentence, so a Hindi sentence ending in a quote joins the next sentence. | `उसने कहा “ठीक है।” This is a very important step.` passes in a Hindi book. So does `This is a very important step (यह महत्वपूर्ण है।)` (node). |
| 6 | Low | plans/feature-12-languages.md:57 (writer rule b); p6-f12-03:49 (AC2) | Since the H1 fix, bare formulas and titles pass. The instruction to put "formulas, titles" inside “ ” now only changes how books look, and the model may read "titles" as chapter or section titles. | Every formula in a Hindi maths book is printed inside quotation marks, and chapter titles may come back quoted. No validator rule is broken. |
| 7 | Low | plans/feature-12-languages.md:198 (Risk 15) | Risk 15 says formulas, units, acronyms and quoted code "never cause" a regeneration. Risk 21 itself records `pip install numpy pandas.` failing. | `import numpy as np.` and `SyntaxError: invalid syntax.` written as their own sentences also fail (node), so the cost argument claims more than the rule does. |

Notes: H1 fixed: all ten examples pass in Hindi and English, with and without a full stop. H2 fixed: both forms of the code line pass, also inside a Hindi sentence. Medium 5 fixed: the inch-mark case and the no-space cases fail with Latn. `pip install numpy pandas.` fails, as Risk 21 records. Hinglish (`Aap kaise ho.`, `Main ghar ja raha hoon.`) fails, as AC22 requires. Straight-quoted English passes when there is a space before the quote.
The capital-letter rule is safe for scripts without case: the plan limits it to "a script with case". Every Text field in book-schema.json is in exactly one of the two element lists. Card 03's “ ” rule clashes with nothing in p6-f03-01 (no prompt snapshot), p6-f04-08 (readability only measures) or `characters` (U+201C and U+201D are in both font samples).
Medium 4 is fixed (©️). Medium 10 is partly fixed, see finding 2. Medium 11 is fixed through Risk 5 as a coordinator item with a deadline. Low 14 is fixed. Closure walk in both directions: 0 violations. Exclusivity over 126 open cards, with parent and child paths treated as one module: no pair with a p6- card, no cycle, no missing dependency; the 6 factory and planning pairs match Risk 18. Every card has at most 5 ACs. `find` returns 18 lists; `known-issues-rule.sh` and `any-tool.sh` exit 0.
Process: on the coordinator's direction, Mediums 4, 5, 8-11 and 13 and Low 14 were fixed inside the loop. That goes against review-loop §The loop step 5. I graded those changes too.
Could not check: how often the writer actually follows the “ ” rule (no AI run), and Typst output.
````

Closure: Passed. Findings 1-7 to `specs/features/known-issues-f12.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: planned. Plan `plans/feature-12-languages.md`, 9 cards `p6-f12-01`…`-09`
  in `todo/`, spec edits to `feature-12-languages.md` (AC1, AC9, AC18, AC20-AC24, AC27, out of scope, traces). Owner-delegated
  2026-12-29 (recommended option, options weighed): plan Risks 1-10, 13. **Coordinator** (plan Risk 17, with deadlines):
  module-map rows `languages`, `accounts`, `validator`, `writer`, `layout`, `ui-kit`; the f04 plan :59, :166 and Risk 4;
  `p6-f04-11` AC1 and AC5; `p6-f04-13` AC4 (Risk 16, U+1F600); `specs/INDEX.md` row 12 (257 → 281 lines); SIGN-OFF's
  delegated list (Risks 1-10); HANDOFF items: production fonts (Risk 13), the Hindi native speaker's Phase 7 step
  (Risk 14), the AC28 cost measurement (Risk 15). Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 FAIL (Highs 1-2) fixed in round 2: the `language` rule redesigned
  (plan Risk 21, owner-delegated 2026-12-29: recommended option (a)); Mediums 4, 5, 10, 11 and Low 14 fixed with it;
  findings 3, 6-9, 12, 13 filed to known-issues-f12 (by the coordinator's direction), 8, 9, 13 also fixed. Coordinator:
  narrow `p6-f04-11` AC5 (Risk 5); `specs/INDEX.md` row 12 is now 283 lines. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL: fix Highs 1-2
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). 
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 PASS recorded; findings 1-7 filed to known-issues-f12 §p5-08-plan-f12-languages round 2. **Coordinator item** (round 2 finding 3): SIGN-OFF's delegated list gets Risks 13 and 21 as well as Risks 1-10.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 2 VERDICT: PASS
