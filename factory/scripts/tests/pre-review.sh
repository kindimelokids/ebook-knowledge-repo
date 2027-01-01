#!/usr/bin/env bash
# Regression tests for pre-review.sh (p0f-66): one passing and one failing case per check;
# p0f-67: the card's tests (t), the AC table it writes, and the review tier; p0f-67.f1: the money words and modules;
# p0f-69: the Self-review block from review-lessons.md, the warning when no mutant is listed, and the documents;
# p0f-69 round 1 M3, L4: the warning on a second --write, and for a diff under factory/scripts/.
# Runs the real script against a throwaway board and a throwaway app repo with its own
# bare origin; never touches this checkout, the real app repo or any remote.
# Usage: factory/scripts/tests/pre-review.sh      exit 0 = all passed

source "$(dirname "${BASH_SOURCE[0]}")/sandbox.sh"
unset FACTORY_APP_MAIN

make_card in-progress pr repo=ebook-app 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pr-app repo=ebook-app 'modules=[ebook-app/src/mod, ebook-app/test/mod]' </dev/null
make_card in-progress pr-none repo=ebook-app 'modules=[]' </dev/null
# (c): the failing tests may come from a test-writer card that is done and upstream
make_card done tw-done agent=test-writer repo=ebook-app </dev/null
make_card done impl-done agent=implementer repo=ebook-app </dev/null
make_card in-progress tw-open agent=test-writer repo=ebook-app </dev/null
for k in tw:tw-done impl:impl-done open:tw-open none:no-such-card both:impl-done,tw-done; do
  make_card in-progress "pr-${k%%:*}" repo=ebook-app "depends_on=[${k#*:}]" 'modules=[src/mod, test/mod, tests]' </dev/null
done
# p0f-67: the card's tests, its AC table, and the review tier
ACS='## Acceptance criteria

- [ ] AC1 — Given the words, then they show.
- [ ] AC2 (error) — Given none, then it refuses.
- [ ] AC3 — Given a phone, then no sideways scroll.

## Pre-flight

- [ ] Checked against the checklist on <date>, <n> items fixed.

## Review

- Round 1: pending'
printf '%s\n' "$ACS" | make_card in-progress pt repo=ebook-app 'title=Show the author name on the form' 'modules=[ebook-app/src/mod, ebook-app/test/mod, ebook-app/test/helpers/h.ts]'
printf '%s\n' "$ACS" | make_card review pt-review repo=ebook-app 'modules=[src/mod, test/mod]'
printf '%s\n' "$ACS" | make_card in-progress p6-f99-01-words repo=ebook-app 'modules=[src/mod, test/mod]'
make_card in-progress pt-bill repo=ebook-app 'title=Show a total' 'modules=[src/mod, test/mod, src/modules/billing]' </dev/null
make_card in-progress pt-del repo=ebook-app 'title=Delete a book from the library' 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pt-acct repo=ebook-app 'title=Keep the account name' 'modules=[src/mod, test/mod]' </dev/null
# round 1 High 1: the project's own words, and the modules that are always full, whatever the words
make_card in-progress pt-admin repo=ebook-app 'title=Only the admin opens the admin view: a visitor is sent to sign in, a user is refused' 'modules=[src/app/admin, src/app/api/admin, src/modules/admin]' </dev/null
make_card in-progress pt-erase repo=ebook-app "title=A user's erasure removes the stray files of their books" 'modules=[src/modules/library, src/modules/blob-store]' </dev/null
TITLES="Record a chargeback
GDPR: forget a user
Remove a user's books
Remove a user
A visitor is sent to sign in
Signin copy
Login copy
Show the Razorpay order id
Retry the webhook
Payout report
Invoice number on the receipt
Purge old drafts
Password rules text
Rotate the token
Keep the secret out of logs
Give the user a role
Permission text
Erasure note
Admin page heading"
LIGHT_TITLES="Remove the blank line under the heading
Show a design in the margin"
n=0; while IFS= read -r t; do n=$((n+1)); make_card in-progress "pt-w$n" repo=ebook-app "title=$t" 'modules=[src/mod, test/mod]' </dev/null; done <<EOF
$TITLES
EOF
n=0; while IFS= read -r t; do n=$((n+1)); make_card in-progress "pt-n$n" repo=ebook-app "title=$t" 'modules=[src/mod, test/mod]' </dev/null; done <<EOF
$LIGHT_TITLES
EOF
# p0f-67.f1: the money words, and the modules that hold money or deletion (xhigh, whatever the words)
make_card in-progress pf-09 repo=ebook-app "title=\"See the order's per-book price before paying, held while the order is unchanged\"" 'modules=[ebook-app/src/app/new, ebook-app/src/modules/languages/catalogue/f02, ebook-app/src/modules/orders]' </dev/null
make_card in-progress pf-10 repo=ebook-app 'title="Tick the sensitive box, or confirm the book is not sensitive, before paying for a topic judged so"' 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pf-plain repo=ebook-app 'title=Tidy the form' 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pf-orders repo=ebook-app 'title=Tidy the form' 'modules=[src/modules/orders]' </dev/null
make_card in-progress pf-new repo=ebook-app 'title=Tidy the form' 'modules=[ebook-app/src/app/new]' </dev/null
make_card in-progress pf-cat repo=ebook-app 'title=Tidy the form' 'modules=[src/mod, test/mod, src/modules/languages/catalogue/f02]' </dev/null
make_card in-progress pf-cat2 repo=ebook-app 'title=Tidy the form' 'modules=[src/mod, test/mod, src/modules/catalogue]' </dev/null
MONEY_WORDS="price prices priced pricing quote quotes quoted quoting paying unpaid buy buys buying bought credit credits credited charge charges charged amount amounts rupee rupees ₹"
# p0f-67.m7: the words the first list missed, with their stems (the card's list, then the module map and the app)
MONEY_WORDS_M7="buyer buyers payer payers prepaid repaid refundable debit debits debited checkout purchase purchases purchased purchasing balance balances spend spends spent spending dollar dollars paise currency currencies usd inr cost costs owed settle settles settled settling settlement settlements tax taxes subscription subscriptions cent cents fee fees wallet wallets mandate mandates mandated renewal renewals gst discount discounts discounted discounting"
MONEY_WORDS="$MONEY_WORDS $MONEY_WORDS_M7"
n=0; for w in $MONEY_WORDS; do n=$((n+1)); make_card in-progress "pf-t$n" repo=ebook-app "title=Show the $w on the form" 'modules=[src/mod, test/mod]' </dev/null; done
n=0; for w in $MONEY_WORDS; do n=$((n+1)); make_card in-progress "pf-m$n" repo=ebook-app 'title=Tidy the form' "modules=[src/mod, test/mod, src/modules/$w-x]" </dev/null; done
# titles near the words that are not about money stay light
NEAR_TITLES="List the phone chargers in the sample book
A priceless first line
Discharge advice in a medical book
Quotation marks in a Hindi chapter
Paymaster is a character name
Paragraph amounting rules
A balanced two-column layout
Costume names in a story
Taxonomy of birds
Currently selected chapter
Settlers in a history book
Spenser poem in the sample
Paisley pattern on the cover
Subscript digits in a formula
Centered title on the first page
Debt of gratitude in a dedication
Owedge is a made-up place
Feedback form on the last page
Coffee in the first story
Feet and inches in a recipe
Mandatory marker on the form
Renewable energy chapter
Walleye in the fishing book
Discountenance is a word in a poem
A gstreamer is a made-up tool"
n=0; while IFS= read -r t; do n=$((n+1)); make_card in-progress "pf-n$n" repo=ebook-app "title=$t" 'modules=[src/mod, test/mod]' </dev/null; done <<EOF2
$NEAR_TITLES
EOF2
# p0f-66.m1 AC1: a split-code chain (a closed root, its open fix card), and one whose root has no branch on origin
make_card done pc-root repo=ebook-app agent=implementer 'modules=[src/mod, src/other, test/mod]' </dev/null
make_card in-progress pc-root.f1-fix repo=ebook-app parent=pc-root 'modules=[src/mod, test/mod]' </dev/null
make_card done pc-gone repo=ebook-app agent=implementer 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pc-gone.f1-fix repo=ebook-app parent=pc-gone 'modules=[src/mod, test/mod]' </dev/null
# p0f-66.m1 AC3: a card that declares package.json, at the root or deeper
make_card in-progress pl repo=ebook-app 'modules=[ebook-app/package.json, src/mod, test/mod]' </dev/null
make_card in-progress pl-demo repo=ebook-app 'modules=[demo/package.json, src/mod, test/mod]' </dev/null
printf '%s\n' "$ACS" | make_card in-progress pc-root.f2-ac repo=ebook-app parent=pc-root 'modules=[src/mod, test/mod]'
make_card done pc-root2 repo=ebook-app agent=implementer 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pc-root2.f1-fix repo=ebook-app parent=pc-root2 'modules=[src/mod, test/mod]' </dev/null
make_card in-progress pc-root.f3-demo repo=ebook-app parent=pc-root 'modules=[demo]' </dev/null
build_sandbox

