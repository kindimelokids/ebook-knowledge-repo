#!/usr/bin/env python3
"""p4-premium-attempt-time-measured: adds up attempt-runs.csv / attempt-events.csv and the real adapters' per-call times.

    python3 attempt-summary.py [DIR] > attempt-summary.md        # DIR holds attempt-runs.csv and attempt-events.csv; default: this folder

When DIR also holds parallel-runs.csv (p6-f03-10-attempt-makes-book.m3-parallel-writes: the attempt writing and drawing several at a
time, its fake adapters waiting calls.csv's per-call times), a last section adds those runs up the same way.

No measurement is made here. Every figure is a column of the two csv files, a figure of ../ai-cost/calls.csv (stage `premium-en`,
book `course-workbook-premium-en`, the one measured English Premium Course book), or the spec's 30 minutes, and the arithmetic is
printed beside it. A real adapter's time is a call count of the fake run times a per-call time from calls.csv; a real picture's time
has no committed measurement, so it is a break-even, not a figure.
"""
import csv
import statistics
import sys
from collections import defaultdict
from pathlib import Path

here = Path(__file__).resolve().parent
d = Path(sys.argv[1]) if len(sys.argv) > 1 else here
runs = list(csv.DictReader(open(d / 'attempt-runs.csv')))
events = list(csv.DictReader(open(d / 'attempt-events.csv')))
calls = [r for r in csv.DictReader(open(here.parent / 'ai-cost' / 'calls.csv')) if r['book'] == 'course-workbook-premium-en']

N2_S = 30 * 60
f = lambda r, k: float(r[k])
m = lambda s: f'{s / 60:.1f}'  # seconds -> minutes, one decimal

# ---- per-call times of the real text AI, English Premium Course book (calls.csv: DeepSeek, 2026-12-28, thinking off)
by = defaultdict(list)
for r in calls:
    by[r['step']].append(float(r['seconds']))
units = {r['unit'] for r in calls if r['step'] == 'write'}
OUT_S = statistics.mean(by['outline'])
WRITE_S = statistics.mean(by['write'])
JUDGE_S = statistics.mean(by['judge'])
PER_PART = len(by['write']) / len(units)  # write calls per chapter, retries for length and format included

print('## Real text AI, per call (`../ai-cost/calls.csv`, book course-workbook-premium-en, measured 2026-12-28)\n')
print('| Step | Calls | Mean s | Max s | Sum s |\n|---|---|---|---|---|')
for s in ('outline', 'write', 'judge'):
    v = by[s]
    print(f'| {s} | {len(v)} | {statistics.mean(v):.2f} | {max(v):.1f} | {sum(v):.1f} |')
print(f'\nWrite calls per chapter: {len(by["write"])} calls / {len(units)} chapters = {PER_PART:.2f} (retries for length and format included).\n')

# ---- the runs
print('## Whole attempts, fake adapters (`attempt-runs.csv`; seconds; one row per attempt)\n')
print('| Case | Run | Renders | Pages per render | Render s per render | Load 1-min before / after | Total | Outline | Chapters (first write) | Pictures | Renders | Rewrites | Checks | Save + other | Outcome |')
print('|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|')
import re
def load(u):
    return re.search(r'load averages?: ([\d.]+)', u).group(1)
for r in runs:
    ok = 'ok' if r['outcome'] == 'succeeded' else r['outcome'][:60]
    checks = f(r, 'free_checks_s') + f(r, 'judge_s')
    print(f"| {r['case']} | {r['run']} | {r['renders']} | {r['render_pages'].replace(';', ', ')} | {r['render_s'].replace(';', ', ')} | {load(r['uptime_before'])} / {load(r['uptime_after'])} | {r['total_s']} | {r['outline_s']} | {f(r, 'chapters_first_write_s') + f(r, 'back_cover_s'):.3f} | {r['pictures_s']} | {r['render_sum_s']} | {r['rewrite_s']} | {checks:.3f} | {r['save_and_other_s']} | {ok} |")

