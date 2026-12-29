#!/usr/bin/env bash
# Regression tests for pre-review.sh (p0f-66): one passing and one failing case per check.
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
printf 'export const m = 1;\nexport const m2 = 2;\nexport const m3 = 3;\nexport const m4 = 4;\n' > "$APPSRC/src/other/m.ts"
printf "export const u = new URL(\n  './legacy2',\n  import.meta.url);\nexport const n = 1;\n" > "$APPSRC/src/mod/legacy2.ts"
printf "export const u = new URL(\n  'https://x.example/',\n  import.meta.url);\n" > "$APPSRC/src/mod/legacy3.ts"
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

echo "== bad use =="
check "no such card: exits 2"                          exits 2 "$A" pre-review no-such-card "$W"
check "not a git worktree: exits 2"                    exits 2 "$A" pre-review pr "$TMP"
check "one argument: exits 2"                          exits 2 "$A" pre-review pr

echo "== the files around it =="
check "the script reuses module_overlap"               grep -q 'module_overlap' "$FACTORY_DIR/scripts/pre-review.sh"
check "... and does not copy it"                       bash -c '! grep -q "^module_overlap()" "$1"' _ "$FACTORY_DIR/scripts/pre-review.sh"
check "implementer.md names the script"                grep -q 'pre-review.sh' "$FACTORY_DIR/agents/implementer.md"
check "implementer.md puts it before release.sh"       bash -c 'awk "/pre-review.sh/ {p=NR} /release.sh/ && !r {r=NR} END {exit !(p && r && p<=r)}" "$1"' _ "$FACTORY_DIR/agents/implementer.md"
check "implementer.md says to paste it in Pre-flight"  grep -q 'Pre-flight' "$FACTORY_DIR/agents/implementer.md"
check "factory/INDEX.md lists pre-review.sh"           grep -q 'scripts/pre-review.sh' "$FACTORY_DIR/INDEX.md"
check "factory/INDEX.md lists its tests"               grep -q 'scripts/tests/pre-review.sh' "$FACTORY_DIR/INDEX.md"

finish