# --- the app: master on a bare origin, and one clone the cases work in ---------------
APPSRC="$TMP/appsrc"; APPGIT="$TMP/app.git"; W="$TMP/w"
mkdir -p "$APPSRC/src/mod" "$APPSRC/test/mod"
printf 'export const a = 1;\n// TODO p9-9 old\n' > "$APPSRC/src/mod/old.ts"
printf 'export const t = 1;\n' > "$APPSRC/test/mod/old.test.ts"
printf "export const u = new URL('./legacy', import.meta.url);\nexport const n = 1;\n" > "$APPSRC/src/mod/legacy.ts"
mkdir -p "$APPSRC/tests/f99" "$APPSRC/src/other"
printf 'x\n' > "$APPSRC/tests/PENDING"
printf 'it("f99", () => {});\n' > "$APPSRC/tests/f99/x.test.ts"
for f in n c; do printf 'export const %s1 = 1;\nexport const %s2 = 2;\nexport const %s3 = 3;\nexport const %s4 = 4;\nexport const %s5 = 5;\nexport const %s6 = 6;\nexport const %s7 = 7;\nexport const %s8 = 8;\n' $f $f $f $f $f $f $f $f > "$APPSRC/src/other/$f.ts"; done
printf 'export const m = 1;\nexport const m2 = 2;\nexport const m3 = 3;\nexport const m4 = 4;\n' > "$APPSRC/src/other/m.ts"
printf "export const u = new URL(\n  './legacy2',\n  import.meta.url);\nexport const n = 1;\n" > "$APPSRC/src/mod/legacy2.ts"
printf "export const u = new URL(\n  'https://x.example/',\n  import.meta.url);\n" > "$APPSRC/src/mod/legacy3.ts"
# p0f-67 (t): the card's tests. A test that reaches a declared module by its path is the card's;
# one that reaches only an undeclared module is not, even when it fails; a pending suite is skipped.
mkdir -p "$APPSRC/test/helpers" "$APPSRC/tests/f98"
printf "import { a } from '../src/mod/a.ts';\ntest('reach', () => {});\n" > "$APPSRC/test/reach.test.ts"
printf "import { m } from '../src/other/m.ts';\ntest('far', () => {}); // FAILME\n" > "$APPSRC/test/far.test.ts"
printf "import { modx } from '../src/modx/f.ts';\ntest('near', () => {});\n" > "$APPSRC/test/near.test.ts"
printf "export const h = 1;\n" > "$APPSRC/test/helpers/h.ts"
printf "import { h } from './helpers/h.ts';\ntest('helped', () => {});\n" > "$APPSRC/test/helped.test.ts"
printf "import { a } from '../../src/mod/a.ts';\ntest('pending', () => {}); // FAILME\n" > "$APPSRC/tests/f98/p.test.ts"
printf 'x\ntests/f98 p6-later\n' > "$APPSRC/tests/PENDING"
printf "test('AC1 — an older card on main', () => {});\n" > "$APPSRC/test/mod/main-ac.test.ts"
# round 1 High 3: a test reaches a module through a helper, its suite's support.ts, or the running app
printf "import { a } from '../../src/mod/a.ts';\nexport const x = a;\n" > "$APPSRC/test/helpers/mod-helper.ts"
printf "import { x } from './mod-helper.ts';\nexport const d = x;\n" > "$APPSRC/test/helpers/deep.ts"
printf "import { x } from './helpers/mod-helper.ts';\ntest('via', () => {});\n" > "$APPSRC/test/via-helper.test.ts"
printf "import { d } from './helpers/deep';\ntest('via deep', () => {});\n" > "$APPSRC/test/via-deep.test.ts"
mkdir -p "$APPSRC/tests/f97" "$APPSRC/tests/f96" "$APPSRC/src/app"
printf "import { a } from '../../src/mod/a.ts';\nexport const s = a;\n" > "$APPSRC/tests/f97/support.ts"
printf "import { s } from './support.ts';\ntest('suite', () => {});\n" > "$APPSRC/tests/f97/s.test.ts"
printf "import { m } from '../../src/other/m.ts';\nexport const s = m;\n" > "$APPSRC/tests/f96/support.ts"
printf "import { s } from './support.ts';\ntest('other suite', () => {});\n" > "$APPSRC/tests/f96/s.test.ts"
printf "export const startApp = () => 1;\n" > "$APPSRC/test/helpers/server.ts"
printf "import { startApp } from './helpers/server.ts';\ntest('the app', () => {});\n" > "$APPSRC/test/app.test.ts"
printf "export const next = new URL('../../node_modules/next/dist/bin/next', import.meta.url);\n" > "$APPSRC/test/helpers/boot.ts"
printf "import { next } from './helpers/boot.ts';\ntest('booted', () => {});\n" > "$APPSRC/test/boot.test.ts"
printf "export const Form = () => null;\n" > "$APPSRC/src/mod/form.tsx"
printf "export const page = 1;\n" > "$APPSRC/src/app/page.ts"
# p0f-67.m6: a test reaches a module through app source files, however deep
printf "import { a } from './mod/a.ts';\nexport const x = a;\n" > "$APPSRC/src/x.ts"
mkdir -p "$APPSRC/src/deep/inner"
printf "import { x } from '../../x';\nexport const z = x;\n" > "$APPSRC/src/deep/inner/z.ts"
printf "export { z } from './inner/z.ts';\n" > "$APPSRC/src/deep/index.ts"
printf "import { m } from './other/m.ts';\nexport const p = m;\n" > "$APPSRC/src/plain.ts"
printf "import { x } from '../src/x.ts';\ntest('through src', () => {});\n" > "$APPSRC/test/through-src.test.ts"
printf "import { z } from '../src/deep';\ntest('through deep src', () => {});\n" > "$APPSRC/test/through-deep.test.ts"
printf "import { p } from '../src/plain.ts';\ntest('through plain src', () => {});\n" > "$APPSRC/test/through-plain.test.ts"
# p0f-67.m6 round 1 L4: an import( call split across lines, and one with a comment before its path
printf "export const m = import(\n  './mod/a.ts'\n);\n" > "$APPSRC/src/dyn.ts"
printf "export const m = import(/* the module */ './mod/a.ts');\n" > "$APPSRC/src/dyn-comment.ts"
printf "import { m } from '../src/dyn.ts';\ntest('through a split import(', () => {});\n" > "$APPSRC/test/through-dyn.test.ts"
printf "import { m } from '../src/dyn-comment.ts';\ntest('through a commented import(', () => {});\n" > "$APPSRC/test/through-dyn-comment.test.ts"
{ git init -q -b master "$APPSRC" && git -C "$APPSRC" add -A && git -C "$APPSRC" commit -qm base \
  && git clone -q --bare "$APPSRC" "$APPGIT" && git clone -q "$APPGIT" "$W"; } || abort "app repo"

# branch <name>: a clean branch at origin/master
branch() { git -C "$W" checkout -q -f -B "$1" origin/master && git -C "$W" clean -qfd; }
# put <file> <text>: write a file in the worktree
put() { mkdir -p "$(dirname "$W/$1")"; printf '%s\n' "$2" > "$W/$1"; }
# commit <message>: commit everything in the worktree
commit() { git -C "$W" add -A && git -C "$W" commit -qm "$1"; }
pre() { local id="$1"; shift; run "$A" pre-review "$id" "${1:-$W}"; }

# good: tests first, then source, all under the card's modules
branch good
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"

echo "== a good branch =="
check "good: exits 0"                                  exits 0 "$A" pre-review pr "$W"
check "good: says OK"                                  says "OK pre-review pr"
for c in a b c d e; do check "good: check ($c) passes" says "PASS ($c)"; done
check "good: nothing is named as failing"              silent "FAIL"

echo "== (a) modules =="
branch a-out
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
put src/other/z.ts 'export const z = 1;'; commit "impl"
check "(a) a file outside the modules: exits 1"        exits 1 "$A" pre-review pr "$W"
check "(a) ... names the check"                        says "FAIL (a)"
check "(a) ... names the file"                         says "src/other/z.ts"
branch a-seg
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
put src/modx/f.ts 'export const f = 1;'; commit "impl"
check "(a) src/modx is not under src/mod: exits 1"     exits 1 "$A" pre-review pr "$W"
check "(a) ... names src/modx/f.ts"                    says "src/modx/f.ts"
branch a-deep
put test/mod/deep/a.test.ts 'it("a", () => {});'; commit "tests"
put src/mod/deep/er/a.ts 'export const a = 1;'; commit "impl"
check "(a) a path deep under a module passes"          exits 0 "$A" pre-review pr "$W"
branch a-deleted
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
git -C "$W" rm -q src/mod/old.ts && commit "delete"
check "(a) a deleted file under a module passes"       exits 0 "$A" pre-review pr "$W"
check "(a) modules written as ebook-app/<path> are read as <path>" exits 0 "$A" pre-review pr-app "$W"
branch a-moved
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
mkdir -p "$W/src/mod" && git -C "$W" mv src/other/m.ts src/mod/m.ts && commit "move a file in from outside the modules"
check "(a) a file moved in from outside a module: exits 1" exits 1 "$A" pre-review pr "$W"
check "(a) ... names the old path, so the rename is not hidden" says "FAIL (a) src/other/m.ts"
check "(a) a card with no modules fails every file"    exits 1 "$A" pre-review pr-none "$W"

echo "== (b) relative new URL with import.meta.url =="
branch b-single
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
put src/mod/b.ts "const m = new URL('../migrations', import.meta.url);"; commit "impl"
check "(b) new URL('../ with import.meta.url: exits 1" exits 1 "$A" pre-review pr "$W"
check "(b) ... names the check"                        says "FAIL (b)"
check "(b) ... names the file"                         says "src/mod/b.ts"
branch b-double
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
put src/mod/b.ts 'const m = new URL("./migrations", import.meta.url);'; commit "impl"
check "(b) new URL(\"./ with import.meta.url: exits 1" exits 1 "$A" pre-review pr "$W"
branch b-split
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf '%s\n' "const here = import.meta.url;" "const m = new URL('./migrations'," "  here);" > "$W/src/mod/b.ts"; commit "impl"
check "(b) the two on different lines: exits 1"        exits 1 "$A" pre-review pr "$W"
branch b-comment
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf '%s\n' "// Not new URL('./migrations', import.meta.url): a folder is no asset." \
  "const m = join(dirname(fileURLToPath(import.meta.url)), 'migrations');" > "$W/src/mod/b.ts"; commit "impl"
check "(b) only a comment names it: exits 0"           exits 0 "$A" pre-review pr "$W"
branch b-remote
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
put src/mod/b.ts "const u = new URL('https://x.example/a', import.meta.url);"; commit "impl"
check "(b) an absolute URL passes"                     exits 0 "$A" pre-review pr "$W"
branch b-legacy
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf "export const u = new URL('./legacy', import.meta.url);\nexport const n = 2;\n" > "$W/src/mod/legacy.ts"; commit "impl touches a file that already had it on main"
check "(b) a pattern already on main, not added: exits 0" exits 0 "$A" pre-review pr "$W"
branch b-nometa
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
put src/mod/b.ts "const u = new URL('./asset.png', base);"; commit "impl"
check "(b) a relative new URL without import.meta.url passes" exits 0 "$A" pre-review pr "$W"
branch b-multiline
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf '%s\n' "const m = new URL(" "  './migrations'," "  import.meta.url);" > "$W/src/mod/b.ts"; commit "impl"
check "(b) new URL( and the path on the next line: exits 1" exits 1 "$A" pre-review pr "$W"
check "(b) ... names the check and the file"           says "FAIL (b) src/mod/b.ts"
for form in "const m = new URL ('./x', import.meta.url);" 'const m = new URL(`./x`, import.meta.url);' \
  "/* x */ const m = new URL('./x', import.meta.url);" "const m = new URL('./x', import.meta.url); // ok" \
  "const m = new  URL(  \"../x\", import.meta.url);"; do
  branch b-form
  put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
  put src/mod/b.ts "$form"; commit "impl"
  check "(b) form: $form" exits 1 "$A" pre-review pr "$W"
