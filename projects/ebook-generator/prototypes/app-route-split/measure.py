# ADR 0011 measurement (p4-a22-app-route-split, round 2): the longest open chain before and after splitting src/app, languages, ui-kit.
# Run from projects/ebook-generator/board:
#   python3 -I ../prototypes/app-route-split/measure.py [-v dropped and required edges] [-e upstream diff per card] [-w why each link] [-d depth, route holders]
#   [-a Decision 4's rejected option: every _wiring card names the worker entry] [-s Decision 8's rejected option: p6-f12-08 keeps languages whole]
# Rules (ADR 0011 E1): R maps each card holding src/app to its entries; SWEEP cards name every route entry of an M1-M3 card (Decision 8).
# A cross-feature edge is dropped when the two cards shared only the split modules and share nothing after (KEEP: edges whose card names a
# call; ADD: f12-05's three pages). REQ: after dropping, every card that was upstream of a card and that the card relies on (named in its
# Goal or ACs, or in its Why for a call: F) stays upstream by a new edge; one its Why names only for a module not split here (M) is ordered
# by (milestone, today's order) with a new edge (fixpoint). Every pair still overlapping (a path prefix at '/', p0f-65) and unordered is ordered by
# (milestone, today's order), in-flight cards first: the order p5-milestone-reorder AC1 requires.
import os,re,sys,itertools,functools
A='ebook-app/src/app'; L='ebook-app/src/modules/languages'; U='ebook-app/src/modules/ui-kit'; WK='ebook-app/src/worker'
R={ # card key -> entries replacing ebook-app/src/app (relative to it, except WK)
'f01-06':'sign-in sign-up api/auth _wiring/accounts.ts _wiring/messaging.ts','f01-07':'sign-in account api/auth',
'f02-01-order-form.m2-gathered':'new sign-in','f02-05':'new refused-topics _wiring/orders.ts _wiring/content-policy.ts',
'f02-08':'new','f02-09':'new','f02-10':'new','f02-11':f'new pay api/payments _wiring/orders.ts _wiring/billing.ts {WK}',
'f02-12':'orders','f02-14':'_wiring/orders.ts','f02-15':'orders _wiring/orders.ts','f03-09':'_wiring/notifications.ts _wiring/messaging.ts',
'f03-12':'_wiring/generation.ts','f03-13':'orders','f03-14':'notices _wiring/orders.ts','f03-15':'library','f04-12':'orders',
'f05-11':'new','f08-04':'api/library d blob link-refused _wiring/library.ts _wiring/blob-store.ts','f08-05':'library',
'f08-06':'library terms','f08-07':'library _wiring/library.ts','f08-09':'admin/orders api/admin/library','f08-10':'admin/overdue',
'f09-03':'api/payments _wiring/billing.ts','f09-04':'_wiring/billing.ts','f09-06':'prices','f09-07':'receipts pay',
'f09-08':'billing new prices','f09-10':'orders pay api/payments','f11-01':'admin api/admin','f11-03':'admin/prices api/admin/prices',
'f11-04':'admin/orders','f11-05':'admin/orders api/admin/orders','f11-06':'admin/payments api/admin/payments',
'f11-07':'admin/overdue','f11-08':'admin/costs','f11-09':'admin/orders','f12-05':'page.tsx layout.tsx page-context.ts api/lang',
'f12-06':'account api/lang','f12-07':'SWEEP','f12-08':'SWEEP'}
if '-a' in sys.argv:  # rejected option of Decision 4: every card with a _wiring entry also names the worker entry
    R={k:(v+' '+WK if '_wiring' in v and WK not in v else v) for k,v in R.items()}
LCODE={'f04-11','f12-05','f12-06'}   # change languages' code (index.ts), not only words
LWHOLE={'f12-08'}                     # the sweep of every word: every M1-M3 feature's words and index.ts (Decision 8)
UWHOLE={'f12-05','f12-07'}            # header switcher, font stacks: keep ui-kit whole when ui-kit is split
P='p6-'
KEEP={(P+'f03-12-attempts-to-the-callers-policy',P+'f02-14-deadlines-and-delay-notice'),(P+'f02-14-deadlines-and-delay-notice',P+'f09-03-refund-decided-and-issued'),(P+'f09-03-refund-decided-and-issued',P+'f02-15-failed-order-refund')}
ADD={(P+'f09-06-public-prices',P+'f12-05-public-pages-in-my-language'),(P+'f02-05-topic-refusal-on-form',P+'f12-05-public-pages-in-my-language'),(P+'f01-06-sign-in-screens',P+'f12-05-public-pages-in-my-language')}
def key(cid):
    if cid.endswith('.m2-gathered'): return cid[3:]
    m=re.match(r'p6-(f\d\d-\d\d[a-z]?)',cid); return m.group(1) if m else cid