print('\nPer case (the attempts of one case are the same book: the fake writer is deterministic, so the pages per render repeat and only the times differ):\n')
print('| Case | Attempts | Renders | Pages per render | Total s: min - max | Total min | Mean s per render | Load 1-min range (before and after) | Outcome |')
print('|---|---|---|---|---|---|---|---|---|')
cases = []
for r in runs:
    if r['case'] not in cases:
        cases.append(r['case'])
for c in cases:
    rs = [r for r in runs if r['case'] == c]
    tot = [f(r, 'total_s') for r in rs]
    rend = [float(x) for r in rs for x in r['render_s'].split(';')]
    loads = [float(load(r[k])) for r in rs for k in ('uptime_before', 'uptime_after')]
    out = 'ok' if all(r['outcome'] == 'succeeded' for r in rs) else 'ended on the check (chapter 0 had no regeneration left)'
    print(f"| {c} | {len(rs)} | {rs[0]['renders']} | {rs[0]['render_pages'].replace(';', ', ')} | {min(tot):.1f} - {max(tot):.1f} | {m(min(tot))} - {m(max(tot))} | {statistics.mean(rend):.1f} | {min(loads):.1f} - {max(loads):.1f} | {out} |")
print('\nFull `uptime` line before and after each attempt, and the 1-minute load at the start of every call, are in `attempt-runs.csv` and `attempt-events.csv`.\n')

# ---- the renders
ok = [r for r in runs if r['outcome'] == 'succeeded']
all_renders = [float(x) for r in runs for x in r['render_s'].split(';')]
pages300 = [(float(x), int(p)) for r in runs for x, p in zip(r['render_s'].split(';'), r['render_pages'].split(';')) if 300 <= int(p) <= 302]
print('## Renders (every render of every attempt, `attempt-runs.csv` `render_s`)\n')
print(f'- {len(all_renders)} renders in {len(runs)} attempts: mean {statistics.mean(all_renders):.1f} s, median {statistics.median(all_renders):.1f} s, min {min(all_renders):.1f} s, max {max(all_renders):.1f} s.')
if pages300:
    xs = [x for x, _ in pages300]
    print(f'- Of them, the {len(xs)} that landed on 300 to 302 pages (the book that is kept): mean {statistics.mean(xs):.1f} s, max {max(xs):.1f} s.')
R_MEAN, R_MAX = statistics.mean(all_renders), max(all_renders)
print(f'- Before the speed fix, a 302-page render took 106.4 s (mean of four) and 130.9 s (highest): `README.md` §Does a Premium book fit N2? The mean here is {106.4 / R_MEAN:.1f}x lower.\n')

# render time by the load average at the render's start (attempt-events.csv `load1`)
print('Render time by the 1-minute load at its start (`attempt-events.csv`, kind `render`):\n')
print('| Load 1-min | Renders | Mean s | Max s |\n|---|---|---|---|')
rl = [(float(e['load1']), float(e['dur_s'])) for e in events if e['kind'] == 'render']
for lo, hi in ((0, 8), (8, 14), (14, 20), (20, 99)):
    v = [x for l, x in rl if lo <= l < hi]
    if v:
        print(f'| {lo} to {hi} | {len(v)} | {statistics.mean(v):.1f} | {max(v):.1f} |')
print()
print('Render alone at the fit loop\'s counts (the table of `README.md` §Does a Premium book fit N2? again, on the faster render):\n')
print(f'| Renders | At the mean {R_MEAN:.1f} s | At the highest {R_MAX:.1f} s | Share of 30 min |\n|---|---|---|---|')
for k in (1, 6, 12, 18, 24):
    print(f'| {k} | {k} x {R_MEAN:.1f} = {k * R_MEAN:.0f} s = {m(k * R_MEAN)} min | {k} x {R_MAX:.1f} = {k * R_MAX:.0f} s = {m(k * R_MAX)} min | {100 * k * R_MEAN / N2_S:.0f}% - {100 * k * R_MAX / N2_S:.0f}% |')
print()

