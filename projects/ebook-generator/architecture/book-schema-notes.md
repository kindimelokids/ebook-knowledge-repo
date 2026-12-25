# Book schema notes — the validation run

> The command that checks `book-schema.json`'s six samples, its broken books and its legal edge cases, with the output
> of the last run. Moved out of [book-schema.md](book-schema.md) to keep that file within 300 lines; nothing was changed
> in it. Written by the architect for `p4-02-book-schema`, 2026-12-24.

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
page = lambda b: c(b)["disclaimerPage"]
w = lambda kind: {"kind": kind, "wordingRef": "w-" + kind, "heading": "H", "paragraphs": ["P"]}
def judged(b): c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("medical")]}
def confirmed(b): pr(b).update(confirmedNotSensitive=True, topicCheckKinds=["financial"]); c(b)["disclaimerPage"] = {"addedBecause": "ai-judge", "wordings": [w("financial")]}
def as_1_0(b): b["schemaVersion"] = "1.0"; [ch.pop("intro") for ch in c(b)["body"]["chapters"]]
def caption(b):
    v2 = copy.deepcopy(b["versions"][0]); v2.update(number=2, origin="edit", madeFrom=1); b["versions"].append(v2)
    v2["content"]["body"]["chapters"][0]["steps"][0]["figure"]["caption"] = "The bike, upside down, rests on a towel."
must_fail = [
 ("sample-course-en", "chapter 1 has 4 MCQs", lambda b: ch0(b)["extras"]["mcqs"].pop()),
 ("sample-course-en", "no topic", lambda b: pr(b).pop("topic")),
 ("sample-course-en", "tips present, not ordered", lambda b: pr(b)["extrasOrdered"].update(tips=False)),
 ("sample-course-en", "chapter intro holds a line feed", lambda b: ch0(b).update(intro="Two\nlines")),
 ("sample-course-en", "confirmed not sensitive, yet a page", confirmed),
 ("sample-course-en", "a 1.1 chapter without its intro", lambda b: ch0(b).pop("intro")),
 ("sample-case-en", "first case has 6 parts", lambda b: ch0(b)["cases"][0]["parts"].pop()),
 ("sample-case-en", "medical topic, neither ticked nor confirmed", lambda b: pr(b).update(sensitiveTick=False)),
 ("sample-case-en", "two medical wordings", lambda b: page(b)["wordings"].append(w("medical"))),
 ("sample-case-en", "ticked, no page", lambda b: c(b).update(disclaimerPage=None)),
 ("sample-case-en", "ticked, page says the AI judge added it", lambda b: page(b).update(addedBecause="ai-judge")),
 ("sample-case-en", "medical found, page has only legal", lambda b: page(b)["wordings"][0].update(kind="legal")),
 ("sample-howto-en", "step 1 image has no caption", lambda b: ch0(b)["steps"][0]["figure"].pop("caption")),
 ("sample-howto-en", "title ends in a line feed", lambda b: c(b)["cover"].update(title="Fix a Flat\n")),
 ("sample-howto-en", "title holds U+2028", lambda b: c(b)["cover"].update(title="Fix\u2028a Flat")),
 ("sample-picture-en", "a checklist in Let's talk and play", lambda b: c(b)["body"]["letsTalkAndPlay"].update(checklist=["a"] * 4)),
 ("sample-picture-en", "extras ordered, Let's talk and play null", lambda b: c(b)["body"].update(letsTalkAndPlay=None)),
 ("sample-picture-en", "MCQ answer 3 of 3 options", lambda b: c(b)["body"]["letsTalkAndPlay"]["mcqs"][0].update(answer=3)),
 ("sample-course-hi", "Hindi set right to left", lambda b: pr(b)["language"].update(direction="rtl")),
 ("sample-picture-ur", "version 2 says the order made it", lambda b: b["versions"][1].update(origin="order"))]
must_pass = [
 ("sample-course-en", "back cover of 1 paragraph", lambda b: c(b)["backCover"].update(description=["One paragraph."])),
 ("sample-course-en", "a 1.0 document with no chapter intros", as_1_0),
 ("sample-course-en", "unticked, the AI judge added a medical page", judged),
 ("sample-howto-en", "version 2 edits a caption", caption)]
books = {ex["bookId"]: ex for ex in S["examples"]}
print("samples:", ", ".join(f'{k} {"INVALID" if list(v.iter_errors(b)) else "valid"}' for k, b in books.items()))
def run(book, f): b = copy.deepcopy(books[book]); f(b); return "fails" if list(v.iter_errors(b)) else "passes"
for want, rows in (("fails", must_fail), ("passes", must_pass)):
    for book in books:
        got = [(why, run(bk, f)) for bk, why, f in rows if bk == book]
        if got: print(f"{book}, each {want}: " + "; ".join(y if g == want else "BAD " + y for y, g in got))
EOF
```

**Output, run 2026-12-24** with `jsonschema` 4.26.0 (`Draft202012Validator`) on Python 3.10.6, a scratch venv installed
with the owner's yes, as `python -I` from this folder after `p4-02-book-schema.m2`. `check_schema` raised nothing:

```
samples: sample-course-en valid, sample-case-en valid, sample-howto-en valid, sample-picture-en valid, sample-course-hi valid, sample-picture-ur valid
sample-course-en, each fails: chapter 1 has 4 MCQs; no topic; tips present, not ordered; chapter intro holds a line feed; confirmed not sensitive, yet a page; a 1.1 chapter without its intro
sample-case-en, each fails: first case has 6 parts; medical topic, neither ticked nor confirmed; two medical wordings; ticked, no page; ticked, page says the AI judge added it; medical found, page has only legal
sample-howto-en, each fails: step 1 image has no caption; title ends in a line feed; title holds U+2028
sample-picture-en, each fails: a checklist in Let's talk and play; extras ordered, Let's talk and play null; MCQ answer 3 of 3 options
sample-course-hi, each fails: Hindi set right to left
sample-picture-ur, each fails: version 2 says the order made it
sample-course-en, each passes: back cover of 1 paragraph; a 1.0 document with no chapter intros; unticked, the AI judge added a medical page
sample-howto-en, each passes: version 2 edits a caption
```

**The samples.** The four Phase 3 theme samples in full (`design/book-themes/<type>/`); the `indian-languages` Hindi
chapter 1 and Urdu Part 1 (no extras; a version 2 swaps page 2's picture for a kept upload). The two course books are
1.1, with the theme's intros; the other four stay 1.0, valid under 1.1. C16: what this card wrote.
