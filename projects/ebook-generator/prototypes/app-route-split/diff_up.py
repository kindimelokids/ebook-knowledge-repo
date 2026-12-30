# ADR 0011 and ADR 0013 check (p4-a22-app-route-split.f1-upstream-closure-proven; p4-a22-languages-only; p4-a24-app-route-split-remeasured),
# after the reviewer's diff_up.py (round 2, 2026-12-29): apply an edge list to the board's depends_on and diff each open card's
# full upstream set before and after. Every lost upstream card must be a row of the README whitelist that goes with the list;
# anything else fails (exit 1). Exit 2: the board moved and an edge of the list is gone or has a card in done/ (re-derive).
# Independent of measure.py. Run from projects/ebook-generator/board:
#   python3 -I ../prototypes/app-route-split/diff_up.py            README §Edge list, ADR 0011 alone (must pass)
#   python3 -I ../prototypes/app-route-split/diff_up.py --0013     README §Edge list, ADR 0013: ADR 0011 and the route split (must pass)
#   python3 -I ../prototypes/app-route-split/diff_up.py --upper    the seed's upper bound for both, 15 drops, against §Whitelist, ADR 0013 (must fail)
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
    m=re.search(r'^## '+re.escape(h)+r' *\n(.*?)(?=^## |\Z)',readme,re.M|re.S)
    return [[x.strip() for x in r.strip().strip('|').split('|')] for r in m.group(1).splitlines() if r.startswith('| ') and not r.startswith('| Change') and not r.startswith('| Card')]
R13='--0013' in sys.argv or '--upper' in sys.argv; SUF=', ADR 0013' if R13 else ''
if '--upper' in sys.argv:   # the seed table's upper bound on the board at 18b7e591: every edge whose shared modules are only languages or src/app
    drops=[('f03-14','f01-04'),('f09-03','f02-15'),('f02-12','f03-09'),('f03-12','f03-13'),('f05-07','f03-15'),('f05-11','f04-11'),('f05-07','f08-04'),
           ('f09-10','f08-07'),('f08-07','f08-09'),('f01-07','f09-04'),('f09-04','f09-06'),('f09-06','f09-07'),('f12-08','f11-01'),('f04-11','f12-05'),('f12-07','f12-08')]
    adds=[]
else:
    rows=table('Edge list'+SUF); drops=[(r[1].strip('`'),r[2].strip('`')) for r in rows if r[0]=='drop']; adds=[(r[1].strip('`'),r[2].strip('`')) for r in rows if r[0]=='add']
white=set(); gone=0   # a row whose card or lost card has reached done/ since is no loss any more: counted, not checked
for r in table('Whitelist'+SUF):
  for c in r[0].split(','):   # a row may name several cards that lose the same upstream cards
    c=full(c.strip().strip('`'))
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
