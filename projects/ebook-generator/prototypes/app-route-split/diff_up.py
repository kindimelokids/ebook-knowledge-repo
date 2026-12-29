# ADR 0011 check (p4-a22-app-route-split.f1-upstream-closure-proven; p4-a22-languages-only), after the reviewer's diff_up.py (round 2, 2026-12-29):
# apply an edge list to the board's depends_on and diff each open card's full upstream set before and after.
# Every lost upstream card must be a row of README §Whitelist; anything else fails (exit 1). Exit 2: the board moved and an
# edge of the list is gone or has a card in done/ (re-derive). Independent of measure.py.
# Run from projects/ebook-generator/board:
#   python3 -I ../prototypes/app-route-split/diff_up.py            the list in README §Edge list (must pass)
#   python3 -I ../prototypes/app-route-split/diff_up.py --round2   ADR 0011 round 2's list, 4 drops and 12 adds (must fail)
import os,re,sys
here=os.path.dirname(os.path.abspath(__file__))
cards={}
for col in ['todo','in-progress','review','done']:
    for f in sorted(x for x in os.listdir(col) if x.endswith('.md')):
        t=open(f'{col}/{f}').read(); fm=t.split('---')[1] if t.startswith('---') else ''
        m=re.search(r'^depends_on:\s*\[(.*?)\]',fm,re.M|re.S)
        cards[f[:-3]]=dict(col=col,deps=[x.strip() for x in (m.group(1) if m else '').split(',') if x.strip()])
O=sorted(c for c in cards if cards[c]['col']!='done')
def label(c):
    m=re.match(r'p6-(f\d\d-\d\d[a-z]?)',c); b=m.group(1) if m else c[3:] if c.startswith('p6-') else c
    return b+('.'+c.split('.',1)[1].split('-')[0] if '.' in c else '')
byl={}
for c in cards: byl.setdefault(label(c),[]).append(c)
def full(l):
    hits=byl.get(l,[]); assert len(hits)==1,(l,hits); return hits[0]
readme=open(os.path.join(here,'README.md')).read()
def table(h):
    m=re.search(r'^## '+h+r'[^\n]*\n(.*?)(?=^## |\Z)',readme,re.M|re.S)
    return [[x.strip() for x in r.strip().strip('|').split('|')] for r in m.group(1).splitlines() if r.startswith('| ') and not r.startswith('| Change') and not r.startswith('| Card')]
if '--round2' in sys.argv:
    drops=[('f02-12','f03-04'),('f03-15','f01-04'),('f08-10','f12-05'),('f11-09','f04-11')]
    adds=[('f01-06','f12-05'),('f02-05','f12-05'),('f09-06','f12-05'),('f01-07','f08-01'),('f03-15','f08-03'),('f02-14','f04-12'),
          ('f03-14','f04-12'),('f11-02','f05-11'),('f01-07','f11-01'),('f04-12','f11-01'),('f05-11','f11-03'),('f12-05','f08-10')]
else:
    rows=table('Edge list'); drops=[(r[1].strip('`'),r[2].strip('`')) for r in rows if r[0]=='drop']; adds=[(r[1].strip('`'),r[2].strip('`')) for r in rows if r[0]=='add']
white=set(); gone=0   # a row whose card or lost card has reached done/ since is no loss any more: counted, not checked
for r in table('Whitelist'):
    c=full(r[0].strip('`'))
    for u in r[1].split(','):
        u=full(u.strip())
        if c in O and u in O: white.add((c,u))
        else: gone+=1
old={c:{d for d in cards[c]['deps'] if d in O} for c in O}
new={c:set(v) for c,v in old.items()}
stale_list=[]
for a,b in drops:
    A,B=full(a),full(b)
    if B not in O or A not in new[B]: stale_list.append(f'drop {a} -> {b}')
    else: new[B].discard(A)
for a,b in adds:
    A,B=full(a),full(b)
    if A not in O or B not in O: stale_list.append(f'add {a} -> {b}')
    else: new[B].add(A)
if stale_list:  # the board moved since README was derived: an edge is gone, or a card of it is done
    print('the board no longer matches README §Edge list:', '; '.join(stale_list))
    print('re-derive both tables with: python3 -I ../prototypes/app-route-split/measure.py -v, copy them into README, and re-run this check')
    sys.exit(2)
def clo(dep):
    memo={}
    def f(c,stack=()):
        if c in memo: return memo[c]
        if c in stack: raise SystemExit('cycle through '+c)
        s=set()
        for d in dep[c]: s|={d}|f(d,stack+(c,))
        memo[c]=s; return s
    return {c:f(c) for c in O}
oc,nc=clo(old),clo(new)
print(f'list: {len(drops)} drops, {len(adds)} adds; open cards {len(O)}; whitelist covers {len(white)} losses ({gone} more name a card done since)')
bad=0; lost_all=set()
for c in O:
    lost=oc[c]-nc[c]
    if not lost: continue
    lost_all|={(c,u) for u in lost}
    out=sorted(label(u) for u in lost if (c,u) not in white)
    print(f'{label(c)}: loses {len(lost)}' + (f'; NOT WHITELISTED: {", ".join(out)}' if out else '; all whitelisted'))
    bad+=len(out)
gain=sum(len(nc[c]-oc[c]) for c in O)
stale=white-lost_all
print(f'cards losing upstream: {sum(1 for c in O if oc[c]-nc[c])}; losses not whitelisted: {bad}; whitelist rows that no longer occur: {len(stale)}; upstream cards gained: {gain}')
sys.exit(1 if bad or stale else 0)
