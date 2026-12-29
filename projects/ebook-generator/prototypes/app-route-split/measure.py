# ADR 0011 measurement (p4-a22-app-route-split): the longest open chain before and after splitting src/app, languages, ui-kit.
# Run from projects/ebook-generator/board:  python3 -I ../prototypes/app-route-split/measure.py [-v dropped edges] [-w why each link] [-d per-card depth, route holders]
# Rules: R maps each card holding src/app to its route entries; a cross-feature edge is dropped when the two cards shared only the split
# modules and share nothing after it (KEEP: edges whose card names a call); ADD: edges f08-10 -> f12-05 carried; every pair that still
# overlaps (a path prefix at '/', p0f-65) and is unordered is ordered as the board orders it today.
import os,re,sys,itertools,functools
A='ebook-app/src/app'; L='ebook-app/src/modules/languages'; U='ebook-app/src/modules/ui-kit'
R={ # card suffix -> entries replacing ebook-app/src/app (relative to it); '*' = keep it whole
'f01-06':'sign-in sign-up api/auth _wiring/accounts.ts _wiring/messaging.ts','f01-07':'sign-in account api/auth',
'f02-01-order-form.m2-gathered':'conditionals.known.ts','f02-05':'new refused-topics _wiring/orders.ts _wiring/content-policy.ts',
'f02-08':'new','f02-09':'new','f02-10':'new','f02-11':'new pay api/payments _wiring/orders.ts _wiring/billing.ts',
'f02-12':'orders','f02-14':'_wiring/orders.ts','f02-15':'orders _wiring/orders.ts','f03-09':'_wiring/notifications.ts _wiring/messaging.ts',
'f03-12':'_wiring/generation.ts','f03-13':'orders','f03-14':'notices _wiring/orders.ts','f03-15':'library','f04-12':'orders',
'f05-11':'new','f08-04':'api/library d blob link-refused _wiring/library.ts _wiring/blob-store.ts','f08-05':'library',
'f08-06':'library terms','f08-07':'library _wiring/library.ts','f08-09':'admin/orders api/admin/library','f08-10':'admin/overdue',
'f09-03':'api/payments _wiring/billing.ts','f09-04':'_wiring/billing.ts','f09-06':'prices','f09-07':'receipts pay',
'f09-08':'billing new prices','f09-10':'orders pay api/payments','f11-01':'admin api/admin','f11-03':'admin/prices api/admin/prices',
'f11-04':'admin/orders','f11-05':'admin/orders api/admin/orders','f11-06':'admin/payments api/admin/payments',
'f11-07':'admin/overdue','f11-08':'admin/costs','f11-09':'admin/orders','f12-05':'page.tsx layout.tsx page-context.ts api/lang',
'f12-06':'account api/lang','f12-07':'*','f12-08':'*'}
LCODE={'f04-11','f12-05','f12-06'}   # change languages' code (index.ts), not only words
LWHOLE={'f12-08'}                     # the sweep of every word: keeps languages whole
UWHOLE={'f12-05','f12-07'}
KEEP={('p6-f03-12-attempts-to-the-callers-policy','p6-f02-14-deadlines-and-delay-notice'),('p6-f02-14-deadlines-and-delay-notice','p6-f09-03-refund-decided-and-issued'),('p6-f09-03-refund-decided-and-issued','p6-f02-15-failed-order-refund')}  # read in their cards: a call, not a module
ADD={('p6-f09-06-public-prices','p6-f12-05-public-pages-in-my-language'),('p6-f02-05-topic-refusal-on-form','p6-f12-05-public-pages-in-my-language'),('p6-f01-06-sign-in-screens','p6-f12-05-public-pages-in-my-language')}  # f12-05 puts in the visitor's language pages these cards build; today the edge f08-10 -> f12-05 carries it                     # header switcher, font stacks: keep ui-kit whole
def key(cid):
    m=re.match(r'p6-(f\d\d-\d\d[a-z]?)',cid); 
    if cid.endswith('.m2-gathered'): return cid[3:]
    return m.group(1) if m else cid
cards={}
for col in ['todo','in-progress','review','done']:
    for f in [x for x in os.listdir(col) if x.endswith('.md')]:
        t=open(f'{col}/{f}').read(); fm=t.split('---')[1] if t.startswith('---') else ''
        g=lambda k:[x.strip() for x in (re.search(rf'^{k}:\s*\[(.*?)\]',fm,re.M|re.S) or [None,''])[1].split(',') if x.strip()]
        cards[f[:-3]]=(col,g('modules'),g('depends_on'))
