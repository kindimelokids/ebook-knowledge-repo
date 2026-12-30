# Known issues — feature 04, validator (part 2)

> The continuation of [known-issues-f04.md](known-issues-f04.md), which stands at 297 lines. Same rule: Medium and Low
> review findings on feature 04's files, kept here instead of as cards (`factory/standards/review-loop.md` §Follow-up
> cards). Read it when you plan (Phase 5) or build (Phase 6) feature 04, beside
> [feature-04-validator.md](feature-04-validator.md), [feature-04-validator-book-wide.md](feature-04-validator-book-wide.md) and
> [feature-04-validator-curriculum.md](feature-04-validator-curriculum.md).

## INDEX
1. [p2-q2-book-wide-checks round 1, finding 8](#p2-q2-book-wide-checks-round-1-finding-8) — `validator`, `writer`: SPEC F4 and GLOSSARY do not name the book-wide checks, *contents* with its section lines, *conventions* or *numerical*
2. [p2-q2 round 2, findings 2-10](#p2-q2-round-2-findings-2-10) — `validator`, `writer`: open: a preview's forward references, a rewrite against later chapters, AC32's claims-list path unbarred, AC13's "has"; folded by the `.f1` card: the run order, re-solving, a regenerated previewed part, calls per item, the paid check's AC33 count
3. [p2-q3 round 2](#p2-q3-round-2) — `validator`, `writer`: open: no recall bar for AC46, a curriculum value judged a factual error, AC46 with no "reader's own" limit, the paid check outside AC45's fail-closed

## p2-q2-book-wide-checks round 1, finding 8

Source: review of `p2-q2-book-wide-checks` round 1 (2026-12-30, a fresh `reviewer-spec`, FAIL), verbatim on
`board/*/p2-q2-book-wide-checks.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that
card, whose files do not include SPEC.md or GLOSSARY.md (the coordinator's word). Line numbers are those of round 1.

Modules: `validator`, `writer` (`module-map.md`; the terms are the book-wide checks' and the conventions the writer records).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Medium | feature-04-validator-book-wide.md:35-37; specs/GLOSSARY.md | *contents* (now including the per-section lines), *conventions* and *numerical* are defined only in this file. SPEC F4 and GLOSSARY do not name them, and the card's pre-flight says so. This breaks the reviewer-spec checklist item "defined in the glossary". | A planner reading SPEC and GLOSSARY, or feature-03's citation "feature-04 AC31", does not learn that "contents" now carries section lines, and misses the book-wide checks in F4's steps. |

## p2-q2 round 2, findings 2-10

Source: review of `p2-q2-book-wide-checks` round 2 (2026-12-30, a fresh `reviewer-spec`, FAIL), verbatim on
`board/*/p2-q2-book-wide-checks.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that
card, which was split on its High 1 (`p2-q2-book-wide-checks.f1-ac33-extra-calls`, which may fold findings 2-4).
Line numbers are those of round 2.

Modules: `validator`, `writer` (`module-map.md`; the book-wide checks and the conventions and contents the writer records).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | feature-04-validator-book-wide.md:116-118 (AC38 worked case) | The worked case says AC33 "makes 10 + 2 = 12 calls ... which runs again on chapter 7 after each regeneration". That is only true if AC33 first ran before AC32 regenerated chapter 7. The file never says what order AC32 and AC33 run in. | A builder runs AC32 to completion, regenerations included, and only then runs AC33. AC33 makes 10 calls, which is within its cap (g = 0), but a test that asserts the worked case's 12 fails this correct run. |
| 3 | Medium | feature-04-validator-book-wide.md:82-84, :89-90, :114-115 (AC34) | The solver's call is shown "the item, its chapter and the conventions", but h counts only regenerations of the MCQ and QnA parts. AC18 re-runs "the checks ... on the version as changed". The file does not say whether a regenerated chapter, whose MCQs did not change, has its MCQs solved again. | In the worked case, chapter 7 is regenerated twice. Builder A solves its MCQs again each time (the chapter the solver sees changed) and makes c + 2 calls, against a cap of c + 0. Builder B does not. Both follow the text. |
| 4 | Medium | feature-04-validator-book-wide.md:50-52 vs :105-109 (AC37); feature-04-validator.md:65-67 (AC7, X9) | The rule says no check runs again on a previewed part. But X9 regenerates a previewed part that fails its own free check, and the file does not say whether a previewed part that has been regenerated is still "previewed". | In the paid version, chapter 1's MCQ part fails AC10 and is regenerated with a new key. Read literally, AC34 does not solve the new key, so the book is delivered with a key nobody checked, against AC37's "no version is delivered with such a check ... not run". Another builder solves it. |
| 5 | Medium | feature-04-validator-book-wide.md:74-78 (AC33, numbered places "in the version"), :42 (the checks also run on a free preview) | The fix for M6 looks up numbered places in the version. A free preview holds only the contents and chapter 1, so in a preview a correct forward reference points to a place the version does not hold. | A preview's chapter 1 says "Section 2.1 applies this to lenses". The preview holds no section 2.1, so chapter 1 fails and is regenerated. If the writer keeps the reference, the preview is not shown (AC6), even though it was correct. |
| 6 | Medium | feature-04-validator-book-wide.md:42-43, :49, :62-70 (AC32 in a rewrite or fix) | Book order compares a chapter only with the claims lists of the chapters before it. Only a chapter "regenerated after the check first ran" is compared with every list, and only the paid check is said to run "against the rest". The file does not say whether a chapter rewritten with AI, or fixed, is compared with the later chapters' lists. | A user rewrites chapter 3, and the new text contradicts chapter 8. Under book order, chapter 3 is compared with chapters 1-2 only, so no failure and no warning is produced. Under the "regenerated" rule, the user gets a warning (or chapter 3 fails). The user sees different outcomes from two builds. |
| 7 | Medium | feature-04-validator-book-wide.md:97-103 (AC36) vs :62-66 (AC32) | AC32 has two paths: against a convention, and against an earlier chapter's claims list. M3 gave AC31 a catch bar for each half; AC32 still has one pooled bar, so the claims-list path is guarded only by the I1 item and AC32's own must-fail. Nothing checks that a claims list holds the claims its chapter states. | An implementation whose claims lists are always empty is not marked "cut". It catches every planted contradiction that conflicts with the conventions. With a sample in which 9 of the 10 contradictions are of that kind, it meets AC36's 90%, while chapter-against-chapter contradictions (the I1 class) go uncaught in real books. |
| 8 | Low | feature-04-validator.md:92 (AC13, compaction 4) vs feature-03-generation.md:62 (AC6) | "has the PDF's content" means slightly less than "carries the same content as the PDF": an EPUB with extra content satisfies "has". feature-03 AC6 keeps the old wording, so the two files now word one rule differently. | A tester reads "has" as "contains at least" and passes a reflowing EPUB with an extra page; feature-03 AC6 would fail it. |
| 9 | Low | feature-04-validator-book-wide.md:82-83 vs :89-90 (AC34) | "answers each in a call shown the item" can be read as one call per item. The criterion's calls line says one call per chapter. | A builder makes one call per item, and the calls far exceed c + h. |
| 10 | Low | feature-04-validator-book-wide.md:115-116 (AC38, paid check) | "one call per check per changed part" does not fit AC33, which checks one chapter together with its extras. | A user edits chapter 3 and its worksheet, then pays for a check with AI. One build makes 1 AC33 call, another makes 2. |

Status (2026-12-30): findings 2, 3 and 4 **folded** into feature-04-validator-book-wide.md by
`p2-q2-book-wide-checks.f1-ac33-extra-calls` (D18: the run order AC31 → AC32 → AC33 → AC34 with AC38's worked cases
recomputed; a chapter's regeneration re-solves nothing; a regenerated previewed part is previewed no longer). Lows 9
and 10 are **fixed** by the same card, as part of its one counting rule (AC34: one call per chapter, all its items;
the paid check: one call per check per unit with a changed part it watches). Findings 5, 6, 7 and 8 stay open.

## p2-q3 round 2

Source: review of `p2-q3-curriculum-and-region` round 2 (2026-12-31, a fresh `reviewer-spec`, PASS), verbatim on
`board/*/p2-q3-curriculum-and-region.md` §Review. Findings 1, 2, 3 and 5 copied word for word (`review-loop.md`
§Follow-up cards); findings 4 and 6-10 were folded by that card (coordinator exception to rule 6, 2026-12-31). Line
numbers are those of round 2.

Modules: `validator`, `writer` (the judge's region and curriculum checks; the conventions the writer records).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-04-validator-curriculum.md:85-96 (AC42); feature-04-validator-book-wide.md:106-113 (AC36) | AC46, the new region check on the conventions inside AC31's call, has no recall bar. AC36 measures only "each half of AC31" (overlaps, wrong conventions). AC42 plants region errors in chapters only. | A judge that never flags a 230 V convention passes every gate. If the writer also ignores AC22, the convention keeps 230 V. Then round 1's High 1 deadlock comes back: AC43 fails the chapter, AC32 fails the 220 V regeneration. Worst with a preview, whose conventions are kept for all 4 attempts. Same shape as round 1's Medium 4. |
| 2 | Medium | feature-04-validator-curriculum.md:97-106 (AC43), :120-123 (AC46); feature-04-validator.md:108-113 (AC16); feature-04-validator-book-wide.md:64-65 (AC31) | "The curriculum value wins" is stated only against the region sheet. Nothing says a curriculum value cannot be a factual or unit error under AC16, or under AC31's factual check on the conventions. | On the example list, the judge is given India's sheet value of 230 V. It may list NCERT's "220 V" as a factual error. AC46 requires 220 V, so the contents page fails both ways. After 2 regenerations the attempt fails; after 4 attempts the order is refunded. This depends on the judge's knowledge, so it is not graded High; the orchestrator may judge. |
| 3 | Medium | feature-04-validator-curriculum.md:120-123 (AC46); feature-03-generation.md:149 (AC22) | AC46 lists every convention that "differs ... from the region sheet". It has no "given as the reader's own" limit, which AC43 has. AC22 also copies every sheet value the book uses into the conventions. | Suppose a US sheet gives the measurement system as US customary. A US physics course book's conventions in newtons and metres then become region entries. The contents page is regenerated toward imperial units, or fails. This needs a non-India sheet, which no AC requires yet. |
| 5 | Low | feature-04-validator-curriculum.md:113-116 (AC45) | Fail-closed covers an order, a free preview, a rewrite and a fix. It does not cover a paid "check with AI" (AC5), which runs AC43. A failed preview's path is F3/F7/F10's, not AC6's. | A paid check on a book whose sheet version cannot be read could report "no region entries" without the sheet. |