done
branch b-block
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf '%s\n' "/*" " * new URL('./x', import.meta.url) is no good" " */" "const m = 1; // new URL('./x', import.meta.url)" "const n = import.meta.url;" > "$W/src/mod/b.ts"; commit "impl"
check "(b) only block and line comments name it: exits 0" exits 0 "$A" pre-review pr "$W"
branch b-legacy2
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf "export const u = new URL(\n  './legacy2',\n  import.meta.url);\nexport const n = 2;\n" > "$W/src/mod/legacy2.ts"; commit "impl touches an unrelated line"
check "(b) a split pattern already on main, not added: exits 0" exits 0 "$A" pre-review pr "$W"
branch b-spanned
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf "export const u = new URL(\n  './migrations',\n  import.meta.url);\n" > "$W/src/mod/legacy3.ts"; commit "impl changes only the path line"
check "(b) only the path line of a split new URL( is added: exits 1" exits 1 "$A" pre-review pr "$W"
check "(b) ... names the line it starts on"            says "FAIL (b) src/mod/legacy3.ts:1"
branch b-test
put test/mod/b.test.ts "const m = new URL('../migrations', import.meta.url);"; commit "tests"
put src/mod/b.ts 'export const b = 1;'; commit "impl"
check "(b) the pattern in a test file is not read"     exits 0 "$A" pre-review pr "$W"

echo "== (c) tests first =="
branch c-together
put test/mod/c.test.ts 'it("c", () => {});'; put src/mod/c.ts 'export const c = 1;'; commit "both"
check "(c) tests and source in one commit: exits 1"    exits 1 "$A" pre-review pr "$W"
check "(c) ... names the check"                        says "FAIL (c)"
branch c-after
put src/mod/c.ts 'export const c = 1;'; commit "impl"
put test/mod/c.test.ts 'it("c", () => {});'; commit "tests after"
check "(c) source before tests: exits 1"               exits 1 "$A" pre-review pr "$W"
check "(c) ... names the check"                        says "FAIL (c)"
branch c-spec
put test/mod/c.spec.ts 'it("c", () => {});'; commit "spec"
put src/mod/c.ts 'export const c = 1;'; commit "impl"
check "(c) a test-only commit first passes"            exits 0 "$A" pre-review pr "$W"
branch c-later
put src/mod/c.ts 'export const c = 1;'; commit "impl"
check "(c) source and no test commit at all: exits 1"  exits 1 "$A" pre-review pr "$W"
branch c-tests-only
put test/mod/c.test.ts 'it("c", () => {});'; commit "tests only"
check "(c) tests and no source passes"                 exits 0 "$A" pre-review pr "$W"

branch c-pending
put src/mod/c.ts 'export const c = 1;'; : > "$W/tests/PENDING"; commit "impl"
check "(c) no tests in the card, none from a test-writer: exits 1" exits 1 "$A" pre-review pr "$W"
branch c-hollow
: > "$W/tests/PENDING"; commit "empty PENDING"
put src/mod/c.ts 'export const c = 1;'; commit "impl"
run "$A" pre-review pr "$W" || true
check "(c) a commit that only empties tests/PENDING is not a test-first commit" says "FAIL (c)"
branch c-real-and-pending
put test/mod/c.test.ts 'it("c", () => {});'; : > "$W/tests/PENDING"; commit "a test and PENDING"
put src/mod/c.ts 'export const c = 1;'; commit "impl"
run "$A" pre-review pr "$W" || true
check "(c) a test plus PENDING in one commit counts"   says "PASS (c)"
branch c-twdep
put src/mod/c.ts 'export const c = 1;'; : > "$W/tests/PENDING"; commit "impl, tests already on main"
run "$A" pre-review pr-tw "$W" || true
check "(c) tests from a done test-writer dependency: passes" says "PASS (c)"
check "(c) ... and says where they came from"          says "tw-done"
run "$A" pre-review pr-both "$W" || true
check "(c) ... also among other dependencies"          says "PASS (c)"
for k in impl open none; do
  run "$A" pre-review "pr-$k" "$W" || true
  check "(c) dependency '$k' is no test-writer card that is done: FAIL" says "FAIL (c)"
done
for f in tests/f1/data.json docs/c.test.ts docs/c.spec.ts demo/test/c.ts x/__tests__/c.ts; do
  branch c-where
  put "$f" 'x'; commit "tests"
  put src/mod/c.ts 'export const c = 1;'; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "(c) $f counts as a test file"                 says "PASS (c)"
done
branch c-notest
put docs/c.md 'x'; commit "docs"
put src/mod/c.ts 'export const c = 1;'; commit "impl"
run "$A" pre-review pr "$W" || true
check "(c) a docs commit is not a test commit"         says "FAIL (c)"

echo "== (d) .only .skip TODO FIXME =="
for pat in "it.only('x', () => {});" "it.skip('x', () => {});" "describe.only('x', () => {});"; do
  branch d-t
  put test/mod/d.test.ts "$pat"; commit "tests"
  check "(d) '${pat%%(*}(' in test/: exits 1"          exits 1 "$A" pre-review pr "$W"
  check "(d) ... names the check, the path and the line" says "FAIL (d) added test/mod/d.test.ts:1:"
done
branch d-line
printf '%s\n' "it('a', () => {});" "it('b', () => {});" "it.only('c', () => {});" > "$W/test/mod/d.test.ts"; commit "tests"
run "$A" pre-review pr "$W" || true
check "(d) the line number is the line in the file"    says "FAIL (d) added test/mod/d.test.ts:3:"
branch d-hunk
printf '%s\n' "export const a = 1;" "// TODO p9-9 old" "export const b = 2;" "// FIXME later" > "$W/src/mod/old.ts"
printf '%s\n' "it('a', () => {});" "it('x', () => {});" "it('y', () => {});" "it.skip('z', () => {});" > "$W/test/mod/d.test.ts"; commit "tests and impl"
run "$A" pre-review pr "$W" || true
check "(d) a later hunk: the right file and line"      says "FAIL (d) added src/mod/old.ts:4:"
check "(d) ... and the test file in the same diff"     says "FAIL (d) added test/mod/d.test.ts:4:"
check "(d) ... the TODO already on main is not named"  silent "old.ts:2:"
branch d-tests-dir
put tests/f02/d.test.ts "it.only('x', () => {});"; commit "tests"
run "$A" pre-review pr "$W" || true
check "(d) .only( under tests/ is found"               says "FAIL (d) added tests/f02/d.test.ts:1:"
for form in "test('x', { skip: true }, () => {});" "test('x', { only: true }, () => {});" "test('x', { todo: true }, () => {});" \
  "test('x', {only:true}, () => {});" "it.todo('x');" "it.only.each([1])('x', () => {});" "describe.skip.each([1])('x', () => {});" \
  "it.only ('x', () => {});" "t.skip('later');"; do
  branch d-form
  put test/mod/d.test.ts "$form"; commit "tests"
  check "(d) form: $form"                               exits 1 "$A" pre-review pr "$W"
done
branch d-lonely
put test/mod/d.test.ts "export const lonely = { lonely: true, toskip: true };"; commit "tests"
check "(d) an option name that merely ends in only/skip passes" exits 0 "$A" pre-review pr "$W"
branch d-cond
put test/mod/d.test.ts "test('x', { skip: process.env.CI === undefined }, () => {});"; commit "tests"
check "(d) a skip that depends on a condition passes"  exits 0 "$A" pre-review pr "$W"
branch d-todo
put test/mod/d.test.ts 'it("d", () => {});'; commit "tests"
put src/mod/d.ts '// TODO later'; commit "impl"
check "(d) TODO in src/: exits 1"                      exits 1 "$A" pre-review pr "$W"
check "(d) ... names src/mod/d.ts"                     says "src/mod/d.ts"
branch d-fixme
put test/mod/d.test.ts 'it("d", () => {});'; commit "tests"
put src/mod/d.ts '// FIXME later'; commit "impl"
check "(d) FIXME in src/: exits 1"                     exits 1 "$A" pre-review pr "$W"
branch d-old
put test/mod/d.test.ts 'it("d", () => {});'; commit "tests"
put src/mod/old.ts 'export const a = 1;'; commit "impl removes the old TODO"
check "(d) a TODO removed, not added: exits 0"         exits 0 "$A" pre-review pr "$W"
branch d-untouched
put test/mod/d.test.ts 'it("d", () => {});'; commit "tests"
put src/mod/d.ts 'export const d = "skip";'; commit "impl"
check "(d) the word skip without .skip( passes"        exits 0 "$A" pre-review pr "$W"

echo "== (e) clean tree =="
branch e-modified
put test/mod/e.test.ts 'it("e", () => {});'; commit "tests"
put src/mod/e.ts 'export const e = 1;'; commit "impl"
put src/mod/e.ts 'export const e = 2;'
check "(e) an uncommitted change: exits 1"             exits 1 "$A" pre-review pr "$W"
check "(e) ... names the check"                        says "FAIL (e)"
check "(e) ... names the file"                         says "src/mod/e.ts"
git -C "$W" checkout -q -- src/mod/e.ts
put scratch.txt 'x'
check "(e) an untracked file: exits 1"                 exits 1 "$A" pre-review pr "$W"
rm "$W/scratch.txt"
check "(e) then clean again: exits 0"                  exits 0 "$A" pre-review pr "$W"

echo "== every failure is named =="
branch many
put src/other/z.ts "const m = new URL('../x', import.meta.url); // TODO"; commit "all at once"
put dirty.txt 'x'
check "several problems: exits 1"                      exits 1 "$A" pre-review pr "$W"
for c in a b c d e; do check "... names ($c)"          says "FAIL ($c)"; done
rm "$W/dirty.txt"

echo "== p0f-67 AC1 (t): only the card's tests run =="
# The runner stands for the app's test command: it logs each file it is given, and fails a
# file that says FAILME. --runner '<command>' gets the file's path appended.
printf '#!/bin/sh\necho "$1" >> "%s/ran"\n! grep -q FAILME "$1"\n' "$TMP" > "$TMP/runner"; chmod +x "$TMP/runner"
RUNNER="$TMP/runner"
ran() { [ -f "$TMP/ran" ] && grep -qx -- "$1" "$TMP/ran"; }
nothing_ran() { [ ! -s "$TMP/ran" ]; }
branch t-good
printf '%s\n' "test('AC1 — the words show', () => {});" "it('AC2 (error) refuses none', () => {});" \
  "it('AC12 is another criterion', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
