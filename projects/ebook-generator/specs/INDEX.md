# specs/ — INDEX

> What v1 of the ebook generator does: behaviour only. Written in Phase 2 from the verified research and the
> owner's answers: SPEC.md first, then one feature file per flow, each reviewed; `p2-15` carried their answers back, and `p2-20` brought SPEC.md in line.

| # | File | Read it when | Lines |
|---|---|---|---|
| 1 | [SPEC.md](SPEC.md) | You need v1's scope, roles, flows, NFRs; read first | 284 |
| 2 | [GLOSSARY.md](GLOSSARY.md) | You need the exact meaning of a term SPEC.md or a feature file uses | 53 |
| 3 | [SIGN-OFF.md](SIGN-OFF.md) | You are the owner signing off Phase 2, or you need what the owner settled on 2026-12-23, or Phase 5's delegated decisions for the next bulk review (§6) | 196 |
| 4 | [TRACEABILITY.md](TRACEABILITY.md) | You need where a requirement (R-id) comes from, or which file holds a feature's answers | 94 |
| 5 | [ANSWERS-F01-F06.md](ANSWERS-F01-F06.md) | You need an owner answer of feature files 01 to 06, and what it changes in SPEC.md | 154 |
| 6 | [ANSWERS-F07-F12.md](ANSWERS-F07-F12.md) | You need an owner answer of feature files 07 to 12, and what it changes in SPEC.md | 150 |
| 7 | [known-issues-spec.md](known-issues-spec.md) | You plan any feature in Phase 5: open Mediums/Lows on SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY | 185 |

`features/` holds the twelve feature files, one per flow of SPEC.md, each with its acceptance criteria (feature 04 in three files, 02 and 05 in two):

| # | File | Read it when | Lines |
|---|---|---|---|
| 01 | [features/feature-01-accounts.md](features/feature-01-accounts.md) | You build or test flow F1 | 270 |
| 02 | [features/feature-02-order.md](features/feature-02-order.md) | You build or test flow F2 | 269 |
| 02b | [features/feature-02-order-curriculum.md](features/feature-02-order-curriculum.md) | You build or test F2's curriculum, syllabus pages, region, syllabus lists and region sheets (AC30 to AC46, D5 to D9) | 233 |
| 03 | [features/feature-03-generation.md](features/feature-03-generation.md) | You build or test flow F3 | 262 |
| 04 | [features/feature-04-validator.md](features/feature-04-validator.md) | You build or test flow F4 | 300 |
| 04b | [features/feature-04-validator-book-wide.md](features/feature-04-validator-book-wide.md) | You build or test F4's checks over the whole book (§H, AC31 to AC38): overlap, contradictions, promises, the solver, repetition; D18 counts their AI calls | 199 |
| 04c | [features/feature-04-validator-curriculum.md](features/feature-04-validator-curriculum.md) | You build or test F4's syllabus coverage and region checks (§I, AC39 to AC46, D19 to D24) | 192 |
| 05 | [features/feature-05-book-types.md](features/feature-05-book-types.md) | You build or test flow F5 | 299 |
| 05b | [features/feature-05-practice.md](features/feature-05-practice.md) | You build or test F5's practice: counts and exam formats by type, curriculum and pages, worked examples, worksheets, the layout text kept or dropped (AC32 to AC41, D13 to D18) | 217 |
| 06 | [features/feature-06-images.md](features/feature-06-images.md) | You build or test flow F6 | 288 |
| 07 | [features/feature-07-editor.md](features/feature-07-editor.md) | You build or test flow F7 | 295 |
| 08 | [features/feature-08-library.md](features/feature-08-library.md) | You build or test flow F8 | 268 |
| 09 | [features/feature-09-payments.md](features/feature-09-payments.md) | You build or test flow F9 | 300 |
| 10 | [features/feature-10-fixes-refunds.md](features/feature-10-fixes-refunds.md) | You build or test flow F10 | 255 |
| 11 | [features/feature-11-admin.md](features/feature-11-admin.md) | You build or test flow F11 | 269 |
| 12 | [features/feature-12-languages.md](features/feature-12-languages.md) | You build or test flow F12 | 283 |

`features/` also holds one known-issues list per feature: the open Medium and Low findings on its feature file, folded
from their cards by `p0f-55-lean-review` (`factory/standards/review-loop.md` §Follow-up cards):

| # | File | Read it when | Lines |
|---|---|---|---|
| 01 | [features/known-issues-f01.md](features/known-issues-f01.md) | You plan (Phase 5) or build (Phase 6) flow F1 | 238 |
| 02 | [features/known-issues-f02.md](features/known-issues-f02.md) | You plan or build flow F2 | 160 |
| 03 | [features/known-issues-f03.md](features/known-issues-f03.md) | You plan or build flow F3 | 280 |
| 04 | [features/known-issues-f04.md](features/known-issues-f04.md) | You plan or build flow F4 | 297 |
| 04b | [features/known-issues-f04-part2.md](features/known-issues-f04-part2.md) | You plan or build flow F4: the continuation of known-issues-f04.md (SPEC and GLOSSARY terms for the book-wide checks; `p2-q2` round 2 findings 5-8 open, 2-4, 9-10 folded) | 67 |
| 05 | [features/known-issues-f05.md](features/known-issues-f05.md) | You plan or build flow F5 | 174 |
| 06 | [features/known-issues-f06.md](features/known-issues-f06.md) | You plan or build flow F6 | 162 |
| 07 | [features/known-issues-f07.md](features/known-issues-f07.md) | You plan or build flow F7 | 123 |
| 08 | [features/known-issues-f08.md](features/known-issues-f08.md) | You plan or build flow F8 | 116 |
| 09 | [features/known-issues-f09.md](features/known-issues-f09.md) | You plan or build flow F9 | 210 |
| 10 | [features/known-issues-f10.md](features/known-issues-f10.md) | You plan or build flow F10 | 105 |
| 11 | [features/known-issues-f11.md](features/known-issues-f11.md) | You plan or build flow F11 | 136 |
| 12 | [features/known-issues-f12.md](features/known-issues-f12.md) | You plan or build flow F12 | 184 |
