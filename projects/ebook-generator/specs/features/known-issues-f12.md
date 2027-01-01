# Known issues — feature 12, languages

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 10 open `p2-13-feature-12-languages.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal (with
> the reviewer's row it quotes) and acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 12
2. [Medium](#medium) — 8 entries; digits, showable characters, shaping, set-apart English, Urdu direction
3. [Low](#low) — 2 entries; a wording, a trace
4. [p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13](#p5-08-plan-f12-languages-round-1-findings-3-6-9-12-13) — `validator`, `writer`, `languages`, `layout`, `accounts`, `app`, `ui-kit`, `messaging`, `notifications`: Devanagari in English books, Urdu isolates, `setAppLanguage` while closing, keys built from a kind, user text judged, an unchecked deadline, the switcher's answer
5. [p5-08-plan-f12-languages round 2, findings 1-7](#p5-08-plan-f12-languages-round-2-findings-1-7) — `validator`, `writer`, `tests`: straight single quotes not masked, an invariant still false, Risks 13 and 21 not sent to SIGN-OFF, one-letter Devanagari words, a full stop inside a span, quoted formulas and titles, Risk 15 overclaims
6. [p6-f12-03 round 1, finding 1](#p6-f12-03-round-1-finding-1) — `writer`: AC9 and digits shown as the subject (decided 2027-01-02)

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 12, beside
  [feature-12-languages.md](feature-12-languages.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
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

## p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13

Source: `board/*/p5-08-plan-f12-languages.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, FAIL on
Highs 1-2), on `631f7882` and the cards `p6-f12-01` to `-09`. Copied word for word (`review-loop.md` §Follow-up cards).
Findings 1, 2, 4, 5, 10, 11 and 14 were fixed by that card in round 2 and are not filed.
Modules: `validator`, `writer`, `languages`, `layout`, `accounts`, `app`, `ui-kit`, `messaging`, `notifications`
(`module-map.md`; finding 3 `writer`, `validator`, `languages`: cards 02, 03; 6 `layout`: 04; 7 `accounts`, `app`: 06;
8 `languages`, `messaging`, `notifications`: 08; 9 `validator`: 02; 12 none, the coordinator's HANDOFF; 13 `app`, `ui-kit`,
`languages`: 05, 06).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | plans/feature-12-languages.md:57 (writer rule (b) "for `en` neither line is added"), :182 (Risk 1); p6-f12-03:49 (AC2); p6-f12-02:52 (AC3) | AC22 now fails a Devanagari sentence in an English book. But the English writer is never told to set such text apart (card 03 AC2 forbids adding the line), and AC22a's set-apart rule covers only Indian-language books that show English. The plan also leaves open whether an English book's `RenderInput` draws Devanagari at all (p6-f04-11 AC1 hedges it). My cmap read found that Charter and Avenir Next map no U+0915. So "single words and terms pass" (Risk 1, 02 AC3) is shown only for `language`, not for `characters`. | An English "Bhagavad Gita for beginners" book: a shloka in its own paragraph, or `ॐ नमः शिवाय`, fails `language` (node). Put in quotes, it can still fail `characters` if the English theme fonts lack Devanagari, so the book is regenerated until the Devanagari is gone or it is refunded. |
| 6 | Medium | plans/feature-12-languages.md:58, :185 (Risk 4); p6-f12-04:59 (AC4) | `compose` drops the isolates U+2066-U+2069 and U+202A-U+202E for every language, Urdu included once it launches. For Urdu, isolates are the recommended way to embed left-to-right runs (AC8, AC17). Card 04's out of scope tells the Urdu launch only to add a sample, not to revisit this rule. | A user's Urdu title with isolates around "(C++)" shows right on screens, which keep it code point for code point (card 07 AC1). In the PDF its brackets and punctuation are reordered. |
| 7 | Medium | plans/feature-12-languages.md:55; p6-f12-06:45, :52 (AC1, AC3) | `setAppLanguage(userId, lang) → {lang} \| {error: 'not-offered'}` has no refusal while the account is closing. architecture/account-deletion.md:94 lists `setAppLanguage` as refused while waiting (owner Q4), and module-map.md:39 says such writes lock the user's row. | The deletion plan will have to change a return shape and a `POST /api/lang` answer that 06 and its tests have already fixed, or a closing account's language changes against Q4. |
| 8 | Medium | board/todo/p6-f12-08-every-word-in-english-and-hindi.md:46 (AC1) | AC1 requires every catalogue key to be named by a literal `t(` call under `src`. `messaging` takes its email words from `kind` (`send(contact, lang, kind, params)`, module-map :37), and texts come through `languages.sms(kind, …)`. Keys built from a kind are not literals. | If emails or state labels are looked up by a key built from the kind, the test fails for every one of them. 08 can then pass only by editing `messaging` or `notifications`, which it does not declare, or by weakening its own AC. |
| 9 | Medium | p6-f12-02:36 (Goal "text the user typed … never judged"); plan :182 (Risk 1 (b)) | The check judges every Text of `content.body`, and the schema records nothing about who wrote a Text. So "user text is never judged" holds only for `profile` and `cover`. | Once F7 exists: a user's English sentence, saved with AC24's warning, makes every later AI rewrite of another chapter fail `language` on a part that is not regenerated (AC21). The attempt fails and the credits go back, every time. Feature 07's planner reads the claim and does not plan for this. |
| 12 | Low | plans/feature-12-languages.md:198 (Risk 17 deadlines) | "Before p6-f04-11 is claimed" is not checked by `claim.sh` or by any test. It depends on HANDOFF being read. | Little harm if missed: f04-11 is 38 deep, only `p6-f02-01` can be claimed today, and the unedited hedges are harmless. |
| 13 | Low | plans/feature-12-languages.md:53; p6-f05-…:AC2 | `POST /api/lang` answers `204`, yet 05 AC2 says the page is "re-shown". A plain form post that gets a 204 stays where it is. The interface does not say whether the client reloads (JSON) or the server redirects (303). | Without client code the switcher appears to do nothing. |

**Status after round 2** (2026-12-29, `p5-08-plan-f12-languages`): finding 8 is carried by `p6-f12-08` AC1 (a key may be
`<prefix>.<kind>` for a kind in a list kept in `languages`); finding 9's claim is corrected in `p6-f12-02`'s Goal and plan
Risk 1 (body Texts are judged whoever wrote them), and what F7 does about a user's saved sentence is feature 07's plan's;
finding 13 is carried by plan §Languages interface row `POST /api/lang` (a plain form post answered `303` to `back`) and
`p6-f12-05` AC2. Findings 3, 6, 7 and 12 are open: 3 for the first English book that shows Devanagari as its subject
(feature 12's later slice, with `p6-f04-11`'s English-theme fonts), 6 for the Urdu launch's plan, 7 for feature 01's
deletion slice (`setAppLanguage` refused while closing, account-deletion.md:94), 12 for the coordinator.

## p5-08-plan-f12-languages round 2, findings 1-7

Source: `board/*/p5-08-plan-f12-languages.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on
`bc637dcb` and the cards `p6-f12-01` to `-09`. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that
card. Finding 3 is a coordinator item in that card's handoff log.
Modules: `validator`, `writer`, `tests` (`module-map.md`; `tests` is the f12 test card 01; finding 1 `validator`, `tests`:
cards 01, 02; 2 `tests`, `validator`: 01, 02; 3 none, the coordinator's SIGN-OFF list; 4 `validator`: 02; 5 `validator`,
`tests`: 01, 02; 6 `writer`: 03; 7 `validator`, `writer`: 02, 03).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-12-languages.md:56 (step 1); specs/features/feature-12-languages.md:152 (AC22a) | The straight single quote `'` is not one of the masked pairs, but AC22a says that anything in quotation marks is set apart. Only ‘ ’ and the straight `"` are masked. | In a Hindi spoken-English book, `अब दोहराएँ। 'I am going to school.' 'She is a teacher.'` fails `language` twice with `Latn` (node). This needs the writer to ignore 03 AC2's “ ” rule, but then it means regeneration and possibly a refund. Card 01 has no such fixture, so nothing exposes it before Phase 7. |
| 2 | Medium | board/todo/p6-f12-01-language-check-tests.md:63 (AC3) | One rewritten invariant is still false: "a Text holding no `”` wrapped in “ ” never fails". It does not hold when the Text contains a `“`: the inner `“` takes the closing `”`, and the outer `“` never closes. So round 1 finding 10's fix ("true by construction") is incomplete. | `“This is a very good book. “x”` fails with `Latn` in a Hindi book (node). A property test whose alphabet includes the marks fails against a correct card 02, and 01 or 02 loses a review round on it. |
| 3 | Medium | plans/feature-12-languages.md:200 (Risk 17, "SIGN-OFF's delegated list gets Risks 1-10") | Risk 17 does not send Risk 21 (or Risk 13) to SIGN-OFF's delegated list, although both are owner-delegated. Risk 21 narrows owner answer 3 (specs/ANSWERS-F07-F12.md:141, "a whole English sentence fails the free checks"). | The owner's bulk review never sees that these now pass in a Hindi book: whole English sentences in list items, checklists, MCQ options, headings and captions; sentences with fewer than 3 counting words (`I am fine.`, `Thank you.`, `It is.`); a paragraph with no closing mark (all pass in node). |
| 4 | Low | plans/feature-12-languages.md:56 (step 3, "2 or more letters") | Only `\p{L}` counts as a letter, so Devanagari words of one consonant plus a vowel sign (है, मैं, जा, दो, हूँ, हैं) never count. | In an English book, `मैं घर जा रहा हूँ।`, `आप कैसे हैं?` and `मुझे पानी दो।` pass (node), although AC22 says Devanagari sentences in an English book fail. An AI drifting into Hindi in an English book is unlikely, and the miss softens known-issues-f12 finding 3. |
| 5 | Low | plans/feature-12-languages.md:56 (steps 1-2) | A full stop or danda inside a masked span does not end a sentence, so a Hindi sentence ending in a quote joins the next sentence. | `उसने कहा “ठीक है।” This is a very important step.` passes in a Hindi book. So does `This is a very important step (यह महत्वपूर्ण है।)` (node). |
| 6 | Low | plans/feature-12-languages.md:57 (writer rule b); p6-f12-03:49 (AC2) | Since the H1 fix, bare formulas and titles pass. The instruction to put "formulas, titles" inside “ ” now only changes how books look, and the model may read "titles" as chapter or section titles. | Every formula in a Hindi maths book is printed inside quotation marks, and chapter titles may come back quoted. No validator rule is broken. |
| 7 | Low | plans/feature-12-languages.md:198 (Risk 15) | Risk 15 says formulas, units, acronyms and quoted code "never cause" a regeneration. Risk 21 itself records `pip install numpy pandas.` failing. | `import numpy as np.` and `SyntaxError: invalid syntax.` written as their own sentences also fail (node), so the cost argument claims more than the rule does. |

