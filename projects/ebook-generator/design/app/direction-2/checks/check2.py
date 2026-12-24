"""Direction 2 structure check: action coverage (184), six states per screen,
"Actions shown here" on Part B, tokens only, no external references, ASCII digits.
Reads only the built HTML and ../../screens-actions.md. Usage: python3 check2.py [direction-2 dir]"""
import re, glob, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
D = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, '..')) + os.sep
DESIGN = os.path.abspath(os.path.join(HERE, '..', '..', '..')) + os.sep   # design/
rows = {r[0]: r for r in re.findall(r'^\| (F\d+\.\d+a?) \| (.*?) \| (.*?) \| (A\d+|B\d+) \|$', open(DESIGN + 'screens-actions.md').read(), re.M)}
pages = []
for f in sorted(glob.glob(D + '[ab][0-9]*.html')):
    t = open(f).read()
    pid = os.path.basename(f)[:3].upper()
    states = [m.group(1) for m in re.finditer(r'<section class="state" id="s-([^"]+)">', t)]
    acts = re.findall(r'<li><b>(F\d+\.\d+a?)</b> .*? <a href="#s-([^"]+)">', t.split('<section class="acts"')[1])
    pages.append(dict(id=pid, file=os.path.basename(f), states=states, acts=acts, html=t))
got = {}
for p in pages:
    for a, s in p['acts']:
        assert s in p['states'], (a, s)
        got.setdefault(a, []).append((p['id'], s))
miss = [a for a in rows if a not in got]
wrong = [(a, got[a], rows[a][3]) for a in rows if a in got and rows[a][3] not in [x[0] for x in got[a]]]
extra = [a for a in got if a not in rows]
print(len(rows), 'actions in list;', 'missing', miss, 'wrong', wrong, 'extra', extra)
SIX = ['empty', 'loading', 'progress', 'recov', 'fatal', 'success']
bad = len(miss) + len(wrong) + len(extra)
for p in pages:
    secs = {m.group(1): m.group(0) for m in re.finditer(r'<section class="state" id="s-([^"]+)">.*?</section>', p['html'], re.S)}
    for k in SIX:
        if k not in secs and not any(s.startswith(k) for s in p['states']): print('NO', p['id'], k); bad += 1
    if p['id'].startswith('B'):
        for sid, sec in secs.items():
            if 'Actions shown here' not in sec: print('no actline', p['id'], sid); bad += 1
for f in sorted(glob.glob(D + '*.html')):
    t = open(f).read()
    i = t.index(':root{'); body = t[:i] + t[t.index('--t-spin:1s;') + 12:]
    for pat, name in [(r'#[0-9A-Fa-f]{3,8}\b', 'hex'), (r'rgba?\(', 'rgb'), (r'\b\d*\.?\d+(px|rem|em|vh|vw|ch|pt|ms)\b', 'length')]:
        for m in re.finditer(pat, body):
            ctx = body[max(0, m.start() - 30):m.end() + 10].replace('\n', ' ')
            if name == 'length' and 'var(--t-' in ctx: continue
            print(os.path.basename(f), name, ctx); bad += 1
    for pat in [r'https?://', r'<script', r'<link', r'@import', r'url\(']:
        if re.search(pat, t): print(f, 'EXTERNAL', pat); bad += 1
    if re.search('[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F]', t): print(f, 'NON-ASCII DIGITS'); bad += 1
print('bad', bad)
sys.exit(1 if bad else 0)