rm -f "$TMP/ran"
check "AC1 without --tests: exits 0"                   exits 0 "$A" pre-review pt "$W"
check "AC1 ... lists the card's tests"                 says "TESTS (t)"
check "AC1 ... and runs none of them"                  nothing_ran
check "AC1 --tests: exits 0"                           exits 0 "$A" pre-review pt "$W" --tests --runner "$RUNNER"
check "AC1 ... a changed test file runs"               ran test/mod/new.test.ts
check "AC1 ... a test under a declared module runs"    ran test/mod/old.test.ts
check "AC1 ... a test that imports a declared module runs" ran test/reach.test.ts
check "AC1 ... a test that imports a declared helper runs" ran test/helped.test.ts
check "AC1 ... a test of an undeclared module does not, though it would fail" bash -c '! grep -qx test/far.test.ts "$1/ran"' _ "$TMP"
check "AC1 ... nor one whose module only starts with a declared name" bash -c '! grep -qx test/near.test.ts "$1/ran"' _ "$TMP"
check "AC1 ... nor a suite in tests/PENDING"           bash -c '! grep -q tests/f98 "$1/ran"' _ "$TMP"
check "AC1 ... which it names as skipped"              says "tests/f98/p.test.ts"
check "AC1 ... and says that each passed"              says "PASS (t) test/mod/new.test.ts"
check "AC1 ... a non-test file is never run"           bash -c '! grep -q helpers/h.ts "$1/ran"' _ "$TMP"
check "AC1 ... a test that reaches a declared module through a helper runs" ran test/via-helper.test.ts
check "AC1 ... through two helpers, imported without an extension" ran test/via-deep.test.ts
check "AC1 ... through its suite's support.ts"         ran tests/f97/s.test.ts
check "AC1 ... but not through another suite's support.ts" bash -c '! grep -qx tests/f96/s.test.ts "$1/ran"' _ "$TMP"
check "AC1 ... a test that starts the app reaches a module with a .tsx file" ran test/app.test.ts
check "AC1 ... also when its helper runs next itself"  ran test/boot.test.ts
reaching() { bash -c 'source "$1/factory/scripts/lib.sh"; app_tests_reaching "$2" HEAD "$3"' _ "$A" "$W" "$1"; }
check "AC1 the running app reaches every module under src/app" bash -c 'printf "%s\n" "$1" | grep -qx test/app.test.ts && printf "%s\n" "$1" | grep -qx test/boot.test.ts' _ "$(reaching src/app)"
check "AC1 ... but not a module of no .tsx file outside src/app" bash -c '! printf "%s\n" "$1" | grep -q -e app.test.ts -e boot.test.ts' _ "$(reaching src/other)"
check "AC1 ... where the other suite's support.ts does lead" bash -c 'printf "%s\n" "$1" | grep -qx tests/f96/s.test.ts' _ "$(reaching src/other)"
# p0f-67.m6 AC2: the reach follows relative imports through app source files, however deep
has() { printf '%s\n' "$1" | grep -qx -- "$2"; }
check "m6 AC2 a test reaches a module through a source file (test -> src/x.ts -> src/mod/a.ts)" has "$(reaching src/mod)" test/through-src.test.ts
check "m6 AC2 ... through three source files, an index.ts and paths without an extension" has "$(reaching src/mod)" test/through-deep.test.ts
check "m6 AC2 ... and a file module is reached the same way" has "$(reaching src/mod/a.ts)" test/through-deep.test.ts
check "m6 AC2 a test that imports only an unrelated source file is not" bash -c '! printf "%s\n" "$1" | grep -qx test/through-plain.test.ts' _ "$(reaching src/mod)"
check "m6 AC2 ... which reaches the module its source file imports" has "$(reaching src/other)" test/through-plain.test.ts
check "m6 L4 an import( whose path is on the next line is followed" has "$(reaching src/mod)" test/through-dyn.test.ts
check "m6 L4 an import( with a comment before its path is followed" has "$(reaching src/mod)" test/through-dyn-comment.test.ts
check "m6 AC2 ... and a source file is never listed as a test" bash -c '! printf "%s\n" "$1" | grep -q "^src/"' _ "$(reaching src/mod)"
check "m6 AC1 --tests runs a test that reaches a declared module through a source file" ran test/through-deep.test.ts
branch t-fail
printf '%s\n' "test('AC1 — the words show', () => {}); // FAILME" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
check "AC1 a failing test of the card: exits 1"        exits 1 "$A" pre-review pt "$W" --tests --runner "$RUNNER"
check "AC1 ... names it"                               says "FAIL (t) test/mod/new.test.ts"

echo "== p0f-67 AC2: the AC table is written from the run =="
branch t-good2
printf '%s\n' "test('AC1 — the words show', () => {});" "it('AC2 (error) refuses none', () => {});" \
  "it('AC12 is another criterion', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
TC="$(git -C "$W" rev-parse --short HEAD~1)"; HC="$(git -C "$W" rev-parse --short HEAD)"
run "$A" pre-review pt "$W" --tests --runner "$RUNNER" || true
check "AC2 the table's header"                         says "| AC | Evidence (file:line or command) | Met? |"
check "AC2 AC1: its test, file:line, passed, and the commit that added it" says "| AC1 | \`test/mod/new.test.ts:1\` AC1 — the words show (pass, $TC) | yes |"
check "AC2 AC2: found by its id, though more follows it" says "| AC2 | \`test/mod/new.test.ts:2\`"
check "AC2 AC12's test is not taken for AC1"           silent "| AC1 | \`test/mod/new.test.ts:3\`"
check "AC2 AC3: no test names it, so nothing is ticked" says "| AC3 | ? | ? |"
check "AC2 a test on main that names AC1 is no evidence of this card" silent "main-ac.test.ts:1"
check "AC2 the tests-first commits are named"          says "$TC"
check "AC2 the head commit is named"                   says "$HC"
branch t-own
printf '%s\n' "test('AC1 — the card\\'s words show', () => {});" "test('p6-f99-01 AC2: it refuses', () => {});" \
  "test('AC2 — another card in the same file', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
run "$A" pre-review p6-f99-01-words "$W" --tests --runner "$RUNNER" || true
check "AC2 a name with an escaped quote is read whole"  says "AC1 — the card's words show (pass,"
check "AC2 a name with the card's short id is evidence" says "\`test/mod/new.test.ts:2\` p6-f99-01 AC2: it refuses"
check "  ... and then only such names"                  silent "test/mod/new.test.ts:3"
branch t-fail2
printf '%s\n' "test('AC1 — the words show', () => {}); // FAILME" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
run "$A" pre-review pt "$W" --tests --runner "$RUNNER" || true
check "AC2 a failing test is never ticked"             says "(fail, "
check "  its row says no"                              bash -c 'grep -F "| AC1 |" "$1/out" | grep -q "| no |$"' _ "$TMP"
CARD="$A/$BOARD_REL/in-progress/pt.md"
branch t-good3
printf '%s\n' "test('AC1 — the words show', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
check "AC2 --write: exits 0"                           exits 0 "$A" pre-review pt "$W" --write --runner "$RUNNER"
check "AC2 ... the table is in the card's Pre-flight"  bash -c 'awk "/^## Pre-flight/{p=1;next} /^## /{p=0} p" "$1" | grep -qF "| AC1 | \`test/mod/new.test.ts:1\`"' _ "$CARD"
check "AC2 ... with the pre-review output"             bash -c 'awk "/^## Pre-flight/{p=1;next} /^## /{p=0} p" "$1" | grep -q "OK pre-review pt"' _ "$CARD"
check "AC2 ... and a handoff line"                     bash -c 'awk "/^## Handoff log/{p=1} p" "$1" | grep -q "pre-review at"' _ "$CARD"
check "AC2 ... the checklist line is left to the author" grep -q '^- \[ \] Checked against the checklist' "$CARD"
check "AC2 ... and nothing release.sh takes for a pre-flight" bash -c '! grep -q "^Pre-flight:" "$1"' _ "$CARD"
run "$A" pre-review pt "$W" --write --runner "$RUNNER" || true
check "AC2 a second --write replaces the block"        test "$(grep -c 'pre-review.sh: begin' "$CARD")" = 1
check "AC2 ... the card's other text is kept"          grep -q 'AC3 — Given a phone' "$CARD"
check "AC2 --write on a card in review/: exits 2"      exits 2 "$A" pre-review pt-review "$W" --write --runner "$RUNNER"
check "AC2 the board checkout is not committed by it"  test -n "$(git -C "$A" status --porcelain)"
git -C "$A" checkout -q -- "$BOARD_REL"

echo "== p0f-67 AC4: the review tier =="
branch r-small
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pt "$W" || true
check "AC4 a small diff off risky paths: light, medium" says "REVIEW light (effort medium)"
check "AC4 'author' in the title is not auth"          silent "REVIEW full"
branch r-big
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
seq 1 201 | sed 's/^/export const v/; s/$/ = 1;/' > "$W/src/mod/r.ts"; commit "impl"
run "$A" pre-review pt "$W" || true
check "AC4 201 source lines: full, high"               says "REVIEW full (effort high)"
check "  ... and says why"                             says "201 changed source lines"
branch r-200
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
seq 1 200 | sed 's/^/export const v/; s/$/ = 1;/' > "$W/src/mod/r.ts"; commit "impl"
run "$A" pre-review pt "$W" || true
check "AC4 200 source lines: still light"              says "REVIEW light"
branch r-tests
seq 1 900 | sed 's/^/it("t/; s/$/", () => {});/' > "$W/test/mod/r.test.ts"; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pt "$W" || true
check "AC4 test lines do not count: light"             says "REVIEW light"
for p in src/mod/pay.ts src/mod/refund/x.ts src/mod/delete-book.ts src/modules/billing/x.ts; do
  branch r-x; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
  put "$p" 'export const r = 1;'; commit "impl"
  run "$A" pre-review pt "$W" || true
  check "AC4 $p: full, xhigh"                          says "REVIEW full (effort xhigh)"
done
for p in src/mod/auth/x.ts src/mod/migrations/002-x.sql src/modules/accounts/x.ts src/mod/session.ts; do
  branch r-x; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
  put "$p" 'x'; commit "impl"
  run "$A" pre-review pt "$W" || true
  check "AC4 $p: full, high"                           says "REVIEW full (effort high)"