## p6-f12-03 round 1, finding 1

Source: review of `p6-f12-03-writer-keeps-the-book-language` round 1 (2027-01-02, `reviewer-code`, Opus 5.5 high, PASS), in that
card's §Review. Copied word for word. About **AC9** (digits the AI writes become 0-9) and known-issues-f12 m4.
Modules: `writer` (`module-map.md`; card `p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/digits.ts:11-29 (the rule itself is spec AC9 and f12 plan writer rule (c)) | Every `\p{Nd}` digit in every Text becomes 0-9. That includes digits shown as the subject, digits inside “ ” and digits inside marked code. The code does what the plan says. The gap is in AC9, which makes no exception for digits that are the subject. | I checked this on the fake. A Hindi counting book's paragraph `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।` comes back as `“1” को एक … “2” को दो`. The MCQ "दो का हिंदी अंक कौन-सा है?" gets options `1,2,3,4`, so its answer is meaningless. Marked code `⟦int("४२")⟧` becomes `int("42")`, although the marking line says to write code exactly. So no Hindi or English book can ever show a Devanagari numeral. Only the owner can change this: it needs an AC9 or known-issues-f12 entry. |

**Decision** (owner-delegated 2027-01-02: recommended option, reversible, listed for the owner's gate): under AC9, digits inside
“ ” (U+201C … U+201D) or inside ⟦ ⟧ marked code are the subject and stay as written; every other digit `\p{Nd}` outside 0-9 that
the AI writes becomes 0-9. Built by `p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject`; AC9's text is unchanged until
the owner's gate reads this entry.
For the owner's gate (round 1 review of `.m1-digits-as-subject`, 2027-01-02): quoted dialogue keeps its digits too, as the decision's literal wording says (`“मेरे पास ५ आम हैं…”` stays as written); only “ ” and ⟦ ⟧ keep, never ‘ ’ or straight `"`.
