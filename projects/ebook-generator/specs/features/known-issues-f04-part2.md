# Known issues — feature 04, validator (part 2)

> The continuation of [known-issues-f04.md](known-issues-f04.md), which stands at 297 lines. Same rule: Medium and Low
> review findings on feature 04's files, kept here instead of as cards (`factory/standards/review-loop.md` §Follow-up
> cards). Read it when you plan (Phase 5) or build (Phase 6) feature 04, beside
> [feature-04-validator.md](feature-04-validator.md) and [feature-04-validator-book-wide.md](feature-04-validator-book-wide.md).

## INDEX
1. [p2-q2-book-wide-checks round 1, finding 8](#p2-q2-book-wide-checks-round-1-finding-8) — `validator`, `writer`: SPEC F4 and GLOSSARY do not name the book-wide checks, *contents* with its section lines, *conventions* or *numerical*

## p2-q2-book-wide-checks round 1, finding 8

Source: review of `p2-q2-book-wide-checks` round 1 (2026-12-30, a fresh `reviewer-spec`, FAIL), verbatim on
`board/*/p2-q2-book-wide-checks.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that
card, whose files do not include SPEC.md or GLOSSARY.md (the coordinator's word). Line numbers are those of round 1.

Modules: `validator`, `writer` (`module-map.md`; the terms are the book-wide checks' and the conventions the writer records).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 8 | Medium | feature-04-validator-book-wide.md:35-37; specs/GLOSSARY.md | *contents* (now including the per-section lines), *conventions* and *numerical* are defined only in this file. SPEC F4 and GLOSSARY do not name them, and the card's pre-flight says so. This breaks the reviewer-spec checklist item "defined in the glossary". | A planner reading SPEC and GLOSSARY, or feature-03's citation "feature-04 AC31", does not learn that "contents" now carries section lines, and misses the book-wide checks in F4's steps. |