# ---- the real adapters
print('## The same attempts with the real text AI added, pictures apart\n')
print(f'`app` = total - the fake adapters\' own time (`text_adapter_s`, `judge_adapter_s`, `image_adapter_s`): the app\'s code, the database steps, Typst, the free checks and the save.')
print(f'`text` = outline {OUT_S:.1f} s + writes x {PER_PART:.2f} calls x {WRITE_S:.1f} s (first writes and back cover, then every rewrite after a render). `judge` = judge calls x {JUDGE_S:.2f} s.')
print('`no pictures` = app + text + judge. `p max` = the seconds a picture may take, 46 made one after another, for the attempt to end within 30 minutes: (1800 - no pictures) / 46.\n')
print('| Case | Run | Renders | Writes (first + rewrites) | Judge calls | app s | text s | judge s | no pictures s (min) | p max s |')
print('|---|---|---|---|---|---|---|---|---|---|')
ev = defaultdict(list)
for e in events:
    ev[(e['case'], e['run'])].append(e)
rows = []
for r in runs:
    es = ev[(r['case'], r['run'])]
    first_render = min((float(e['start_s']) for e in es if e['kind'] == 'render'), default=1e9)
    writes = [e for e in es if e['kind'] in ('write', 'back-cover')]
    n_first = sum(1 for e in writes if float(e['start_s']) < first_render)
    n_later = len(writes) - n_first
    app = f(r, 'total_s') - f(r, 'text_adapter_s') - f(r, 'judge_adapter_s') - f(r, 'image_adapter_s')
    text = OUT_S + len(writes) * PER_PART * WRITE_S
    judge = int(r['judge_adapter_calls']) * JUDGE_S
    nop = app + text + judge
    pmax = (N2_S - nop) / int(r['pictures'])
    rows.append((r, n_first, n_later, app, text, judge, nop, pmax))
    print(f"| {r['case']} | {r['run']} | {r['renders']} | {n_first} + {n_later} | {r['judge_adapter_calls']} | {app:.1f} | {text:.0f} | {judge:.0f} | {nop:.0f} ({m(nop)}) | {pmax:.1f} |")

print('\n## Pictures, one after another (`attempt.ts`: `for (const place of placed) await makePicture(place)`)\n')
print('| Per picture | 46 pictures | Source |\n|---|---|---|')
img = [f(r, 'image_adapter_s') / int(r['image_adapter_calls']) for r in runs if int(r['image_adapter_calls'])]
print(f'| {statistics.mean(img):.2f} s | {m(46 * statistics.mean(img))} min | the placeholder adapter drawing here, mean of `image_adapter_s` / `image_adapter_calls`, load as in the table: measured, but it is a fake |')
print('| 1.03 s | 0.8 min | ADR 0005 E22, `p4-04`\'s placeholder method: measured, a fake |')
print('| 120 s | 92.0 min | ADR 0005 Q5, E7: "up to 2 minutes a picture" for a complex prompt, a vendor document: `UNVERIFIED` as a time here |')
print('| no committed measurement of a real picture | | `p4-09-image-consistency` (Q5) has not run: `UNVERIFIED` |')

# ---- N2
print('\n## Does a first-attempt 300-page Premium book fit N2\'s 30 minutes?\n')
print(f'30 min = {N2_S} s. Per case, the measured attempts of that case (fake adapters), then the real text and judge added as above; pictures as `p max`.\n')
print('| Renders | Attempts | no pictures s: min - max | no pictures min | p max s: min - max |')
print('|---|---|---|---|---|')
groups = defaultdict(list)
for r, n_first, n_later, app, text, judge, nop, pmax in rows:
    if r['outcome'] == 'succeeded' and r['fail_chapter'] == '-':
        groups[int(r['renders'])].append((nop, pmax))
for k in sorted(groups):
    v = groups[k]
    print(f'| {k} | {len(v)} | {min(x for x, _ in v):.0f} - {max(x for x, _ in v):.0f} | {m(min(x for x, _ in v))} - {m(max(x for x, _ in v))} | {min(p for _, p in v):.1f} - {max(p for _, p in v):.1f} |')
