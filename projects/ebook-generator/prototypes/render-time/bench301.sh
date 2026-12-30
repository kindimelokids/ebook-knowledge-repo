#!/bin/bash
# p4-render-time-remeasured: ADR 0003's 301-page measurement (E15), run again now, beside the app's render, on the same Mac.
# The method is the render-engine prototype's q4_300.sh (app ead176a) unchanged, except that the pictures are made by
# bench-images.ts (sharp) instead of the bench's Chrome canvas, and each run also records the load average.
#   KR=/path/to/knowledge-repo APP=/path/to/ebook-app-copy TYPST=/path/to/typst ./bench301.sh BENCH_COPY WORK RESULTS RUNS
# BENCH_COPY is a scratch copy of prototypes/renderer-bench at app ab859de. Only model.py's LANGS line is changed (26 en, 6 hi,
# 6 ur chapters, as E15). A second set of runs adds the app's flags: --ignore-system-fonts --font-path FONTS (FONTS optional).
set -euo pipefail
B=$1 WORK=$2 RESULTS=$3 RUNS=${4:-3}
HERE=$(cd "$(dirname "$0")" && pwd)
EN=26 HI=6 UR=6 N=38
mkdir -p "$WORK" "$RESULTS"
sed -i '' "s/^LANGS = .*/LANGS = [\"en\"] * $EN + [\"hi\"] * $HI + [\"ur\"] * $UR/" "$B/model.py"
node "$HERE/bench-images.ts" "$APP" "$WORK/img" "$N" $((N * 4))
(cd "$B" && python3 model.py "$WORK" > /dev/null)
cp "$B/book.typ" "$WORK/book.typ"
out="$RESULTS/bench301_runs.csv"
[ -f "$out" ] || echo "run,flags,pages,real_s,user_s,sys_s,max_rss_bytes,pdf_bytes,load_before,load_after" > "$out"
for i in $(seq 1 "$RUNS"); do
  for flags in system ${FONTS:+theme-fonts}; do
    extra=()
    [ "$flags" = theme-fonts ] && extra=(--ignore-system-fonts --font-path "$FONTS")
    rm -f "$WORK/out.pdf"
    before=$(sysctl -n vm.loadavg | awk '{print $2, $3, $4}')
    /usr/bin/time -l "$TYPST" compile ${extra[@]+"${extra[@]}"} "$WORK/book.typ" "$WORK/out.pdf" 2> "$WORK/time$i.txt"
    after=$(sysctl -n vm.loadavg | awk '{print $2, $3, $4}')
    real=$(awk '/real/{print $1}' "$WORK/time$i.txt"); user=$(awk '/real/{print $3}' "$WORK/time$i.txt")
    sys=$(awk '/real/{print $5}' "$WORK/time$i.txt")
    rss=$(awk '/maximum resident set size/{print $1}' "$WORK/time$i.txt")
    pages=$(python3 -c "import re,sys;d=open(sys.argv[1],'rb').read();print(len(re.findall(rb'/Type\s*/Page[^s]',d)))" "$WORK/out.pdf")
    echo "$i,$flags,$pages,$real,$user,$sys,$rss,$(stat -f %z "$WORK/out.pdf"),$before,$after" >> "$out"
    sleep 2
  done
done
cat "$out"
