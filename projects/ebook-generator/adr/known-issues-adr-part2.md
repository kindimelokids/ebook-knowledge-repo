# Known issues — ADRs (part 2)

> The continuation of [known-issues-adr.md](known-issues-adr.md), which stands near 300 lines. Same rule: Medium and Low
> review findings on ADRs, kept here instead of as cards (`factory/standards/review-loop.md` §Follow-up cards). Read it
> when the code for the named module is planned (Phase 5) or built (Phase 6). Each entry keeps its source and is copied
> unchanged from the verdict; its line numbers are those of the ADR as reviewed.

## INDEX
1. [ADR 0015 fix card .f1-two-process-settings, round 2, findings 2-6](#adr-0015-fix-card-f1-two-process-settings-round-2-findings-2-6) — `ai-text`, `validator`: folded: the probe's lock kind and whether a second drain waits, when an H2 worker checks probe staleness; open: "a new fingerprint" on redeploy; the closed window at a redeploy; the 23-hour re-probe's cost
2. [ADR 0014](#adr-0014) — `writer`, `diagrams`: its E14 prototype fails 3 of 8 tests on book schema 2.0 (a pointer)

## ADR 0015 fix card .f1-two-process-settings, round 2, findings 2-6

Source: `board/*/p4-adr-judge-different-model.f1-two-process-settings.md` §Review, round 2 (2026-12-31, a fresh
`reviewer-architecture`, FAIL on High 1, which `split.sh` filed as
`p4-adr-judge-different-model.f1-two-process-settings.f1-stale-fingerprint`). Copied word for word (`review-loop.md`
§Follow-up cards); numbered as in that verdict, its line numbers those of ADR 0015 as reviewed at commit `fc9feef9`.
Findings 2 and 3 are **folded** into ADR 0015 C4 by the `.f1-stale-fingerprint` card (2026-12-31: `pg_try_advisory_lock`
on a session-mode connection outside any `db.tx`, a second worker skips; probes checked on every beat and drain); 4 to 6
are for the planner.

Modules: `ai-text`, `validator` (`module-map.md`; the probe, the fingerprint and the open check's records).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | 0015:75-77 | "Probes it under a database lock" does not say what kind of lock. Module-map rule 9 forbids a provider call inside a `db.tx`, so a lock scoped to a transaction is ruled out. A session lock needs a session connection, and H3 functions usually reach Postgres through a transaction pooler (ADR 0006 E5). The ADR also does not say whether a second drain waits for the lock or skips. | A code card wraps the probe in `db.tx` with a transaction lock, which breaks rule 9. Or the lock holds a pooled connection while a hung provider call waits for its timeout, and concurrent drains block toward their 300 s limit during an outage. The code review would catch this. |
| 3 | Medium | 0015:74-80 | The probe paragraph never says when a long-running H2 process checks whether a probe has gone stale or a retry is due. Only the beat has a period (:72). "Due an hour early so a healthy tier does not lapse" and "for the first worker after it" imply a check on every beat, but the text does not say so. | A planner reads the probe as happening at start only. An H2 worker that has run for more than 24 h lets every probe lapse, Premium answers `identity-unknown`, and it stays closed until a restart. It fails closed. |
| 4 | Low | 0015:110 | "A redeploy is a new build id: a new fingerprint" can be read as "a new fingerprint value". The fingerprint hashes (i)-(v), not the build id, so an unchanged judge gives the same value. | A planner puts the build id into the fingerprint, and every deploy closes paying tiers with `no-pass` until the sample is run again (₹170-616, `UNVERIFIED`). |
| 5 | Low | 0015:224-226 | The Consequences record the closed window after a settings change ("until the new hash's probes return"). They do not record the window after a redeploy or rolling deploy: the new key has no fingerprint yet, so (c) fails for every live key. | Paying tiers close for a few seconds on every deploy. A planner's test that expects no gap during a rolling deploy at an unchanged hash fails. The tier fails closed. |
| 6 | Low | 0015:108-109, E11 :284 | Because a probe is due an hour early, a hash is re-probed every 23 h, not every 24 h. That is about 1.04 rounds a day, about ₹0.0151 at the worst-case nine v4-pro rows, against the stated "≤ ₹0.015 a day per hash". | No practical effect. The bound is off by under 1%. |

## ADR 0014

- `p4-book-schema-practice-fields` round 1, finding 2 (Medium, 2026-12-31): E14's `writer-strip.test.mjs` fails tests 3, 6 and 7 of 8 on book schema 2.0, all on `workedExamples`, none on `diagram`; README :105 and the test's :2 still say otherwise. Copied word for word in [known-issues-architecture-part3.md](../architecture/known-issues-architecture-part3.md#p4-book-schema-practice-fields-round-1-findings-2-3).