done
branch r-display
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/display.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pt "$W" || true
check "AC4 'display' is no payment path: light"        says "REVIEW light"
branch r-small
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pt-bill "$W" || true
check "AC4 a declared billing module: xhigh, whatever the diff" says "REVIEW full (effort xhigh)"
run "$A" pre-review pt-del "$W" || true
check "AC4 'Delete' in the title: xhigh"               says "REVIEW full (effort xhigh)"
run "$A" pre-review pt-acct "$W" || true
check "AC4 'account' in the title: full, high"         says "REVIEW full (effort high)"
# round 1 High 1: the project's words, and the modules that are always full
for p in src/adapters/razorpay/webhook.ts src/app/api/books/route.ts src/modules/blob-store/x.ts src/modules/library/library.ts \
         src/app/admin/page.tsx src/modules/admin/x.ts src/modules/payments/x.ts src/modules/auth/x.ts; do
  branch r-x; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
  put "$p" 'export const r = 1;'; commit "impl"
  run "$A" pre-review pt "$W" || true
  check "AC4 $p: full"                                 says "REVIEW full"
done
branch r-admin
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/admin/gate.ts 'export const gate = 1;'; commit "impl"
run "$A" pre-review pt-admin "$W" || true
check "AC4 the admin-gate card: full"                  says "REVIEW full"
branch r-erase
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/library/library.ts 'export const eraseStrayFiles = 1;'; commit "impl"
run "$A" pre-review pt-erase "$W" || true
check "AC4 the erasure card: full"                     says "REVIEW full"
branch r-small
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
n=0; while IFS= read -r t; do n=$((n+1))
  run "$A" pre-review "pt-w$n" "$W" || true
  check "AC4 the title '$t': full"                     says "REVIEW full"
done <<EOF
$TITLES
EOF
n=0; while IFS= read -r t; do n=$((n+1))
  run "$A" pre-review "pt-n$n" "$W" || true
  check "AC4 the title '$t': still light"              says "REVIEW light"
done <<EOF
$LIGHT_TITLES
EOF
check "AC4 the limit in the script is the one review-loop.md states" bash -c '
  n="$(sed -n "s/^LIGHT_MAX_LINES=\([0-9]*\).*/\1/p" "$1/scripts/pre-review.sh")"
  [ -n "$n" ] && grep -q "$n changed source lines" "$1/standards/review-loop.md" && grep -q "$n changed source lines" "$1/agents/reviewer-code.md"' _ "$FACTORY_DIR"
check "AC4 review-loop.md names the tiers"             bash -c 'grep -q "^## Review depth" "$1" && grep -q "light" "$1" && grep -q "xhigh" "$1"' _ "$FACTORY_DIR/standards/review-loop.md"

echo "== p0f-67.f1: the money words, and the modules that hold money or deletion =="
# AC1: the reviewer's p6-f02-09 case, a 5-line change to orders.ts and new/actions.ts
branch f1-09
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/orders/orders.ts 'export const price = 1;
export const held = 2;
export const unchanged = 3;'
put src/app/new/actions.ts 'export const show = 1;
export const hold = 2;'; commit "impl"
run "$A" pre-review pf-09 "$W" || true
check "f1 AC1 the p6-f02-09 case: full, xhigh"         says "REVIEW full (effort xhigh)"
run "$A" pre-review pf-10 "$W" || true
check "f1 AC1 a p6-f02-10 title ('before paying'): full, xhigh" says "REVIEW full (effort xhigh)"
# AC2: each money word, and each stem, in the title, in a changed path and in a module
branch r-small
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
n=0; for w in $MONEY_WORDS; do n=$((n+1))
  run "$A" pre-review "pf-t$n" "$W" || true
  check "f1 AC2 '$w' in the title: full, xhigh"        says "REVIEW full (effort xhigh)"
  run "$A" pre-review "pf-m$n" "$W" || true
  check "f1 AC2 '$w' in a module: full, xhigh"         says "REVIEW full (effort xhigh)"
done
for w in $MONEY_WORDS; do
  branch f1-p; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
  put "src/mod/$w-x.ts" 'export const r = 1;'; commit "impl"
  run "$A" pre-review pf-plain "$W" || true
  check "f1 AC2 '$w' in a changed path: full, xhigh"   says "REVIEW full (effort xhigh)"
done
# AC3 and AC4: the modules that hold money or deletion are full at xhigh, with a title of no listed word
branch f1-o; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/orders/orders.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pf-orders "$W" || true
check "f1 AC3 a one-line change in src/modules/orders: full, xhigh" says "REVIEW full (effort xhigh)"
branch f1-n; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/app/new/page.tsx 'export const r = 1;'; commit "impl"
run "$A" pre-review pf-new "$W" || true
check "f1 AC3 a one-line change in src/app/new: full, xhigh" says "REVIEW full (effort xhigh)"
for p in src/modules/orders/x.ts src/app/new/x.ts src/app/orders/x/page.tsx src/modules/catalog/index.ts \
         src/modules/ledger/x.ts src/modules/edits/x.ts src/modules/fixes/x.ts src/modules/account-closure/x.ts \
         src/modules/library/x.ts src/modules/blob-store/x.ts; do
  branch f1-x; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
  put "$p" 'export const r = 1;'; commit "impl"
  run "$A" pre-review pf-plain "$W" || true
  check "f1 AC3/AC4 $p, with a title of no listed word: full, xhigh" says "REVIEW full (effort xhigh)"
done
# AC4: near the words, not about money: light
branch r-small
put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/mod/r.ts 'export const r = 1;'; commit "impl"
n=0; while IFS= read -r t; do n=$((n+1))
  run "$A" pre-review "pf-n$n" "$W" || true
  check "f1 AC4 the title '$t': still light"           says "REVIEW light"
done <<EOF2
$NEAR_TITLES
EOF2
run "$A" pre-review pf-cat "$W" || true
check "f1 AC4 the languages catalogue is not the catalog module: light" says "REVIEW light"
run "$A" pre-review pf-cat2 "$W" || true
check "m7 AC2 src/modules/catalogue as a module (no languages/ above it): light" says "REVIEW light"
branch f1-c; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/languages/catalogue/f02/x.ts 'export const r = 1;'; put src/modules/generation/x.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pf-plain "$W" || true
check "f1 AC4 a change in the catalogue and generation: light" says "REVIEW light"
# p0f-67.m7 AC2: the boundary of catalog is the whole word, with no languages/ above it to rule the module out
branch m7-c; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/catalogue/x.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pf-plain "$W" || true
check "m7 AC2 src/modules/catalogue/x.ts as a changed path (no languages/ above it): light" says "REVIEW light"
branch m7-k; put test/mod/r.test.ts 'it("r", () => {});'; commit "tests"
put src/modules/catalog/x.ts 'export const r = 1;'; commit "impl"
run "$A" pre-review pf-plain "$W" || true
check "m7 AC2 ... while src/modules/catalog/x.ts is full, xhigh" says "REVIEW full (effort xhigh)"
# AC5: the documents name the list as it is now
for doc in standards/review-loop.md agents/reviewer-code.md; do
  check "f1 AC5 $doc names the money and deletion modules" bash -c 'd="$(awk "/^## Review depth/{p=1;next} /^## /{p=0} p" "$1")"
    for m in orders src/app/new src/app/orders catalog ledger edits fixes account-closure library blob-store price quote credits rupee; do
      printf "%s" "$d" | grep -q -- "$m" || { echo "missing: $m"; exit 1; }; done' _ "$FACTORY_DIR/$doc"
  check "f1 AC5 $doc stays at most 300 lines"            test "$(wc -l < "$FACTORY_DIR/$doc")" -le 300
done

echo "== p0f-66.m1 AC1: a split-code chain card reads its diff from the chain's tip =="
# The root's branch: its tests first, then source in and out of the fix card's modules.
branch pc-root
put test/mod/root.test.ts 'it("root", () => {});'; commit "root: tests first"
put src/mod/root.ts 'export const r = 1;'; put src/other/root-only.ts 'export const o = 1;'; commit "root: impl"
git -C "$W" push -q origin HEAD:refs/heads/card/pc-root || abort "push card/pc-root"
git -C "$W" fetch -q origin || abort "fetch"
# from-tip <name>: a clean branch at the chain's tip
from_tip() { git -C "$W" checkout -q -f -B "$1" origin/card/pc-root && git -C "$W" clean -qfd; }
from_tip fix-no-tests
put src/mod/fix.ts 'export const f = 1;'; commit "fix: impl, no tests of its own first"
run "$A" pre-review pc-root.f1-fix "$W" || true
check "m1 AC1 the diff is read from the chain's tip"   says "origin/card/pc-root...HEAD"
check "m1 AC1 (a) a file only the parent changed is not named" silent "FAIL (a)"
check "m1 AC1 (c) the parent's test-first commit does not count for the fix card" says "FAIL (c)"
check "m1 AC1 ... so it exits 1"                       exits 1 "$A" pre-review pc-root.f1-fix "$W"
from_tip fix-good
put test/mod/fix.test.ts 'it("fix", () => {});'; commit "fix: tests first"
put src/mod/fix.ts 'export const f = 1;'; commit "fix: impl"
check "m1 AC1 a fix card with its own tests first: exits 0" exits 0 "$A" pre-review pc-root.f1-fix "$W"
check "m1 AC1 ... and its (c) names its own test commit" says "PASS (c) a test-only commit ($(git -C "$W" rev-parse --short HEAD~1))"
branch m1-plain
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
run "$A" pre-review pr "$W" || true
check "m1 AC1 a card in no chain still reads from main" says "origin/master...HEAD"
check "m1 AC1 a chain whose tip cannot be found: exits 2" exits 2 "$A" pre-review pc-gone.f1-fix "$W"
check "m1 AC1 ... and says chain.sh --tip could not name it" says "chain.sh --tip pc-gone.f1-fix"
check "m1 r1 L2 ... with every line chain.sh wrote, the way out too" says "never deleted before the chain merges"
check "m1 AC1 implementer.md no longer excuses a FAIL caused by the parent" \
  bash -c '! grep -q "caused only by the parent" "$1"' _ "$FACTORY_DIR/agents/implementer.md"

echo "== p0f-66.m1 AC2: (b) reads past // and /* inside a string =="
for form in "const api = 'https://api.example/'; const m = new URL('./migrations', import.meta.url);" \
  'const api = "https://api.example/"; const m = new URL("./migrations", import.meta.url);' \
  'const api = `https://api.example/`; const m = new URL(`./migrations`, import.meta.url);' \
  "const g = '/*'; const m = new URL('./x', import.meta.url);"; do
  branch b-str
  put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
  put src/mod/b.ts "$form"; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "m1 AC2 form: $form" says "FAIL (b) src/mod/b.ts:1 "
done

