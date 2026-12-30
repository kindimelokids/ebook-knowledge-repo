# Book schema notes — the validation run

> The command that checks `book-schema.json`'s seven samples, its broken books and its legal edge cases, with the output
> of the last run. Moved out of [book-schema.md](book-schema.md) to keep that file within 300 lines. Written by the
> architect for `p4-02-book-schema`, 2026-12-24; cases and run for schema 2.0 by `p4-book-schema-practice-fields`, 2026-12-31.

## INDEX
1. [Validation run](#validation-run) — to repeat the check of the samples and the broken and legal books

## Validation run

Each sample must be valid, each broken book must fail, and each legal edge case must pass. Run from this folder:

```sh
python3 - book-schema.json <<'EOF'
import json, sys, copy
from jsonschema import Draft202012Validator as V
S = json.load(open(sys.argv[1], encoding="utf-8")); V.check_schema(S); v = V(S)
c = lambda b: b["versions"][0]["content"]
pr = lambda b: c(b)["profile"]
ch0 = lambda b: c(b)["body"]["chapters"][0]
ex = lambda b: ch0(b)["extras"]
page = lambda b: c(b)["disclaimerPage"]
w = lambda kind: {"kind": kind, "wordingRef": "w-" + kind, "heading": "H", "paragraphs": ["P"]}
we = lambda: {"given": ["d = 12 km", "t = 0.5 h", "Find v."], "formula": "v = d / t", "substitution": "12 / 0.5", "answer": "v = 24 km/h", "check": "24 km/h x 0.5 h = 12 km"}
def judged(b): c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("medical")]}
def confirmed(b): pr(b).update(confirmedNotSensitive=True, topicCheckKinds=["financial"]); c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("financial")]}
def as_1_0(b): b["schemaVersion"] = "1.0"; [ch.pop("intro") for ch in c(b)["body"]["chapters"]]
def caption(b):
    v2 = copy.deepcopy(b["versions"][0]); v2.update(number=2, origin="edit", madeFrom=1); b["versions"].append(v2)
    v2["content"]["body"]["chapters"][0]["steps"][0]["figure"]["caption"] = "The bike, upside down, rests on a towel."
def tasks_in_1_1(b):
    v2 = copy.deepcopy(b["versions"][0]); v2.update(number=2, origin="rewrite", madeFrom=1); b["versions"].append(v2)
    v2["content"]["body"]["chapters"][0]["extras"]["worksheet"] = {"tasks": [{"kind": "draw", "label": "Draw your zone.", "answer": "A plan of one zone."}] * 2}
def no_formats(b):
    pr(b)["curriculum"]["examFormats"] = []; e = ex(b)
    for k in ("shortAnswers", "numericals", "caseBased", "longAnswers"): e.pop(k)
    e["mcqs"] = [e["mcqs"][0]]; e["mcqs"][0].pop("marks"); e["qna"] = [{"question": "Q", "modelAnswer": "A"}]
def ar_not_mcq(b):
    pr(b)["curriculum"]["examFormats"] = [f for f in pr(b)["curriculum"]["examFormats"] if f["format"] != "mcq"]; ex(b)["mcqs"][0].pop("marks")
def ar_unrecorded(b): pr(b)["curriculum"]["examFormats"] = [f for f in pr(b)["curriculum"]["examFormats"] if f["format"] != "assertion-reason"]
def qna_not_ordered(b): pr(b)["extrasOrdered"].update(qna=False)
must_fail = [
 ("sample-course-en", "chapter 1's MCQs an empty list", lambda b: ex(b).update(mcqs=[])),
 ("sample-course-en", "chapter 1 has 2 tips", lambda b: ex(b)["tips"].pop()),
 ("sample-course-en", "short-answer items in a book with no curriculum", lambda b: ex(b).update(shortAnswers=[{"question": "Q", "modelAnswer": "A", "marks": 2}])),
 ("sample-course-en", "no topic", lambda b: pr(b).pop("topic")),
 ("sample-course-en", "tips present, not ordered", lambda b: pr(b)["extrasOrdered"].update(tips=False)),
 ("sample-course-en", "chapter intro holds a line feed", lambda b: ch0(b).update(intro="Two\nlines")),
 ("sample-course-en", "confirmed not sensitive, yet a page", confirmed),
 ("sample-course-en", "a 1.1 chapter without its intro", lambda b: ch0(b).pop("intro")),
 ("sample-course-curriculum-en", "a short-answer item with no marks", lambda b: ex(b)["shortAnswers"][0].pop("marks")),
 ("sample-course-curriculum-en", "a numerical with no marks", lambda b: ex(b)["numericals"][0].pop("marks")),
 ("sample-course-curriculum-en", "an assertion-reason item with no marks", lambda b: ex(b)["mcqs"][1].pop("marks")),
 ("sample-course-curriculum-en", "a plain MCQ with no marks, MCQ recorded", lambda b: ex(b)["mcqs"][0].pop("marks")),
 ("sample-course-curriculum-en", "a section's worked example missing its Check", lambda b: ch0(b)["sections"][1]["workedExamples"][0].pop("check")),
 ("sample-course-curriculum-en", "a numerical's answer missing its Substitution", lambda b: ex(b)["numericals"][0]["modelAnswer"].pop("substitution")),
 ("sample-course-curriculum-en", "a case-based item of 1 question", lambda b: ex(b)["caseBased"][0]["questions"].pop()),
 ("sample-course-curriculum-en", "a case-based item of 5 questions", lambda b: ex(b)["caseBased"][0]["questions"].extend([{"question": "Q", "answer": "A"}] * 3)),
 ("sample-course-curriculum-en", "a worksheet of 1 task", lambda b: ex(b)["worksheet"].update(tasks=ex(b)["worksheet"]["tasks"][:1])),
 ("sample-course-curriculum-en", "a worksheet of 7 tasks", lambda b: ex(b)["worksheet"]["tasks"].extend(ex(b)["worksheet"]["tasks"][:2])),
 ("sample-course-curriculum-en", "a match task with no answer", lambda b: ex(b)["worksheet"]["tasks"][2].pop("answer")),
 ("sample-course-curriculum-en", "a name field as a task", lambda b: ex(b)["worksheet"]["tasks"].__setitem__(0, {"kind": "write", "label": "Name"})),
 ("sample-course-curriculum-en", "a 2.0 worksheet of 1.x items", lambda b: ex(b).update(worksheet={"items": [{"kind": "draw", "label": "Draw a mirror."}]})),
 ("sample-course-curriculum-en", "plain QnA beside the exam formats", lambda b: ex(b).update(qna=[{"question": "Q", "modelAnswer": "A"}])),
 ("sample-course-curriculum-en", "short answer recorded, none in chapter 1", lambda b: ex(b).pop("shortAnswers")),
 ("sample-course-curriculum-en", "exam-format items, QnA not ordered", qna_not_ordered),
 ("sample-course-curriculum-en", "assertion-reason item, not recorded", ar_unrecorded),
 ("sample-course-curriculum-en", "short answer recorded at three values", lambda b: pr(b)["curriculum"]["examFormats"].append({"format": "short-answer", "marks": 1})),
 ("sample-case-en", "first case has 6 parts", lambda b: ch0(b)["cases"][0]["parts"].pop()),
 ("sample-case-en", "medical topic, neither ticked nor confirmed", lambda b: pr(b).update(sensitiveTick=False)),
 ("sample-case-en", "two medical wordings", lambda b: page(b)["wordings"].append(w("medical"))),
 ("sample-case-en", "ticked, no page", lambda b: c(b).update(disclaimerPage=None)),
 ("sample-case-en", "ticked, page says the AI judge added it", lambda b: page(b).update(addedBecause="ai-judge")),
 ("sample-case-en", "medical found, page has only legal", lambda b: page(b)["wordings"][0].update(kind="legal")),
 ("sample-howto-en", "step 1 image has no caption", lambda b: ch0(b)["steps"][0]["figure"].pop("caption")),
 ("sample-howto-en", "title ends in a line feed", lambda b: c(b)["cover"].update(title="Fix a Flat\n")),
 ("sample-howto-en", "title holds U+2028", lambda b: c(b)["cover"].update(title="Fix\u2028a Flat")),
 ("sample-howto-en", "a step's worked example missing its Given", lambda b: ch0(b)["steps"][0].update(workedExamples=[{k: x for k, x in we().items() if k != "given"}])),
 ("sample-howto-en", "a curriculum on a how-to book", lambda b: pr(b).update(curriculum={"examFormats": []})),
 ("sample-picture-en", "a checklist in Let's talk and play", lambda b: c(b)["body"]["letsTalkAndPlay"].update(checklist=["a"] * 4)),
 ("sample-picture-en", "extras ordered, Let's talk and play null", lambda b: c(b)["body"].update(letsTalkAndPlay=None)),
 ("sample-picture-en", "MCQ answer 3 of 3 options", lambda b: c(b)["body"]["letsTalkAndPlay"]["mcqs"][0].update(answer=3)),
 ("sample-course-hi", "Hindi set right to left", lambda b: pr(b)["language"].update(direction="rtl")),
 ("sample-picture-ur", "version 2 says the order made it", lambda b: b["versions"][1].update(origin="order"))]
must_pass = [
 ("sample-course-en", "chapter 1 has 4 MCQs", lambda b: ex(b)["mcqs"].pop()),
 ("sample-course-en", "chapter 1 has 7 MCQs and 4 QnA", lambda b: (ex(b)["mcqs"].extend(ex(b)["mcqs"][:2]), ex(b)["qna"].append(ex(b)["qna"][0]))),
 ("sample-course-en", "back cover of 1 paragraph", lambda b: c(b)["backCover"].update(description=["One paragraph."])),
 ("sample-course-en", "a 1.0 document with no chapter intros", as_1_0),
 ("sample-course-en", "unticked, the AI judge added a medical page", judged),
 ("sample-course-en", "a 1.1 book's version 2 with 2.0 tasks", tasks_in_1_1),
 ("sample-course-curriculum-en", "the list records no format: plain MCQs and QnA, no marks", no_formats),
 ("sample-course-curriculum-en", "a chapter teaching no formula, no numericals", lambda b: ex(b).pop("numericals")),
 ("sample-course-curriculum-en", "assertion-reason recorded, not MCQ: a plain MCQ, no marks", ar_not_mcq),
 ("sample-howto-en", "version 2 edits a caption", caption),
 ("sample-howto-en", "a step holds a worked example", lambda b: ch0(b)["steps"][0].update(workedExamples=[we()]))]
books = {ex["bookId"]: ex for ex in S["examples"]}
print("samples:", ", ".join(f'{k} {"INVALID" if list(v.iter_errors(b)) else "valid"}' for k, b in books.items()))
def run(book, f): b = copy.deepcopy(books[book]); f(b); return "fails" if list(v.iter_errors(b)) else "passes"
for want, rows in (("fails", must_fail), ("passes", must_pass)):
    for book in books:
        got = [(why, run(bk, f)) for bk, why, f in rows if bk == book]
        if got: print(f"{book}, each {want}: " + "; ".join(y if g == want else "BAD " + y for y, g in got))
EOF
```

**Output, run 2026-12-31** with `jsonschema` 4.26.0 (`Draft202012Validator`) on CPython 3.12.13, after
`p4-book-schema-practice-fields`. Nothing was installed: the 2026-12-24 scratch venv had lost its package files, so
the run took `uv`'s cache, already unpacked (jsonschema 4.26.0, referencing 0.37.0, rpds-py 0.30.0, attrs 25.4.0,
jsonschema-specifications 2025.9.1, and typing_extensions 4.15.0, which referencing 0.37.0 needs on CPython 3.12: without
it the run stops at `TypeError: 'default' is an invalid keyword argument for typevar()`), on `PYTHONPATH`, without `-I` (which drops it), from this folder, which holds no
`.py` file. `check_schema` raised nothing:

```
samples: sample-course-en valid, sample-case-en valid, sample-howto-en valid, sample-picture-en valid, sample-course-hi valid, sample-picture-ur valid, sample-course-curriculum-en valid
sample-course-en, each fails: chapter 1's MCQs an empty list; chapter 1 has 2 tips; short-answer items in a book with no curriculum; no topic; tips present, not ordered; chapter intro holds a line feed; confirmed not sensitive, yet a page; a 1.1 chapter without its intro
sample-case-en, each fails: first case has 6 parts; medical topic, neither ticked nor confirmed; two medical wordings; ticked, no page; ticked, page says the AI judge added it; medical found, page has only legal
sample-howto-en, each fails: step 1 image has no caption; title ends in a line feed; title holds U+2028; a step's worked example missing its Given; a curriculum on a how-to book
sample-picture-en, each fails: a checklist in Let's talk and play; extras ordered, Let's talk and play null; MCQ answer 3 of 3 options
sample-course-hi, each fails: Hindi set right to left
sample-picture-ur, each fails: version 2 says the order made it
sample-course-curriculum-en, each fails: a short-answer item with no marks; a numerical with no marks; an assertion-reason item with no marks; a plain MCQ with no marks, MCQ recorded; a section's worked example missing its Check; a numerical's answer missing its Substitution; a case-based item of 1 question; a case-based item of 5 questions; a worksheet of 1 task; a worksheet of 7 tasks; a match task with no answer; a name field as a task; a 2.0 worksheet of 1.x items; plain QnA beside the exam formats; short answer recorded, none in chapter 1; exam-format items, QnA not ordered; assertion-reason item, not recorded; short answer recorded at three values
sample-course-en, each passes: chapter 1 has 4 MCQs; chapter 1 has 7 MCQs and 4 QnA; back cover of 1 paragraph; a 1.0 document with no chapter intros; unticked, the AI judge added a medical page; a 1.1 book's version 2 with 2.0 tasks
sample-howto-en, each passes: version 2 edits a caption; a step holds a worked example
sample-course-curriculum-en, each passes: the list records no format: plain MCQs and QnA, no marks; a chapter teaching no formula, no numericals; assertion-reason recorded, not MCQ: a plain MCQ, no marks
```

**AC5 of the card.** "chapter 1 has 4 MCQs" passes under 2.0 (the per-book count is the validator's, feature-04 AC8), so it
moved to the must-pass list; "chapter 1's MCQs an empty list" replaced it as a must-fail. Each new refusal was checked to
come from the rule its name gives (the failing keyword's schema path), not from another error.

**The samples.** The four Phase 3 theme samples in full (`design/book-themes/<type>/`); the `indian-languages` Hindi
chapter 1 and Urdu Part 1 (no extras; a version 2 swaps page 2's picture for a kept upload). The two course books are
1.1, with the theme's intros; the other four stay 1.0, valid under 1.1 and 2.0. C16: what this card wrote.
`sample-course-curriculum-en` (2.0, by `p4-book-schema-practice-fields`) is one chapter of a Class 10 Science
workbook on the mirror formula, with the example list's formats and marks (feature-05-practice AC33): one item of each exam format,
a worked example in a section (AC36's must-hold numbers) and one task of each of AC37's five kinds. It shows each
shape once; its counts are not AC32 to AC34's, which are the validator's. The physics, the names and the mirror
numbers are that card's own.