chk = [(r, nop, pmax) for r, n_first, n_later, app, text, judge, nop, pmax in rows if r['outcome'] == 'succeeded' and r['fail_chapter'] != '-']
for r, nop, pmax in chk:
    print(f"| {r['renders']} + one check round ({r['case']} run {r['run']}) | 1 | {nop:.0f} | {m(nop)} | {pmax:.1f} |")
print('\nThe judge calls of a check round are counted in `judge s`; a round that fails a chapter adds its rewrite and the renders after it (the rows marked check round).')

# ---- what the real text alone leaves
print('\n## The arithmetic behind `p max` (English Premium Course, calls.csv per-call times)\n')
first = OUT_S + 46 * PER_PART * WRITE_S
rewrite = PER_PART * WRITE_S
rnd = 45 * JUDGE_S
print(f'- First writes: outline {OUT_S:.1f} s + 46 parts (45 chapters and the back cover) x {PER_PART:.2f} calls x {WRITE_S:.1f} s = {first:.0f} s = {m(first)} min, one call after another (`attempt.ts`).')
print(f'- One check round\'s judge: 45 calls x {JUDGE_S:.2f} s = {rnd:.0f} s = {m(rnd)} min, one after another (`validator/judge.ts`).')
print(f'- One rewrite (a fit change or a check failure writes the part again): {PER_PART:.2f} calls x {WRITE_S:.1f} s = {rewrite:.1f} s.')
app_1 = statistics.mean([row[3] for row in rows if row[0]['case'] == 'bias0.627'])
print(f'- The app\'s own time with 1 render and no rewrite (`app s`, mean of the 3 `bias0.627` attempts): {app_1:.1f} s.')
left = N2_S - first - rnd - app_1
print(f'- Left for 46 pictures at 1 render, no rewrite, one check round: 1800 - {first:.0f} - {rnd:.0f} - {app_1:.1f} = {left:.0f} s = {m(left)} min, so {left / 46:.1f} s a picture.')
first1 = OUT_S + 46 * WRITE_S
left1 = N2_S - first1 - rnd - app_1
print(f'- If the app\'s writer needs 1.0 call a part (not 1.49, which is the ai-cost pipeline\'s rate: `UNVERIFIED` for the app): first writes {OUT_S:.1f} + 46 x {WRITE_S:.1f} = {first1:.0f} s = {m(first1)} min, and 1 render, no rewrite, one check round leaves 1800 - {first1:.0f} - {rnd:.0f} - {app_1:.1f} = {left1:.0f} s = {left1 / 46:.1f} s a picture; a rewrite costs {WRITE_S:.1f} s.')
print(f'- Each rewrite takes {rewrite:.1f} s of that, each further render {R_MEAN:.1f} s (mean) to {R_MAX:.1f} s (highest): with 10 rewrites and 3 renders the picture budget is {(left - 10 * rewrite - 2 * R_MEAN) / 46:.1f} s a picture (2 renders over the first, at the mean).')
print(f'- The picture budget is 0 at {(left) / rewrite:.0f} rewrites with 1 render (no further renders counted).')
hi_by = defaultdict(list)
for r in csv.DictReader(open(here.parent / 'ai-cost' / 'calls.csv')):
    if r['book'] == 'course-workbook-premium-hi':
        hi_by[r['step']].append(float(r['seconds']))
hi_units = {r['unit'] for r in csv.DictReader(open(here.parent / 'ai-cost' / 'calls.csv')) if r['book'] == 'course-workbook-premium-hi' and r['step'] == 'write'}
hi_first = statistics.mean(hi_by['outline']) + 46 * (len(hi_by['write']) / len(hi_units)) * statistics.mean(hi_by['write'])
print(f'- Hindi (course-workbook-premium-hi, same calls.csv): outline {statistics.mean(hi_by["outline"]):.1f} s + 46 x {len(hi_by["write"]) / len(hi_units):.2f} x {statistics.mean(hi_by["write"]):.1f} s = {hi_first:.0f} s = {m(hi_first)} min of first writes, before any picture. Per call, not the app\'s writer: `UNVERIFIED` for the app.')