echo "== p0f-66.m1 AC3: package.json declared covers its package-lock.json =="
branch lock
put test/mod/l.test.ts 'it("l", () => {});'; commit "tests"
put package.json '{"name":"x"}'; put package-lock.json '{"lockfileVersion":3}'; commit "a dependency"
check "m1 AC3 package.json declared: its lockfile passes (a)" exits 0 "$A" pre-review pl "$W"
run "$A" pre-review pr "$W" || true
check "m1 AC3 neither declared: both are named"        says "FAIL (a) package-lock.json"
check "  ... package.json too"                         says "FAIL (a) package.json"
branch lock-demo
put test/mod/l.test.ts 'it("l", () => {});'; commit "tests"
put demo/package.json '{"name":"d"}'; put demo/package-lock.json '{"lockfileVersion":3}'; commit "a demo dependency"
check "m1 AC3 demo/package.json declared: demo/package-lock.json passes" exits 0 "$A" pre-review pl-demo "$W"
run "$A" pre-review pl "$W" || true
check "m1 AC3 the root package.json does not cover demo/'s lockfile" says "FAIL (a) demo/package-lock.json"
branch lock-other
put test/mod/l.test.ts 'it("l", () => {});'; commit "tests"
put demo/package-lock.json '{"lockfileVersion":3}'; commit "a lockfile in another directory"
run "$A" pre-review pl-demo "$W" || true
check "m1 AC3 a lockfile needs the package.json of its own directory" silent "FAIL (a) demo/package-lock.json"
run "$A" pre-review pl "$W" || true
check "  ... and root package.json alone does not cover it" says "FAIL (a) demo/package-lock.json"

echo "== p0f-66.m1 AC4: (b) names every hit in a file =="
branch b-two
put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
printf '%s\n' "export const dir = new URL('./migrations', import.meta.url);" \
  "export const seed = new URL('./seed.json', import.meta.url);" "export const n = 1;" \
  "export const a = new URL('./a', import.meta.url), b = new URL('./b', import.meta.url);" > "$W/src/mod/b.ts"; commit "impl"
run "$A" pre-review pr "$W" || true
check "m1 AC4 the first hit is named"                  says "FAIL (b) src/mod/b.ts:1 "
check "m1 AC4 the second hit is named too"             says "FAIL (b) src/mod/b.ts:2 "
check "m1 AC4 a line with two hits is named once"      test "$(grep -c 'FAIL (b) src/mod/b.ts:4 ' "$TMP/out")" -eq 1
check "m1 AC4 three lines, three failures"             says "FAIL pre-review pr: 3 problem(s)"

echo "== p0f-66.m1 AC5: the worktree's index is left as it was =="
mtime() { stat -f %m "$1" 2>/dev/null || stat -c %Y "$1"; }
branch idx
put test/mod/i.test.ts 'it("i", () => {});'; commit "tests"
git -C "$W" status --porcelain >/dev/null; sleep 1
touch "$W/src/mod/old.ts"
before="$(mtime "$W/.git/index")"; sleep 1
run "$A" pre-review pr "$W" || true
check "m1 AC5 the run passes"                          says "OK pre-review pr"
check "m1 AC5 .git/index's mtime is unchanged after a run on a touched file" equal "$before" "$(mtime "$W/.git/index")"
run "$A" pre-review pr "$W" --tests --runner true || true
check "m1 AC5 ... also with --tests"                   equal "$before" "$(mtime "$W/.git/index")"
check "m1 AC5 the header no longer says it writes nothing at all" \
  bash -c '! grep -q "^# It fetches nothing, and writes nothing" "$1"' _ "$FACTORY_DIR/scripts/pre-review.sh"

echo "== p0f-66.m1 AC6: a non-ASCII name and a name with a space =="
for f in "src/mod/café.ts" "src/mod/my a.ts"; do
  branch odd-a
  put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
  put "$f" 'export const a = 1;'; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (a) $f under a module passes"          says "PASS (a)"
done
for f in "src/other/café.ts" "src/other/my a.ts"; do
  branch odd-a-out
  put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
  put "$f" 'export const a = 1;'; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (a) $f outside is named by its real name" says "FAIL (a) $f is not under"
done
for f in "src/mod/café.ts" "src/mod/my b.ts"; do
  branch odd-b
  put test/mod/b.test.ts 'it("b", () => {});'; commit "tests"
  put "$f" "const m = new URL('./migrations', import.meta.url);"; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (b) $f is read, by its real name"      says "FAIL (b) $f:1 "
done
for t in "test/mod/café.test.ts" "test/mod/my c.test.ts"; do
  branch odd-c
  put "$t" 'it("c", () => {});'; commit "tests"
  put src/mod/c.ts 'export const c = 1;'; commit "impl"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (c) $t first is a test-only commit"    says "PASS (c)"
done
for f in "src/mod/café.ts" "src/mod/my c.ts"; do
  branch odd-c-src
  put "$f" 'export const c = 1;'; commit "impl"
  put test/mod/c.test.ts 'it("c", () => {});'; commit "tests after"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (c) $f before the tests is source"     says "FAIL (c)"
done
for t in "test/mod/café.test.ts" "test/mod/my d.test.ts"; do
  branch odd-d
  put "$t" "it.only('x', () => {});"; commit "tests"
  run "$A" pre-review pr "$W" || true
  check "m1 AC6 (d) $t is named by its real name, then the line" says "FAIL (d) added $t:1: "
done

echo "== p0f-66.m1 round 1 L3: (t) runs a test whose path has a space as one file =="
branch odd-t
printf '%s\n' "test('AC1 — spaced', () => {});" > "$W/test/mod/my t.test.ts"; commit "tests"
rm -f "$TMP/ran"
run "$A" pre-review pt "$W" --tests --runner "$RUNNER" || true
check "m1 r1 L3 the spaced test file runs, whole"      ran "test/mod/my t.test.ts"
check "  ... and neither half of it does"              bash -c '! grep -qx -e "test/mod/my" -e "t.test.ts" "$1/ran"' _ "$TMP"
check "  ... it passes, by its name"                   says "PASS (t) test/mod/my t.test.ts"
check "  ... no half is named as failing"              silent "FAIL (t)"
check "  ... the block names it and its result"        says '`test/mod/my t.test.ts` pass'
check "  ... the AC table finds it as evidence"        says '| AC1 | `test/mod/my t.test.ts:1` AC1 — spaced (pass,'

echo "== p0f-69 AC4: the Self-review block, and the warning when no mutant is listed =="
LESSONS="$A/factory/standards/review-lessons.md"
CARD="$A/$BOARD_REL/in-progress/pt.md"
git -C "$A" checkout -q -- "$BOARD_REL"
classes()    { awk '/^## /{p=($0 ~ /^## The classes/); next} p && /^\| *[0-9]+ *\|/' "$LESSONS"; }
class_names() { classes | awk -F'|' '{gsub(/^ +| +$/, "", $3); print $3}'; }
preflight()  { awk '/^## Pre-flight/{p=1;next} /^## /{p=0} p' "$CARD"; }
selfreview() { preflight | awk '/^<!-- self-review: begin/{p=1;next} /^<!-- self-review: end/{p=0} p'; }
sr_lines()   { selfreview | grep -c '^- \[ \] ' || true; }
sr_ticked()  { selfreview | grep -c '^- \[[xX]\] ' || true; }
sr_blocks()  { grep -c '^<!-- self-review: begin' "$CARD" || true; }
# each line names its class, in the table's order, then its self-check
sr_order()   { [ "$(selfreview | grep '^- \[[ xX]\] ' | sed -E 's/^- \[[ xX]\] [0-9]+\. ([^:]*):.*/\1/')" = "$(class_names)" ]; }
sr_check1()  { local c; c="$(classes | sed -n 1p | awk -F'|' '{gsub(/^ +| +$/, "", $4); print $4}')"
               [ -n "$c" ] && selfreview | grep -F -- "$(class_names | sed -n 1p):" | grep -qF -- "$c"; }
tick_first() { awk '/^<!-- self-review: begin/{p=1} /^<!-- self-review: end/{p=0} p && !d && /^- \[ \] /{sub(/^- \[ \] /, "- [x] "); d=1} 1' "$CARD" > "$TMP/card" && cat "$TMP/card" > "$CARD"; }
add_to_preflight() { awk -v l="$1" '{print} /^## Pre-flight/{print ""; print l}' "$CARD" > "$TMP/card" && cat "$TMP/card" > "$CARD"; }
NCLASS="$(classes 2>/dev/null | wc -l | tr -d ' ')"
check "p0f-69 AC4 review-lessons.md has classes to write" test "$NCLASS" -ge 8
branch sr-code
printf '%s\n' "test('AC1 — the words show', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
check "p0f-69 AC4 --write, a code card, no mutant listed: still exits 0" exits 0 "$A" pre-review pt "$W" --write --runner "$RUNNER"
check "  ... it warns that the Pre-flight lists no mutant" says "WARN (m)"
check "  ... and the warning is not counted as a failure"   says "OK pre-review pt: all checks passed"
check "  ... a Self-review block is in the Pre-flight"  bash -c 'awk "/^## Pre-flight/{p=1;next} /^## /{p=0} p" "$1" | grep -q "^<!-- self-review: begin"' _ "$CARD"
check "  ... it is headed Self-review"                  bash -c 'awk "/^## Pre-flight/{p=1;next} /^## /{p=0} p" "$1" | grep -q "^Self-review"' _ "$CARD"
check "  ... one unticked line per class"               test "$(sr_lines)" = "$NCLASS"
check "  ... no line ticked"                            test "$(sr_ticked)" = 0
check "  ... each line names its class, in the table's order" sr_order
check "  ... with the class's self-check"               sr_check1
check "  ... the checklist line is still the author's"  grep -q '^- \[ \] Checked against the checklist' "$CARD"
tick_first
run "$A" pre-review pt "$W" --write --runner "$RUNNER" || true
check "p0f-69 AC4 a second --write: one Self-review block" test "$(sr_blocks)" = 1
check "p0f-69 r1 M3 a second --write, still no mutant listed: still warns (the block's own hint is no mutant)" says "WARN (m)"
check "  ... the line the author ticked stays ticked"   test "$(sr_ticked)" = 1
check "  ... and the others stay unticked"              test "$(sr_lines)" = "$((NCLASS - 1))"
add_to_preflight '- Mutant: `src/mod/a.ts:1` 1 to 2, killed by `test/mod/new.test.ts:1`'
check "p0f-69 AC4 a mutant listed in the Pre-flight: exits 0" exits 0 "$A" pre-review pt "$W" --write --runner "$RUNNER"
check "  ... and no warning"                            silent "WARN (m)"
git -C "$A" checkout -q -- "$BOARD_REL"
printf '%s\n' '- Mutant: `src/mod/a.ts:1` 1 to 2, killed by `test/mod/new.test.ts:1`' >> "$CARD"
cp "$CARD" "$TMP/card-before"
run "$A" pre-review pt "$W" || true
check "p0f-69 AC4 a mutant line outside the Pre-flight does not count: warns" says "WARN (m)"
check "p0f-69 AC4 without --write the card is not touched" cmp -s "$CARD" "$TMP/card-before"
git -C "$A" checkout -q -- "$BOARD_REL"
branch sr-tests-only
printf '%s\n' "test('AC1 — the words show', () => {});" > "$W/test/mod/new.test.ts"; commit "tests only"
run "$A" pre-review pt "$W" || true
check "p0f-69 AC4 a card that changes no src/ file (test-first): no warning" silent "WARN (m)"
branch sr-factory
put factory/scripts/x.sh 'echo x'; commit "a factory script"
run "$A" pre-review pt "$W" || true
check "p0f-69 r1 L4 a diff under factory/scripts/ with no mutant listed: warns" says "WARN (m)"
branch sr-factory-doc
put factory/standards/x.md 'x'; commit "a factory document"
run "$A" pre-review pt "$W" || true
check "p0f-69 r1 L4 ... a factory document alone: no warning" silent "WARN (m)"
branch sr-fail
put src/mod/a.ts 'export const a = 1;'; commit "implement, no tests first"
check "p0f-69 AC4 a failing check still exits 1 beside the warning" exits 1 "$A" pre-review pt "$W"
check "  ... and both are said"                         bash -c 'grep -qF "FAIL (c)" "$1" && grep -qF "WARN (m)" "$1"' _ "$TMP/out"
branch sr-code2
printf '%s\n' "test('AC1 — the words show', () => {});" > "$W/test/mod/new.test.ts"; commit "tests first"
put src/mod/a.ts 'export const a = 1;'; commit "implement"
mv "$LESSONS" "$TMP/lessons.md"
check "p0f-69 AC4 no review-lessons.md: --write still exits 0" exits 0 "$A" pre-review pt "$W" --write --runner "$RUNNER"
check "  ... says so"                                   says "WARN (s)"
check "  ... and writes no Self-review block"          test "$(sr_blocks)" = 0
mv "$TMP/lessons.md" "$LESSONS"
git -C "$A" checkout -q -- "$BOARD_REL"

