#!/bin/bash
# p4-render-time-remeasured: the cause experiment. In a work folder measure.ts kept (its `keep` flag), makes two variants of the
# app's book.typ that change only what the element functions are given, not what they draw, and times each against the original:
#   base   the app's book.typ (7c6cd1d) as the adapter writes it
#   slim   every part but the contents is drawn with a theme dict (page, styles, colours, spacingMm, language) in place of the
#          whole RenderInput; the contents still gets the whole input
#   slim2  slim, and the contents gets the theme plus each chapter's id and extras headings only
# Each compile runs with --timings; trace.py reads the layout iterations from it. Each variant's PDF is compared with base's
# (`cmp`): the row's `identical` column says yes, and on a mismatch the row says no and the script exits 1 at once. Then
# `typst eval` (the overflow query) runs on base and slim2 (`identical` n/a).
#   TYPST=/path/to/typst FONTS=/path/to/fonts ./ablate.sh WORK RESULTS LABEL RUNS
set -euo pipefail
W=$1 RESULTS=$2 LABEL=$3 RUNS=${4:-1}
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$RESULTS"
python3 -I - "$W/book.typ" "$W" <<'EOF'
import sys
src, out = open(sys.argv[1]).read(), sys.argv[2]
old = "  for part in input.parts { (draw.at(part.kind))(input, part) }"
theme = "  let theme = (page: input.page, styles: input.styles, colours: input.colours, spacingMm: input.spacingMm, language: input.language)\n"
heads = ('  let heads = theme + (parts: input.parts.filter(p => p.kind == "chapter")'
         '.map(c => (kind: c.kind, id: c.id, extras: c.extras.map(e => (heading: e.heading)))))\n')
assert src.count(old) == 1, "book.typ's last loop changed"
variants = {
    "slim": theme + '  for part in input.parts { (draw.at(part.kind))(if part.kind == "contents" { input } else { theme }, part) }',
    "slim2": theme + heads + '  for part in input.parts { (draw.at(part.kind))(if part.kind == "contents" { heads } else { theme }, part) }',
}
main = open(out + "/main.typ").read()
for name, new in variants.items():
    open(f"{out}/book-{name}.typ", "w").write(src.replace(old, new))
    open(f"{out}/main-{name}.typ", "w").write(main.replace('"book.typ"', f'"book-{name}.typ"'))
EOF
cp "$W/main.typ" "$W/main-base.typ"
out="$RESULTS/ablate.csv"
[ -f "$out" ] || echo "label,variant,step,run,real_s,user_s,sys_s,max_rss_bytes,iterations,iteration_s,load_before,load_after,identical" > "$out"
flags=(--root "$W" --ignore-system-fonts --font-path "$FONTS")
time_it() { # variant step run cmd... : sets ROW, the run's row without its identity column
  local v=$1 s=$2 r=$3; shift 3
  local before after it
  before=$(sysctl -n vm.loadavg | awk '{print $2, $3, $4}')
  /usr/bin/time -l "$@" > /dev/null 2> "$W/time.txt"
  after=$(sysctl -n vm.loadavg | awk '{print $2, $3, $4}')
  it="," ; [ -f "$W/trace.json" ] && it=$(python3 -I "$HERE/trace.py" "$W/trace.json" x | python3 -c 'import json,sys;d=json.load(sys.stdin);print(str(d["iterations"])+","+"/".join(map(str,d["iteration_s"])))')
  rm -f "$W/trace.json"
  ROW="$LABEL,$v,$s,$r,$(awk '/real/{print $1","$3","$5}' "$W/time.txt"),$(awk '/maximum resident set size/{print $1}' "$W/time.txt"),$it,$before,$after"
}
for r in $(seq 1 "$RUNS"); do
  for v in base slim slim2; do
    time_it "$v" compile "$r" "$TYPST" compile "${flags[@]}" --timings "$W/trace.json" "$W/main-$v.typ" "$W/$v.pdf"
    if [ "$v" = base ]; then
      echo "$ROW,reference" >> "$out"
    elif cmp -s "$W/base.pdf" "$W/$v.pdf"; then
      echo "$ROW,yes" >> "$out"
    else
      echo "$ROW,no" >> "$out"
      echo "$LABEL run $r: $v.pdf differs from base.pdf; stopped" >&2
      exit 1
    fi
    sleep 2
  done
  for v in base slim2; do
    time_it "$v" eval "$r" "$TYPST" eval "${flags[@]}" --in "$W/main-$v.typ" 'query(<overflow>).map(m => m.value)'
    echo "$ROW,n/a" >> "$out"
    sleep 2
  done
done
grep "^$LABEL," "$out"