# ---- p6-f03-10-attempt-makes-book.m3-parallel-writes: several at a time, the fakes waiting the real per-call times
par = d / 'parallel-runs.csv'
if par.exists():
    prow = list(csv.DictReader(open(par)))
    print('\n## Several at a time, with the real per-call times waited (`parallel-runs.csv`, card p6-f03-10-attempt-makes-book.m3-parallel-writes)\n')
    print('The app writes its parts, makes its pictures and writes each run of rewrites `concurrency` at a time; the fake text AI waits')
    print('`delay_*_ms` before each answer (calls.csv\'s means: outline, each write call, each judge call), the picture adapter `delay_picture_ms`')
    print('on top of the placeholder\'s drawing. So `total` is the attempt\'s measured wall time with those per-call times; a wall time is a')
    print('stage\'s first call start to its last call end, added over the gaps between renders. Seconds.\n')
    print('| Case | k | Delays outline / write / judge / picture ms | Renders | Pages per render | Writes (first + later) | Text calls | Judge calls | First writes wall | Pictures wall | Rewrites wall | Judge wall | Renders s | Total s (min) | Outcome |')
    print('|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|')
    for r in prow:
        ok = 'ok' if r['outcome'] == 'succeeded' else r['outcome'][:60]
        print(f"| {r['case']} | {r['concurrency']} | {r['delay_outline_ms']} / {r['delay_write_ms']} / {r['delay_judge_ms']} / {r['delay_picture_ms']} | {r['renders']} | {r['render_pages'].replace(';', ', ')} | {int(r['chapters']) + 1} + {r['rewrite_calls']} | {r['text_adapter_calls']} | {r['judge_adapter_calls']} | {r['first_writes_wall_s']} | {r['pictures_wall_s']} | {r['rewrites_wall_s']} | {r['judge_wall_s']} | {r['render_sum_s']} | {r['total_s']} ({m(f(r, 'total_s'))}) | {ok} |")
    print('\nCalls a part in these runs (text calls less the outline, over the writes): ' + ', '.join(
        f"{r['case']} {(int(r['text_adapter_calls']) - 1) / (int(r['chapters']) + 1 + int(r['rewrite_calls'])):.2f}" for r in prow) + '; calls.csv\'s pipeline: ' + f'{PER_PART:.2f}.\n')
    print('### N2 with the parts several at a time\n')
    print('`p max` = the seconds a picture may take, k at a time, for the attempt to end within 30 minutes: (1800 - (total - pictures wall)) / ceil(46 / k);')
    print('a run whose pictures waited `delay_picture_ms` shows what such a wave takes.\n')
    print('| Case | k | Total less pictures s (min) | p max s |\n|---|---|---|---|')
    for r in prow:
        k = int(r['concurrency']) if r['concurrency'] not in ('-', '') else 6
        rest = f(r, 'total_s') - f(r, 'pictures_wall_s')
        print(f"| {r['case']} | {k} | {rest:.0f} ({m(rest)}) | {(N2_S - rest) / -(-46 // k):.1f} |")
    k = 6
    waves = -(-46 // k)
    print(f'\nThe arithmetic at k = {k} ({waves} waves of parts), real per-call times, `UNVERIFIED` calls a part for the app\'s writer:\n')
    for label, cpp in ((f'{PER_PART:.2f} calls a part (calls.csv\'s pipeline)', PER_PART), ('1.0 call a part', 1.0), ('3 calls a part in every wave (a bound: the writer asks at most 1 + MORE_CALLS = 3 times, `writer/index.ts`)', 3.0)):
        fw = OUT_S + waves * cpp * WRITE_S
        print(f'- First writes, {label}: {OUT_S:.1f} + {waves} x {cpp:.2f} x {WRITE_S:.1f} = {fw:.0f} s = {m(fw)} min (one at a time: {OUT_S + 46 * cpp * WRITE_S:.0f} s = {m(OUT_S + 46 * cpp * WRITE_S)} min).')
    print(f'- The judge is still one chapter after another (`validator/judge.ts`, outside this card\'s modules): 45 x {JUDGE_S:.2f} = {45 * JUDGE_S:.0f} s a check round.')