cards={}
for col in ['todo','in-progress','review','done']:
    for f in sorted(x for x in os.listdir(col) if x.endswith('.md')):
        t=open(f'{col}/{f}').read(); fm=t.split('---')[1] if t.startswith('---') else ''
        g=lambda k:[x.strip() for x in (re.search(rf'^{k}:\s*\[(.*?)\]',fm,re.M|re.S) or [None,''])[1].split(',') if x.strip()]
        ms=re.search(r'^milestone:\s*M(\d)',fm,re.M)
        cards[f[:-3]]=dict(col=col,mods=g('modules'),deps=g('depends_on'),ms=int(ms.group(1)) if ms else 9,body=t)
O=sorted(c for c,v in cards.items() if v['col']!='done')
rank=lambda c: 0 if cards[c]['col']!='todo' else cards[c]['ms']
feat=lambda c:(re.match(r'p6-(f\d\d)',c) or [None,c])[1]
short=lambda c:(re.match(r'(p6-f\d\d-\d\d[a-z]?)',c) or [None,c])[1]
def sec(c,h):
    m=re.search(r'^## '+h+r'\n(.*?)(?=^## )',cards[c]['body'],re.M|re.S); return m.group(1) if m else ''
def ids(u): return [u] if '.' in u else [u, short(u)]
def hit(u,text): return any(re.search(re.escape(i)+r'(?![a-z0-9])',text) for i in ids(u))
def named(u,c,split=()):
    """How card c relies on card u. 'F': u is named in c's Goal or ACs, or in a sentence of its Why that names a call (`m.fn`): u stays
    upstream. 'M': named in a Why sentence that gives a module this variant keeps whole, or no module at all: the pair is ordered by
    (milestone, today's order). None: not named, or named only in a sentence whose modules are all split here."""
    if hit(u,sec(c,'Goal')) or hit(u,sec(c,'Acceptance criteria')): return 'F'
    res=None
    for sent in re.split(r'(?<=[.;:])\s+(?=[`A-Z(])',sec(c,'Why these dependencies')):
        if not hit(u,sent): continue
        if re.search(r'`[a-z][a-zA-Z-]*\.[a-zA-Z]+',sent): return 'F'
        mods=set(re.findall(r'`([a-z][a-z/-]*)`',sent))
        if not mods or not mods<=set(split): res='M'
    return res
def ov(a,b): return any(x==y or x.startswith(y+'/') or y.startswith(x+'/') for x in a for y in b)
def appent(c):
    r=R.get(key(c))
    if r=='SWEEP':
        return sorted({m for d in O if cards[d]['ms']<=3 and R.get(key(d)) not in (None,'SWEEP') for m in R[key(d)].split()
                       if not m.startswith('_wiring') and m!=WK})
    return r.split() if r else None
def remod(c,app,lang,ui):
    k=key(c); out=[]
    for m in cards[c]['mods']:
        e=appent(c) if m==A and app else None
        if e is not None: out+=[x if x.startswith('ebook-app/') else f'{A}/{x}' for x in e]
        elif m==L and lang and k in LCODE: out+=[f'{L}/index.ts',f'{L}/catalogue/{k[:3]}']
        elif m==L and lang and k in LWHOLE and '-s' in sys.argv: out.append(m)  # rejected half of Decision 8: the sweep keeps languages whole
        elif m==L and lang and k in LWHOLE:  # a sweep (Decision 8): index.ts and the words of every feature with an M1-M3 card on languages
            out+=[f'{L}/index.ts',f'{L}/catalogue/core']+sorted({f'{L}/catalogue/{key(d)[:3]}' for d in O if L in cards[d]['mods'] and cards[d]['ms']<=3 and key(d)[:1]=='f'})
        elif m==L and lang: out.append(f'{L}/catalogue/{k[:3]}')
        elif m==U and ui and k not in UWHOLE: out.append(f'{U}/components/{c}')
        else: out.append(m)
    return out
def closure(dep):
    @functools.lru_cache(None)
    def clo(c): return frozenset(itertools.chain.from_iterable([{d}|clo(d) for d in sorted(dep[c])]))
    return clo
