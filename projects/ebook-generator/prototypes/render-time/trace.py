"""p4-render-time-remeasured: reads a `typst compile --timings` trace (Chrome trace JSON) and prints, as one JSON line,
how many layout iterations the compile ran, each iteration's wall time, the time outside them (parse, script evaluation, PDF export), the script evaluation alone,
and the count of a few span kinds per iteration (the `layout(...)` callbacks, `context` blocks, page runs).

usage: python3 trace.py TRACE.json LABEL
"""
import collections
import json
import sys

path, label = sys.argv[1], sys.argv[2]
events = json.load(open(path))
stack = collections.defaultdict(list)
spans = collections.defaultdict(list)  # name -> [(start, end)]
for e in events:
    key = (e.get("tid"), e["name"])
    if e["ph"] == "B":
        stack[key].append(e["ts"])
    elif e["ph"] == "E":
        start = stack[key].pop()
        spans[e["name"]].append((start, e["ts"]))
    elif e["ph"] == "X":
        spans[e["name"]].append((e["ts"], e["ts"] + e.get("dur", 0)))

us = 1e6
iterations = sorted(spans["layout document"])
total = sum(end - start for start, end in spans["compile once"]) or max(end for s in spans.values() for _, end in s)


def count_in(name, window):
    a, b = window
    return sum(1 for s, _ in spans[name] if a <= s <= b)


out = {
    "label": label,
    "compile_s": round(total / us, 2),
    "iterations": len(iterations),
    "iteration_s": [round((b - a) / us, 2) for a, b in iterations],
    "outside_layout_s": round((total - sum(b - a for a, b in iterations)) / us, 2),
    "eval_s": round(sum(b - a for a, b in spans.get("eval", [])) / us, 2),
    "per_iteration": [
        {k: count_in(k, w) for k in ("layout", "context", "page run", "link", "realize")} for w in iterations
    ],
}
print(json.dumps(out))
