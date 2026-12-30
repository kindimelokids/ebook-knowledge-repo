# architecture/ — INDEX

> How the app is cut into modules, and later its data shapes and measured costs (Phase 4). Decisions with
> rejected alternatives are in `adr/`; the evidence behind them in `prototypes/`.

| # | File | Read it when | Lines |
|---|---|---|---|
| 1 | [module-map.md](module-map.md) | You plan or write app code, or need which module owns a behaviour, a table or a queue | 299 |
| 2 | [module-map-surface.md](module-map-surface.md) | You send a notice, read a setting, write a route or a command, or need a table's or queue's columns: what the Phase 5 plans fixed beside the map | 89 |
| 3 | [module-map-gaps.md](module-map-gaps.md) | You supersede an ADR the map extends, or build a call the map marks open (moved out of the map by `p5-10`) | 46 |
| 3a | [module-map-choices.md](module-map-choices.md) | A map row cites "A<n>", or you change a boundary one of the author's choices set (moved out of the map by `p6-f02-map-sync`) | 182 |
| 4 | [account-deletion.md](account-deletion.md) | You build F1's deletion, add a table, prefix or queue, or write the restore runbook | 285 |
| 5 | [deletion-payments.md](deletion-payments.md) | You build `billing`'s provider events, `orders`' payment handler, the restore of payments, or mandate cancels around a deletion | 227 |
| 6 | [provider-calls.md](provider-calls.md) | You build any call to the payment provider: refunds and their queue, a refused refund's retry, the owner's close, debits, mandate cancels | 274 |
| 7 | [provider-calls-alternatives.md](provider-calls-alternatives.md) | You review or change a provider-call design: the alternatives rejected, moved out of provider-calls.md | 48 |
| 8 | [book-schema.md](book-schema.md) | You read or write a book's content: its fields, limits, versions, languages, and how to validate (the validation run is in the notes file) | 228 |
| 9 | [book-schema.json](book-schema.json) | You validate a book (JSON Schema 2020-12; six sample books in `examples`) | 1404 |
| 10 | [book-schema-notes.md](book-schema-notes.md) | You repeat the check of the six samples, the broken books and the legal edge cases against `book-schema.json` | 83 |
| 11 | [known-issues-architecture.md](known-issues-architecture.md) | You plan or build a module named in it: Medium/Low review findings on these documents, kept instead of cards; full, continued in part 2 | 296 |
| 11a | [known-issues-architecture-part2.md](known-issues-architecture-part2.md) | The same, from `p6-f02-map-sync-2` on: its rulings per card and open items; full, continued in part 3 | 300 |
| 11b | [known-issues-architecture-part3.md](known-issues-architecture-part3.md) | The same, from `p6-f02-07-per-book-payment.m2-gathered` round 1 on | 23 |
| 12 | [cost-model.md](cost-model.md) | You price a tier, set a text or image budget, meter costs (F11), or judge N1: ₹ per book per tier and type, with the arithmetic and what stays `UNVERIFIED`; Phase 5's picture rule, `p4-09`'s ceiling per type and download costs (§10) | 296 |
| 12a | [cost-model-quality-checks.md](cost-model-quality-checks.md) | You price, redesign or gate feature-04's quality checks: what they add per Course book, that they break N1, C8, ₹23 and ₹122, option (a) and the further levers, and OQ4 with its recommendation | 100 |
| 13 | [phase-4-gate.md](phase-4-gate.md) | You decide or check the Phase 4 gate, or plan Phase 5: owner decisions, delegated choices, what each card decided, risks R1-R6, deferred cards, the lists to read | 187 |