echo "== p0f-69 AC1-AC3: the lessons file and the agents that use it =="
L="$FACTORY_DIR/standards/review-lessons.md"
# index_ok <file>: the INDEX's entries are the file's ## sections, in order, with their anchors
index_ok() { [ -f "$1" ] || return 1
  local idx secs
  idx="$(awk '/^## INDEX/{p=1;next} /^## /{p=0} p && /^[0-9]+\. \[/' "$1" | sed -E 's/^[0-9]+\. \[([^]]*)\]\(#([^)]*)\).*/\1|\2/')"
  secs="$(grep '^## ' "$1" | grep -v '^## INDEX' | sed 's/^## //' | while IFS= read -r h; do
    printf '%s|%s\n' "$h" "$(printf '%s' "$h" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9 -]//g; s/ /-/g')"; done)"
  [ -n "$idx" ] && [ "$idx" = "$secs" ]; }
# rows_ok <file>: every class row has a name, a self-check, an example card id and a number
rows_ok() { [ -f "$1" ] && awk -F'|' '/^## /{p=($0 ~ /^## The classes/); next}
  p && /^\| *[0-9]+ *\|/ { n++; for (i = 3; i <= 5; i++) { v = $i; gsub(/^ +| +$/, "", v); if (v == "") bad = 1 }
    ex = $5; c = $6; gsub(/ /, "", c); if (ex !~ /`[a-z0-9]+-[a-z0-9.-]+`/ || c !~ /^[0-9]+$/) bad = 1 }
  END { exit !(n >= 8 && !bad) }' "$1"; }
check "p0f-69 AC1 review-lessons.md exists"             test -f "$L"
check "p0f-69 AC1 ... at most 300 lines"                bash -c '[ "$(wc -l < "$1")" -le 300 ]' _ "$L"
check "p0f-69 AC1 ... its INDEX is exactly its sections, in order" index_ok "$L"
check "p0f-69 AC1 ... each class: a self-check, an example card id and a count" rows_ok "$L"
for w in 'mutant' 'what its name says' 'module map' "today's master" 'Typst' 'Devanagari' 'Count everything the card names'; do
  check "p0f-69 AC1 ... a class for: $w" bash -c 'awk "/^## /{p=(\$0 ~ /^## The classes/); next} p && /^\\| *[0-9]+ *\\|/" "$1" | grep -qiF -- "$2"' _ "$L" "$w"
done
check "p0f-69 AC1 ... it names the search its counts come from" bash -c 'grep -q "^## How the counts were made" "$1" && grep -qF "done/*.md" "$1"' _ "$L"
check "p0f-69 AC1 standards/INDEX.md lists it"          grep -q '(review-lessons.md)' "$FACTORY_DIR/standards/INDEX.md"
check "p0f-69 AC2 implementer.md: a self-review step that points to review-lessons.md" \
  bash -c 'grep -qi "self-review" "$1" && grep -q "review-lessons.md" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "  ... before the release to review/"             bash -c 'awk "/review-lessons.md/ && !s {s=NR} /[Rr]elease to .review\\// && !r {r=NR} END {exit !(s && r && s<r)}" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "  ... with self-run mutants, each listed with the test that killed it" \
  bash -c 'grep -qF -- "- Mutant:" "$1" && grep -qi "killed" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "p0f-69 AC3 reviewer-code.md: a Critical or High names its review-lessons class, or proposes one" \
  bash -c 'grep -q "review-lessons.md" "$1" && grep -qi "propose" "$1" && grep -qi "class" "$1"' _ "$FACTORY_DIR/agents/reviewer-code.md"
check "  ... the closer adds new classes and bumps the counts" \
  bash -c 'grep -i "closer" "$1" | grep -qi "count"' _ "$FACTORY_DIR/agents/reviewer-code.md"

check "p0f-69 r1 M1 one Lessons-line shape in both documents" \
  bash -c 'grep -qF "Lessons: <finding #> → class <n>; ..." "$1" && grep -qF "Lessons: <finding #> → class <n>; ..." "$2" && ! grep -q "Lessons: 1 High" "$1"' _ "$FACTORY_DIR/standards/review-lessons.md" "$FACTORY_DIR/agents/reviewer-code.md"

echo "== bad use =="
check "an unknown option: exits 2"                     exits 2 "$A" pre-review pr "$W" --nope
check "--runner with no command: exits 2"              exits 2 "$A" pre-review pr "$W" --tests --runner
check "  ... or an empty one: exits 2"                 exits 2 "$A" pre-review pr "$W" --tests --runner ''
check "no such card: exits 2"                          exits 2 "$A" pre-review no-such-card "$W"
check "not a git worktree: exits 2"                    exits 2 "$A" pre-review pr "$TMP"
check "one argument: exits 2"                          exits 2 "$A" pre-review pr

echo "== p0f-70: a chain card that merged origin/master leaves out what the merge brought =="
OLDM="$(git -C "$W" rev-parse origin/master)"
# master moves on: a test-only commit, then a source commit outside the fix card's modules, and a test outside them
git -C "$W" checkout -q -f -B mpush origin/master && git -C "$W" clean -qfd
put test/mod/mast-ac.test.ts 'it("AC1 — master test", () => {});'; put test/mast-far.test.ts 'it("far", () => {});'; commit "master: tests"
put src/other/mast.ts 'export const ms = 1; // TODO p9-9 master'; put src/other/mast-big.ts "$(seq -f 'export const b%g = 1;' 1 250)"; commit "master: src outside the modules"
git -C "$W" push -q origin HEAD:master || abort "push master"
merge_master() { git -C "$W" merge -q --no-edit origin/master || abort "merge master"; }
# AC1: own commits in the modules, then master merged
from_tip p70-good
put test/mod/own.test.ts 'it("own", () => {});'; commit "own: tests first"
put src/mod/own.ts 'export const o = 1;'; commit "own: impl"
merge_master
run "$A" pre-review pc-root.f1-fix "$W" || true
check "p0f-70 AC1 (a) names no file the master merge brought"        silent "src/other/mast.ts"
check "p0f-70 AC1 ... and passes (a)"                                says "PASS (a)"
check "p0f-70 r1 L3 a NOTE line says that master was merged"     says "NOTE origin/master was merged"
check "p0f-70 AC1 (d) reads no TODO that master's side added"        says "PASS (d)"
check "p0f-70 AC1 the review tier counts no source line master's side added" says "REVIEW light"
check "p0f-70 AC3 ... and no test file only master changed is the card's" bash -c '! grep -q "test/mast-far.test.ts" "$1"' _ "$TMP/out"
check "p0f-70 AC2 (c) passes on the card's own test commit"          says "PASS (c) a test-only commit ($(git -C "$W" rev-parse --short HEAD^2~0 >/dev/null 2>&1; git -C "$W" log --format=%h -1 --no-merges --grep='own: tests first'))"
check "p0f-70 AC1 ... and exits 0"                                   exits 0 "$A" pre-review pc-root.f1-fix "$W"
# AC1: a file the card's own commit put outside its modules is still flagged
from_tip p70-outside
put test/mod/own.test.ts 'it("own", () => {});'; commit "own: tests first"
put src/other/own.ts 'export const oo = 1;'; commit "own: impl outside the modules"
merge_master
run "$A" pre-review pc-root.f1-fix "$W" || true
check "p0f-70 AC1 a file the card's own commit put outside the modules is flagged" says "FAIL (a) src/other/own.ts"
check "p0f-70 AC1 ... and a master file is not"                      silent "src/other/mast.ts"
# AC2: the card's own first commit touches src/ with no test before it; master's test-only commit is merged
from_tip p70-srcfirst
put src/mod/own.ts 'export const o = 1;'; commit "own: impl first"
merge_master
put test/mod/own.test.ts 'it("own", () => {});'; commit "own: tests after"
run "$A" pre-review pc-root.f1-fix "$W" || true
check "p0f-70 AC2 (c) fails: master's test-only commit is not the card's" says "FAIL (c)"
check "p0f-70 AC2 ... and exits 1"                                   exits 1 "$A" pre-review pc-root.f1-fix "$W"
# AC3: --tests and the AC evidence
from_tip p70-ac
put test/mod/own-ac.test.ts 'it("AC1 — own test", () => {});'; commit "own: tests first"
put src/mod/own.ts 'export const o = 1;'; commit "own: impl"
merge_master
run "$A" pre-review pc-root.f2-ac "$W" --tests --runner true || true
check "p0f-70 AC3 the AC table names the card's own test"            says "test/mod/own-ac.test.ts:1"
check "p0f-70 AC3 ... and not master's test"                         silent "mast-ac.test.ts:1"
check "p0f-70 AC3 ... and the far test master changed is not run"    silent "PASS (t) test/mast-far.test.ts"
# round 1 High 1: with no own file under src/, test/ or tests/, or no own commit at all, every check and the verdict still print
from_tip p70-demo
put demo/readme.txt 'own, outside src and test'; commit "own: a file outside src/test/tests"
merge_master
run "$A" pre-review pc-root.f3-demo "$W" || true
for c in a b c d e; do check "p0f-70 r1 H1 own files all outside src/test/tests: ($c) is printed" says "PASS ($c)"; done
check "p0f-70 r1 H1 ... the review tier is printed"                  says "REVIEW light"
check "p0f-70 r1 H1 ... and the verdict"                             says "OK pre-review pc-root.f3-demo"
check "p0f-70 r1 H1 ... exits 0"                                     exits 0 "$A" pre-review pc-root.f3-demo "$W"
from_tip p70-nocommit
merge_master
run "$A" pre-review pc-root.f1-fix "$W" || true
for c in a b c d e; do check "p0f-70 r1 H1 merged master, no own commit: ($c) is printed" says "PASS ($c)"; done
check "p0f-70 r1 H1 ... the review tier is printed"                  says "REVIEW light"
check "p0f-70 r1 H1 ... and the verdict"                             says "OK pre-review pc-root.f1-fix"
check "p0f-70 r1 H1 ... exits 0"                                     exits 0 "$A" pre-review pc-root.f1-fix "$W"
# round 1 Medium 2: what the merge commit itself adds is the card's
from_tip p70-evil
put test/mod/own.test.ts 'it("own", () => {});'; commit "own: tests first"
git -C "$W" merge -q --no-commit --no-edit origin/master || abort "merge --no-commit"
put src/other/evil.ts 'export const e = 1; // TODO p9-9 added in the merge'
commit "merge origin/master, and a file added in it"
run "$A" pre-review pc-root.f1-fix "$W" || true
check "p0f-70 r1 M2 a file added in the merge commit is the card's: (a) flags it" says "FAIL (a) src/other/evil.ts"
check "p0f-70 r1 M2 ... and (d) reads its TODO"                      says "src/other/evil.ts:1"
check "p0f-70 r1 M2 ... and a master file is still not named"        silent "src/other/mast.ts"
check "p0f-70 r1 M2 ... exits 1"                                     exits 1 "$A" pre-review pc-root.f1-fix "$W"
# round 2 High 1: the chain parent (the tip) and master both changed a file the card never touched: the merge's result is a clean merge
git -C "$W" fetch -q origin
git -C "$W" checkout -q -f -B p70-root2 origin/master && git -C "$W" clean -qfd
sed -i '' 's/^export const n1 = 1;/export const n1 = 100;/; s/^export const c2 = 2;/export const c2 = 200;/' "$W/src/other/n.ts" "$W/src/other/c.ts"; commit "root2: changes n.ts line 1 and c.ts line 2"
git -C "$W" push -q origin HEAD:refs/heads/card/pc-root2 || abort "push card/pc-root2"
from_tip2() { git -C "$W" checkout -q -f -B "$1" origin/card/pc-root2 && git -C "$W" clean -qfd; }
git -C "$W" checkout -q -f -B mpush2 origin/master && git -C "$W" clean -qfd
sed -i '' 's/^export const n8 = 8;/export const n8 = 800;/' "$W/src/other/n.ts"; commit "master: n.ts line 8"
M_N="$(git -C "$W" rev-parse HEAD)"
sed -i '' 's/^export const c2 = 2;/export const c2 = 222;/' "$W/src/other/c.ts"; commit "master: c.ts line 2, against root2's"
M_C="$(git -C "$W" rev-parse HEAD)"
git -C "$W" push -q origin HEAD:master || abort "push master 2"
from_tip2 p70-both
git -C "$W" merge -q --no-edit "$M_N" || abort "merge M_N"
run "$A" pre-review pc-root2.f1-fix "$W" || true
check "p0f-70 r2 H1 a file the tip and master both changed, no own commit: (a) passes" says "PASS (a)"
check "p0f-70 r2 H1 ... and it is not named"                         silent "src/other/n.ts"
check "p0f-70 r2 H1 ... exits 0"                                     exits 0 "$A" pre-review pc-root2.f1-fix "$W"
from_tip2 p70-both-twice
put test/mod/own2.test.ts 'it("own2", () => {});'; commit "own: tests"
git -C "$W" merge -q --no-edit "$M_N" || abort "merge M_N"
put src/mod/own2.ts 'export const o2 = 1;'; commit "own: impl"
git -C "$W" merge -q --no-edit "$M_C" 2>/dev/null && abort "M_C was meant to conflict"
put src/other/c.ts "$(printf 'export const c1 = 1;\nexport const c2 = 2000;\nexport const c3 = 3;')"; commit "merge M_C, resolved by hand"
run "$A" pre-review pc-root2.f1-fix "$W" || true
check "p0f-70 r2 H1 a conflict resolved by hand is the card's: (a) flags it" says "FAIL (a) src/other/c.ts"
check "p0f-70 r2 H1 ... and the file master merged cleanly is not"   silent "src/other/n.ts"
from_tip2 p70-octopus
git -C "$W" checkout -q -f -B p70-other "$OLDM" && git -C "$W" clean -qfd
put test/mod/oct.test.ts 'it("oct", () => {});'; commit "other: a test"
git -C "$W" checkout -q -f p70-octopus
git -C "$W" merge -q --no-edit p70-other "$M_N" || abort "octopus"
check "p0f-70 r2 H1 the fixture is a real octopus: the merge has three parents" test "$(git -C "$W" rev-list --parents -n 1 HEAD | wc -w)" -eq 4
run "$A" pre-review pc-root2.f1-fix "$W" || true
check "p0f-70 r2 H1 an octopus with master not second pins no master file" silent "FAIL (a)"
check "p0f-70 r2 H1 ... and it names no master file"                 silent "src/other/n.ts"
# AC4: no change for a chain card that never merged master, and for a card in no chain
git -C "$W" fetch -q origin
from_tip p70-nomerge
put test/mod/own.test.ts 'it("own", () => {});'; commit "own: tests first"
put src/mod/own.ts 'export const o = 1;'; commit "own: impl"
run "$A" pre-review pc-root.f1-fix "$W" || true
check "p0f-70 AC4 a chain card that never merged master: (a) and (c) as before" bash -c 'grep -q "^PASS (a)" "$1" && grep -q "^PASS (c) a test-only commit" "$1" && ! grep -q "master" "$1"' _ "$TMP/out"
git -C "$W" checkout -q -f -B p70-plain "$OLDM" && git -C "$W" clean -qfd
put test/mod/a.test.ts 'it("a", () => {});'; commit "tests"
put src/mod/a2.ts 'export const a2 = 1;'; commit "impl"
merge_master
run "$A" pre-review pr "$W" || true
check "p0f-70 AC4 a card in no chain that merged master: read from main, (a) passes" bash -c 'grep -q "origin/master...HEAD" "$1" && grep -q "^PASS (a)" "$1"' _ "$TMP/out"

echo "== the files around it =="
check "the script reuses module_overlap"               grep -q 'module_overlap' "$FACTORY_DIR/scripts/pre-review.sh"
check "... and does not copy it"                       bash -c '! grep -q "^module_overlap()" "$1"' _ "$FACTORY_DIR/scripts/pre-review.sh"
check "implementer.md names the script"                grep -q 'pre-review.sh' "$FACTORY_DIR/agents/implementer.md"
check "implementer.md puts it before release.sh"       bash -c 'awk "/pre-review.sh/ {p=NR} /release.sh/ && !r {r=NR} END {exit !(p && r && p<=r)}" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "implementer.md says to paste it in Pre-flight"  grep -q 'Pre-flight' "$FACTORY_DIR/agents/implementer.md"
check "factory/INDEX.md lists pre-review.sh"           grep -q 'scripts/pre-review.sh' "$FACTORY_DIR/INDEX.md"
check "factory/INDEX.md lists its tests"               grep -q 'scripts/tests/pre-review.sh' "$FACTORY_DIR/INDEX.md"
# p0f-67 AC7: the documents describe the new flow
check "p0f-67 AC7 §Closing order closes with release.sh --merge" bash -c 'closing() { awk "/^## Closing order/{p=1;next} /^## /{p=0} p" "$1"; }; closing "$1" | grep -q "release.sh <id> done --merge"' _ "$FACTORY_DIR/standards/definition-of-done.md"
check "p0f-67 AC7 implementer.md: pre-review.sh --write, and no full suite of its own" \
  bash -c 'grep -q "pre-review.sh <card-id> <app-worktree> --write" "$1" && ! grep -q "Run the full suite, not just your tests" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "p0f-67 AC7 task-card.md: pre-review.sh --write fills the table" grep -q 'pre-review.sh <id> <app-worktree> --write' "$FACTORY_DIR/templates/task-card.md"
check "p0f-67 AC1 reviewer-code.md: the card's tests, not the full suite" \
  bash -c 'grep -q "pre-review.sh <id> <app-worktree> --tests" "$1" && ! grep -q "Run the full test suite" "$1"' _ "$FACTORY_DIR/agents/reviewer-code.md"
check "p0f-67 AC1 the implementation gate: the full suite runs at the merge, not locally" \
  bash -c '! grep -q "Full test suite passes locally" "$1" && grep -q "full suite passes on the merge" "$1"' _ "$FACTORY_DIR/standards/definition-of-done.md"

# round 1 High 3: the full suite runs in CI before review, and a merge that fails after a PASS is reviewed again
check "round 1 High 3 DoD: the branch's full-suite CI run passes before review" grep -q "the branch's full-suite CI run" "$FACTORY_DIR/standards/definition-of-done.md"
check "  ... a merge that fails after a PASS goes back to review as a new round" grep -q "back to review as a new round" "$FACTORY_DIR/standards/definition-of-done.md"
check "round 1 High 3 review-loop.md says the same"   bash -c 'grep -q "full-suite CI run" "$1" && grep -q "back to review as a new round" "$1"' _ "$FACTORY_DIR/standards/review-loop.md"
check "round 1 High 3 the implementer waits for it"    grep -q "full-suite CI run" "$FACTORY_DIR/agents/implementer.md"
check "round 1 High 3 the reviewer reads it"           grep -q "full-suite CI run" "$FACTORY_DIR/agents/reviewer-code.md"

finish