olddep={c:{d for d in cards[c]['deps'] if d in O} for c in O}
oldclo=closure(olddep)
def run(app,lang,ui):
    S={c:remod(c,app,lang,ui) for c in O}; split={A,L,U}
    dep={c:set() for c in O}; dropped=[]
    for c in O:
        for d in sorted(olddep[c]):
            old=[m for m in cards[c]['mods'] if ov([m],cards[d]['mods'])]
            if (d,c) not in KEEP and feat(c)!=feat(d) and old and set(old)<=split and not ov(S[c],S[d]): dropped.append((d,c)); continue
            dep[c].add(d)
    if app: [dep[c].add(d) for d,c in sorted(ADD) if c in dep and d in dep]
    splitnames=['src/app']*app+['languages']*lang+['ui-kit']*ui
    run.split=splitnames
    order=[]; seen=set()
    def t2(c):
        if c in seen: return
        seen.add(c); [t2(d) for d in sorted(olddep[c])]; order.append(c)
    for c in O: t2(c)
    idx={c:(rank(c),i) for i,c in enumerate(order)}
    req=[]; done=set()
    while True:  # REQ: F keeps u upstream of c; M orders the pair by (milestone, today's order), as the planner must
        clo=closure(dep); new=[]
        for c in O:
            for u in sorted(oldclo(c)-clo(c)-{c}):
                if (u,c) in done: continue
                k=named(u,c,splitnames)
                if not k: continue
                done.add((u,c))
                if any(u in clo(x) or u==x for x,y,_ in new if y==c): continue
                if k=='M' and idx[c]<idx[u]:
                    if c not in clo(u): new.append((c,u,'M'))
                else: new.append((u,c,k))
        if not new: break
        for a,b,k in new:  # one at a time: never close a cycle
            if b not in closure(dep)(a) and a not in closure(dep)(b): dep[b].add(a); req.append((a,b,k))
    run.req=req; run.dep_only={c:set(v) for c,v in dep.items()}; clo=closure(dep)
    run.lost={c:sorted(oldclo(c)-clo(c)) for c in O if oldclo(c)-clo(c)}
    @functools.lru_cache(None)
    def anc(c): return frozenset(itertools.chain.from_iterable([{d}|anc(d) for d in sorted(dep[c])]))
    added=0
    for a,b in sorted(itertools.combinations(O,2),key=lambda p:sorted([idx[p[0]],idx[p[1]]])):
        if idx[a]>idx[b]: a,b=b,a
        if ov(S[a],S[b]) and a not in anc(b) and b not in anc(a): dep[b].add(a); added+=1; anc.cache_clear()
    @functools.lru_cache(None)
    def L_(c):
        best=(1,[c])
        for d in sorted(dep[c]):
            n,p=L_(d)
            if n+1>best[0]: best=(n+1,p+[c])
        return best
    n,p=max((L_(c) for c in O),key=lambda x:x[0])
    run.why=[]
    for a,b in zip(p,p[1:]):
        sh=sorted({x for x in S[a]+S[b] if any(x==y or x.startswith(y+'/') for y in (S[b] if x in S[a] else S[a]))})
        run.why.append(f"{a[3:13]}(M{cards[a]['ms']})>{b[3:13]}(M{cards[b]['ms']}): {'dep' if a in run.dep_only[b] else 'shared'} {' '.join(m.replace('ebook-app/','') for m in sh)}")
    late=closure(dep); run.late=sorted(c for c in O if cards[c]['ms']==3 and any(cards[d]['ms']==4 for d in late(c)))
    run.depth={c:L_(c)[0] for c in O}; run.S=S
    return n,p,dropped,added
@functools.lru_cache(None)
def P_(c): return 1+max([P_(d) for d in olddep[c]] or [0])
print('depends_on only, as the board stands (plans/milestones.md method):',max(P_(c) for c in O))
for name,args in [('before',(0,0,0)),('app split',(1,0,0)),('app+languages',(1,1,0)),('app+languages+ui-kit',(1,1,1))]:
    n,p,dr,ad=run(*args)
    print(f'{name}: {n} (dropped {len(dr)}, required {len(run.req)}, re-serialised {ad}; M3 cards with an M4 card upstream: {len(run.late)})')
    print('  '+' > '.join(x.replace('p6-','') for x in p))
    if name=='app+languages':
        if '-v' in sys.argv: [print('  drop',d,'->',c) for d,c in dr]; [print(f'  require ({k})',u,'->',c) for u,c,k in run.req]; print('  M3 waiting on M4:',' '.join(x[3:13] for x in run.late)); print('  M4 -> M3 depends_on edges left:',' '.join(f'{d[3:13]}>{c[3:13]}' for c in O for d in sorted(run.dep_only[c]) if cards[d]['ms']==4 and cards[c]['ms']==3))
        if '-e' in sys.argv:
            for c,l in sorted(run.lost.items()):
                bad=[u for u in l if named(u,c,run.split)=='F']; print(f'  upstream lost by {c[3:]}: {len(l)}; relied on (F) and lost: {bad}')
        if '-w' in sys.argv: [print('   ',w) for w in run.why]
        dA=dict(run.depth); SA=run.S
if '-d' in sys.argv:
    run(0,0,0); b=run.depth; a=dA
    app=[c for c in O if A in cards[c]['mods']]
    print('app cards',len(app),'start earlier',sum(a[c]<b[c] for c in app),'all open cards earlier',sum(a[c]<b[c] for c in O),'of',len(O))
    for c in sorted(app,key=lambda c:(b[c],c)): print(f'  {c[3:40]:38} M{cards[c]["ms"]} depth {b[c]:2} -> {a[c]:2}')
    import collections; F=collections.defaultdict(set)
    for c in app:
        for m in SA[c]:
            if m.startswith(A+'/'): F[m[len(A)+1:]].add(c[3:9])
    for r,fs in sorted(F.items()): print('  route',r,len(fs),' '.join(sorted(fs)))