O=sorted(c for c,v in cards.items() if v[0]!='done')
def remod(c,app,lang,ui):
    k=key(c); out=[]
    for m in cards[c][1]:
        if m==A and app and k in R and R[k]!='*': out+= [f'{A}/{x}' for x in R[k].split()]
        elif m==L and lang and k in LCODE: out+= [f'{L}/index.ts',f'{L}/catalogue/{k[:3]}']
        elif m==L and lang and k not in LWHOLE: out.append(f'{L}/catalogue/{k[:3]}')
        elif m==U and ui and k not in UWHOLE: out.append(f'{U}/components/{c}')
        else: out.append(m)
    return out
def ov(a,b): return any(x==y or x.startswith(y+'/') or y.startswith(x+'/') for x in a for y in b)
feat=lambda c: (re.match(r'p6-(f\d\d)',c) or [None,c])[1]
def run(app,lang,ui):
    S={c:remod(c,app,lang,ui) for c in O}; split={A,L,U}
    dep={c:set() for c in O}; dropped=[]
    for c in O:
        for d in cards[c][2]:
            if d not in S: continue
            old=[m for m in cards[c][1] if ov([m],cards[d][1])]
            if (d,c) not in KEEP and feat(c)!=feat(d) and old and set(old)<=split and not ov(S[c],S[d]): dropped.append((d,c)); continue
            dep[c].add(d)
    if app: [dep[c].add(d) for d,c in ADD if c in dep and d in dep]
    order=[]; seen=set()
    def topo(c):
        if c in seen: return
        seen.add(c); [topo(d) for d in sorted(dep[c])]; order.append(c)
    for c in sorted(O): topo(c)
    # re-serialise every pair still overlapping and unordered, in the old order (the planner's rule)
    oldorder=[]; seen=set()
    def t2(c):
        if c in seen: return
        seen.add(c); [t2(d) for d in sorted(cards[c][2]) if d in S]; oldorder.append(c)
    for c in sorted(O): t2(c)
    idx={c:i for i,c in enumerate(oldorder)}
    @functools.lru_cache(None)
    def anc(c): return frozenset(itertools.chain.from_iterable([{d}|anc(d) for d in dep[c]]))
    added=0
    for a,b in sorted(itertools.combinations(O,2),key=lambda p:(idx[p[0]],idx[p[1]])):
        if idx[a]>idx[b]: a,b=b,a
        if ov(S[a],S[b]) and a not in anc(b) and b not in anc(a): dep[b].add(a); added+=1; anc.cache_clear()
    @functools.lru_cache(None)
    def L_(c):
        best=(1,[c])
        for d in sorted(dep[c]):
            n,p=L_(d)
            if n+1>best[0]: best=(n+1,p+[c])
        return best
    n,p=max((L_(c) for c in sorted(O)),key=lambda x:x[0])
    why=[]
    for a,b in zip(p,p[1:]):
        sh=sorted({x for x in S[a] for y in S[b] if x==y or x.startswith(y+'/') or y.startswith(x+'/')}|{y for x in S[a] for y in S[b] if x==y or x.startswith(y+'/') or y.startswith(x+'/')})
        why.append(f"{a[3:13]}>{b[3:13]}: {'dep' if a in cards[b][2] else 'shared'} {' '.join(m.replace('ebook-app/','') for m in sh)}")
    run.why=why; run.depth={c:L_(c)[0] for c in O}; run.S=S
    return n,p,dropped,added
@functools.lru_cache(None)
def P(c): return 1+max([P(d) for d in cards[c][2] if d in cards and cards[d][0]!='done'] or [0])
print('depends_on only, as the board stands (plans/milestones.md method):',max(P(c) for c in O))
for name,args in [('before',(0,0,0)),('app split',(1,0,0)),('app+languages',(1,1,0)),('app+languages+ui-kit',(1,1,1))]:
    n,p,dr,ad=run(*args); print(f'{name}: {n} (dropped {len(dr)}, re-serialised {ad})'); print('  '+' > '.join(x.replace('p6-','') for x in p))
    if '-v' in sys.argv and name=='app+languages': [print('  drop',d,'->',c) for d,c in dr]
    if '-w' in sys.argv and name=='app+languages': [print('   ',w) for w in run.why]

if '-d' in sys.argv:
    run(1,1,0); a=run.depth; Sa=run.S; run(0,0,0); b=run.depth
    app=[c for c in O if A in cards[c][1]]
    print('app cards',len(app),'start earlier',sum(a[c]<b[c] for c in app),'all open cards earlier',sum(a[c]<b[c] for c in O),'of',len(O))
    for c in sorted(app,key=lambda c:b[c]): print(f'  {c[3:40]:38} depth {b[c]:2} -> {a[c]:2}')
    import collections; F=collections.defaultdict(set)
    for c in app:
        for m in Sa[c]:
            if m.startswith(A): F[m[len(A)+1:] or '(whole)'].add(feat(c))
    for r,fs in sorted(F.items()): print('  route',r,sorted(fs), sum(1 for c in app if any(m==(A if r=='(whole)' else A+'/'+r) for m in Sa[c])))
