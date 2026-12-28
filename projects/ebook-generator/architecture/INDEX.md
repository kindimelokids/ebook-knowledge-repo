# architecture/ — INDEX

> How the app is cut into modules, and later its data shapes and measured costs (Phase 4). Decisions with
> rejected alternatives are in `adr/`; the evidence behind them in `prototypes/`.

| # | File | Read it when | Lines |
|---|---|---|---|
| 1 | [module-map.md](module-map.md) | You plan or write app code, or need which module owns a behaviour, a table or a queue | 282 |
| 2 | [account-deletion.md](account-deletion.md) | You build F1's deletion, add a table, prefix or queue, or write the restore runbook | 280 |
| 3 | [deletion-payments.md](deletion-payments.md) | You build `billing`'s provider events, `orders`' payment handler, the restore of payments, or mandate cancels around a deletion | 227 |
| 4 | [provider-calls.md](provider-calls.md) | You build any call to the payment provider: refunds and their queue, a refused refund's retry, the owner's close, debits, mandate cancels | 274 |
| 5 | [provider-calls-alternatives.md](provider-calls-alternatives.md) | You review or change a provider-call design: the alternatives rejected, moved out of provider-calls.md | 48 |
| 6 | [book-schema.md](book-schema.md) | You read or write a book's content: its fields, limits, versions, languages, and how to validate (the validation run is in the notes file) | 228 |
| 7 | [book-schema.json](book-schema.json) | You validate a book (JSON Schema 2020-12; six sample books in `examples`) | 1404 |
| 8 | [book-schema-notes.md](book-schema-notes.md) | You repeat the check of the six samples, the broken books and the legal edge cases against `book-schema.json` | 83 |
| 9 | [known-issues-architecture.md](known-issues-architecture.md) | You plan or build a module named in it: Medium/Low review findings on these documents, kept instead of cards | 131 |
| 10 | [cost-model.md](cost-model.md) | You price a tier, set a text or image budget, meter costs (F11), or judge N1: ₹ per book per tier and type, with the arithmetic and what stays `UNVERIFIED` | 266 |
| 11 | [phase-4-gate.md](phase-4-gate.md) | You decide or check the Phase 4 gate, or plan Phase 5: owner decisions, delegated choices, what each card decided, risks R1-R6, deferred cards, the lists to read | 187 |
