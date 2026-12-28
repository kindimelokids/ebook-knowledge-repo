# Known issues — feature 12, languages

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 10 open `p2-13-feature-12-languages.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal (with
> the reviewer's row it quotes) and acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 12
2. [Medium](#medium) — 8 entries; digits, showable characters, shaping, set-apart English, Urdu direction
3. [Low](#low) — 2 entries; a wording, a trace

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 12, beside
  [feature-12-languages.md](feature-12-languages.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card, citing its card id; one that no longer applies is
  dropped with a line why, on the planning card. No card is filed per entry.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m4-native-digits
`p2-13-feature-12-languages.m4-native-digits` · Medium · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 4, Medium)
**Say whether AC9's 0-9 rule covers digits a user types and digits the AI writes**

Close round 1 finding 4 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 4 | Medium | feature-12-languages.md:63-65 | AC9 "never a script's own digits" vs AC5/AC14 "as typed"; no check or failure path for AI-written native digits | A Devanagari digit typed in a title: AC9 and AC14 tests expect opposite outcomes |

- [ ] AC1 — AC9 says whether a digit the user typed in a script's own form stays as typed or is refused, and AC14 agrees with it.
- [ ] AC2 — A generated or AI-rewritten version with a script's own digits has a stated check and failure path, or the file says why none is needed.
- [ ] AC3 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m5-showable-set
`p2-13-feature-12-languages.m5-showable-set` · Medium · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 5, Medium)
**Name the characters each book language can show, for AC23**

Close round 1 finding 5 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 5 | Medium | feature-12-languages.md:127-129 | AC23 never says which set of characters "the book's language cannot show" | Tamil title edited to Devanagari, or author's name in Latin: save or refuse? |

- [ ] AC1 — AC23 says, per book language, which characters an edit may hold (its own script, English letters, digits, punctuation, other scripts of the nine or not), so a tester can tell save from refuse for a Devanagari title in a Tamil book and a Latin author name.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m6-shaping-check
`p2-13-feature-12-languages.m6-shaping-check` · Medium · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 6, Medium)
**Make the validator catch wrongly joined letters, not only missing ones**

Close round 1 finding 6 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 6 | Medium | feature-12-languages.md:104-107 | AC18 requires correct conjuncts and Urdu joining, but the validator check and AC21 cover only characters that "cannot show" | Malayalam conjuncts drawn unjoined pass the validator and are delivered |

- [ ] AC1 — AC18's check, and AC21's failure path, cover letters drawn but wrongly joined (conjuncts, Urdu joining), or the file states how such pages are otherwise kept from delivery (for example a Phase 7 check per language).
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m7-browser-language-list
`p2-13-feature-12-languages.m7-browser-language-list` · Medium · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 7, Medium)
**Say which entry of the browser's ordered language list AC1 uses**

Close round 1 finding 7 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 7 | Medium | feature-12-languages.md:37-40 | AC1 "the browser's preferred language" is singular; browsers send an ordered list | French first then Hindi: Hindi or English? |

- [ ] AC1 — AC1 says what happens when the browser lists several languages and the first is not one of the nine (the first of the nine in the list, or English).
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m8-same-script-languages
`p2-13-feature-12-languages.m8-same-script-languages` · Medium · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 8, Medium)
**Hindi and Marathi in one book: owner decision or stated assumption**

Close round 1 finding 8 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 8 | Medium | feature-12-languages.md:183 | "Hindi and Marathi told apart" out of scope is the author's decision, not owner-cited nor marked Assumption | A Marathi order delivered largely in Hindi passes every check |

- [ ] AC1 — The out-of-scope line on languages that share a script is either decided by the owner (or owner-delegated) and cited so, or replaced by a check that a Marathi book is not delivered in Hindi (and the like).
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m10-edit-set-apart-english
`p2-13-feature-12-languages.m10-edit-set-apart-english` · Medium · review of p2-13-feature-12-languages round 2, 2026-12-22 (finding 1, Medium)
**AC24 and AC22a: set-apart English in a user's own edit**

Close round 2 finding 1 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 1 | Medium | feature-12-languages.md:138-140 | AC24 still warns on any whole English sentence a user types; AC22a exempts set-apart English only for generated or AI-rewritten versions, yet the trace says it is the same free check on every version | A user adds a set-apart Python block to a Tamil "Python for beginners" book: AC24 expects a warning, AC22a's rule does not count it; two test-writers assert opposite things |

- [ ] AC1 — AC24 says whether English set apart as example, quotation or code in a user's own edit gets the warning, consistent with AC22a.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m11-inline-quotation
`p2-13-feature-12-languages.m11-inline-quotation` · Medium · review of p2-13-feature-12-languages round 2, 2026-12-22 (finding 2, Medium)
**AC22a: does a quoted English sentence inside running text count as set apart**

Close round 2 finding 2 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 2 | Medium | feature-12-languages.md:129-134 | "Set apart ... as a quotation" does not say whether an English sentence in quotation marks inside the running text counts as set apart | Hindi lesson line `कहिए: "How are you?"`: running text fails AC22 and refunds after retries; set apart passes; both readings allowed |

- [ ] AC1 — AC22a says whether an English sentence in quotation marks inside a running-text sentence counts as set apart, so the Hindi lesson example has one expected outcome.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m12-urdu-code-direction
`p2-13-feature-12-languages.m12-urdu-code-direction` · Medium · review of p2-13-feature-12-languages round 2, 2026-12-22 (finding 3, Medium)
**AC17: direction of set-apart English or code blocks in Urdu books**

Close round 2 finding 3 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 3 | Medium | feature-12-languages.md:97-102, 129-134 | AC17 gives left-to-right order only to numbers and English terms inside an Urdu line, nothing for a set-apart English or code block on a mirrored page | `print("hi")` in a right-to-left block shows with punctuation moved, breaking AC22a's "exactly as written" |

- [ ] AC1 — AC17 says how a set-apart English or code block reads and is aligned on a mirrored Urdu page, so a test can assert it shows exactly as written.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

## Low

### m9-native-speaker-wording
`p2-13-feature-12-languages.m9-native-speaker-wording` · Low · review of p2-13-feature-12-languages round 1, 2026-12-22 (finding 9, Low)
**AC27: native speaker, as the owner chose, not "fluent reader"**

Close round 1 finding 9 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 9 | Low | feature-12-languages.md:146-147 | AC27 says "one fluent reader per language"; the owner's option was "Native speaker per language" | A fluent non-native reader signs off Urdu screens |

- [ ] AC1 — AC27 and the Open questions row 7 say "native speaker", matching the option the owner picked on 2026-12-22.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).

### m13-ac22a-trace
`p2-13-feature-12-languages.m13-ac22a-trace` · Low · review of p2-13-feature-12-languages round 2, 2026-12-22 (finding 4, Low)
**AC22a's trace credits F2 and R16 with a rule they do not state**

Close round 2 finding 4 of `p2-13-feature-12-languages` in `specs/features/feature-12-languages.md`. The reviewer's row, unedited:

> | 4 | Low | feature-12-languages.md:246 | AC22a's trace cites "F2 (a topic not refused before payment is not refused after it, R16)", but neither F2 nor R16 states that rule | p2-15 copying the trace credits R16 with a rule it does not contain |

- [ ] AC1 — AC22a's traceability row cites only what F2 and R16 say (refused topics are refused before any charge), or marks the rest as the author's reasoning.
- [ ] AC2 — `specs/features/feature-12-languages.md` stays ≤300 lines with its INDEX first; any choice goes to the owner (or, while delegation stands, takes the recommended option marked owner-delegated); SPEC.md is not edited (recorded for `p2-15` if it changes SPEC).
