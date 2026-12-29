# ADR 0011 measurement (p4-a22-app-route-split.f1-upstream-closure-proven, narrowed by p4-a22-languages-only): which depends_on edges the split lets the planner
# drop, which it must add so that no open card loses an upstream card it relies on, and the longest open chain before and after.
# Run from projects/ebook-generator/board:
#   python3 -I ../prototypes/app-route-split/measure.py [-v the edge list and the whitelist] [-w why each link] [-d depth, route holders]
#   [-a Decision 4's rejected option] [-s Decision 8's rejected option] [-u a ui-kit split where each card also edits ui-kit's index.ts]
# The edge list it derives is the one README §Edge list states; diff_up.py checks that list on its own (E5).
import os,re,sys,itertools,functools
A='ebook-app/src/app'; L='ebook-app/src/modules/languages'; U='ebook-app/src/modules/ui-kit'; WK='ebook-app/src/worker'
R={ # card key -> entries replacing ebook-app/src/app (relative to it, except WK); ADR 0011 §Route folders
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
if '-a' in sys.argv:  # Decision 4's rejected option: every card with a _wiring entry also names the worker entry
    R={k:(v+' '+WK if '_wiring' in v and WK not in v else v) for k,v in R.items()}
PUBLIC={'sign-in','sign-up','prices','refused-topics','page.tsx'}   # the public pages (f12 plan; surface §Routes)
LCODE={'f04-11','f12-05','f12-06'}   # change languages' code (index.ts), not only words
LWHOLE={'f12-08'}                     # the sweep of every word: index.ts, core and every M1-M3 feature's words (Decision 8)
UWHOLE={'f12-05','f12-07'}            # header switcher, font stacks: keep ui-kit whole when ui-kit is split
P='p6-'
CALLS={(P+'f03-12-attempts-to-the-callers-policy',P+'f02-14-deadlines-and-delay-notice'),   # generation.start and its events
       (P+'f02-14-deadlines-and-delay-notice',P+'f09-03-refund-decided-and-issued'),        # the order's job and its events
       (P+'f09-03-refund-decided-and-issued',P+'f02-15-failed-order-refund')}               # billing.refund
# (u, c): c calls what u builds, said by function name, not by card id; read in the cards by the author (round 1 KEEP)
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
feat=lambda c:(re.match(r'p6-(f\d\d)',c) or [None,c])[1]
short=lambda c:(re.match(r'(p6-f\d\d-\d\d[a-z]?)',c) or [None,c])[1]
def sec(c,h):
    m=re.search(r'^## '+h+r'[^\n]*\n(.*?)(?=^## |\Z)',cards[c]['body'],re.M|re.S); return m.group(1) if m else ''
def label(c):
    m=re.match(r'p6-(f\d\d-\d\d[a-z]?)',c); b=m.group(1) if m else c[3:] if c.startswith('p6-') else c
    return b+('.'+c.split('.',1)[1].split('-')[0] if '.' in c else '')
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
        elif m==L and lang and k in LWHOLE and '-s' in sys.argv: out.append(m)
        elif m==L and lang and k in LWHOLE:
            out+=[f'{L}/index.ts',f'{L}/catalogue/core']+sorted({f'{L}/catalogue/{key(d)[:3]}' for d in O if L in cards[d]['mods'] and cards[d]['ms']<=3 and key(d)[:1]=='f'})
        elif m==L and lang: out.append(f'{L}/catalogue/{k[:3]}')
        elif m==U and ui and k not in UWHOLE:  # -u: the card also adds an export to ui-kit's index.ts (routes import index.ts only)
            out+=[f'{U}/components/{c}']+([f'{U}/index.ts'] if '-u' in sys.argv else [])
        elif m==A and not app and '-a' in sys.argv and '_wiring' in (R.get(k) or '') and WK not in cards[c]['mods']:
            out+=[m,WK]  # -a with src/app whole: a card that composes a module also edits the worker entry (no folder read)
        else: out.append(m)
    return out
def closure(dep):
    @functools.lru_cache(None)
    def clo(c): return frozenset(itertools.chain.from_iterable([{d}|clo(d) for d in sorted(dep[c])]))
    return clo
olddep={c:{d for d in cards[c]['deps'] if d in O} for c in O}
oldclo=closure(olddep)

# --- reliance: does card c rely on card u for anything but a module this variant splits? ---
def ids(u): return [u] if '.' in u else [u,short(u)]
def hit(u,text): return any(re.search(r'(?<![\w.-])'+re.escape(i)+r'(?![0-9a-z])',text) for i in ids(u))
SCREEN=re.compile(r'\b[AB]\d\d\b')
EVERY=re.compile(r'every (core |open )?(screen|page\.tsx)|after every core screen',re.I)
def screens(u): return set(SCREEN.findall(sec(u,'Goal')))
def relies(u,c,split,S):
    """The reason c relies on u, or None when the only tie is a module split here. In this order: u named in c's text (Goal, ACs,
    Files to load, Out of scope; not its front matter or handoff log) outside a Why sentence whose modules are all split; one of u's screens (its Goal's design ids)
    named in c's Goal, ACs or Why; c needs every screen (or every public page) and u builds one; the two still hold an
    overlapping entry after the split."""
    why=sec(c,'Why these dependencies')
    body=cards[c]['body']; body=body.split('---',2)[2] if body.startswith('---') else body       # not the front matter
    body=re.split(r'^## Handoff log',body,flags=re.M)[0]; rest=body.replace(why,'')         # nor the handoff log
    if (u,c) in CALLS: return 'calls what it builds'
    if hit(u,rest): return 'named'
    for sent in re.split(r'(?<=[.;:])\s+(?=[`A-Z(])',why):
        if hit(u,sent):
            mods=set(re.findall(r'`([a-z][a-z/-]*)`',sent))
            if not mods or not mods<=set(split): return 'named in Why'
    txt=sec(c,'Goal')+sec(c,'Acceptance criteria')+why
    sc=screens(u)&set(SCREEN.findall(txt))
    if sc and A in cards[u]['mods']: return 'screen '+','.join(sorted(sc))
    ue=[e for e in (appent(u) or []) if not e.startswith('_wiring') and e!=WK]
    if A in cards[u]['mods'] and A in cards[c]['mods'] and EVERY.search(txt) and ue: return 'every screen'
    if A in cards[u]['mods'] and re.search(r'every public page',txt,re.I) and set(ue)&PUBLIC: return 'every public page'
    if ov(S[u],S[c]): return 'shared entry'
    return None

def derive(app,lang,ui):
    """Drop every cross-feature edge whose two cards shared only split modules and share no entry after; add back u -> c for every
    upstream card c loses and relies on (to a fixpoint); transitively reduce the adds. Returns (S, dep, drops, adds, whitelist)."""
    S={c:remod(c,app,lang,ui) for c in O}; split=['src/app']*app+['languages']*lang+['ui-kit']*ui; splitm={A,L,U}
    dep={c:set(v) for c,v in olddep.items()}; drops=[]
    for c in O:
        for d in sorted(olddep[c]):
            old=[m for m in cards[c]['mods'] if ov([m],cards[d]['mods'])]
            if feat(c)!=feat(d) and old and set(old)<=splitm and not ov(S[c],S[d]): drops.append((d,c)); dep[c].discard(d)
    adds=[]
    while True:
        clo=closure(dep); new=[]
        for c in O:
            for u in sorted(oldclo(c)-clo(c)):
                if relies(u,c,split,S) and not any(u in clo(x) for x,y in new if y==c): new.append((u,c))
        if not new: break
        for u,c in new:
            if c not in closure(dep)(u): dep[c].add(u); adds.append((u,c))
    for u,c in sorted(adds):  # transitive reduction of the adds only
        dep[c].discard(u)
        if u not in closure(dep)(c): dep[c].add(u)
        else: adds.remove((u,c))
    clo=closure(dep)
    white=[(c,u) for c in O for u in sorted(oldclo(c)-clo(c))]
    return S,dep,sorted(set(drops)-set(adds)),sorted(set(adds)-set(drops)),white

def claimtime(dep,S):
    """A model, not edges: claim.sh holds overlapping cards apart (exit 3); order each still-unordered overlapping pair by
    (milestone, today's order), in-flight first, as p5-milestone-reorder AC1 asks, and return the graph with those orders."""
    order=[]; seen=set()
    def t2(c):
        if c in seen: return
        seen.add(c); [t2(d) for d in sorted(olddep[c])]; order.append(c)
    for c in O: t2(c)
    idx={c:(0 if cards[c]['col']!='todo' else cards[c]['ms'],i) for i,c in enumerate(order)}
    dep={c:set(v) for c,v in dep.items()}
    @functools.lru_cache(None)
    def anc(c): return frozenset(itertools.chain.from_iterable([{d}|anc(d) for d in sorted(dep[c])]))
    for a,b in sorted(itertools.combinations(O,2),key=lambda p:sorted([idx[p[0]],idx[p[1]]])):
        if idx[a]>idx[b]: a,b=b,a
        if ov(S[a],S[b]) and a not in anc(b) and b not in anc(a): dep[b].add(a); anc.cache_clear()
    return dep
def longest(dep):
    @functools.lru_cache(None)
    def L_(c):
        best=(1,[c])
        for d in sorted(dep[c]):
            n,p=L_(d)
            if n+1>best[0]: best=(n+1,p+[c])
        return best
    return max((L_(c) for c in O),key=lambda x:x[0]), {c:L_(c)[0] for c in O}

if __name__=='__main__':
    (n0,p0),d0=longest(olddep)
    (c0,_),_=longest(claimtime(olddep,{c:cards[c]['mods'] for c in O}))
    print(f'before: depends_on only, as the board stands (plans/milestones.md method): {n0}; claim-time model: {c0}')
    res={}
    DEC='languages per feature, src/app whole (the decision)'
    def m13(dep):  # the longest chain among M1-M3 cards only (what ships before admin)
        sub={c:{d for d in dep[c] if cards[d]['ms']<=3} for c in O if cards[c]['ms']<=3}
        @functools.lru_cache(None)
        def f(c): return 1+max([f(d) for d in sub[c]],default=0)
        return max(f(c) for c in sub)
    print('  M1-M3 cards only:',m13(olddep))
    for name,args in [('src/app split only',(1,0,0)),(DEC,(0,1,0)),('languages per feature + src/app per route (round 2 ADR)',(1,1,0)),
                      ('languages per feature + ui-kit per component',(0,1,1)),('all three split (round 2 ui-kit option; no closure proof)',(1,1,1))]:
        S,dep,drops,adds,white=derive(*args); (n,p),depth=longest(dep); res[name]=(S,dep,drops,adds,white,p,depth)
        (ct,_),_=longest(claimtime(dep,S))
        late=closure(dep); m34=sum(1 for c in O if cards[c]['ms']==3 and any(cards[d]['ms']==4 for d in late(c)))
        print(f'{name}: {n}; claim-time model: {ct}; M1-M3 cards only: {m13(dep)} (drop {len(drops)}, add {len(adds)}, whitelisted losses {len(white)}; M3 cards with an M4 card upstream: {m34})')
        print('  '+' > '.join(x.replace('p6-','') for x in p))
    S,dep,drops,adds,white,p,depth=res[DEC]
    rd=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'README.md')).read()
    rl=set(re.findall(r'^\| (drop|add) \| `([^`]+)` \| `([^`]+)` \|$',rd,re.M))
    print('README §Edge list is the derived list:', rl=={('drop',label(d),label(c)) for d,c in drops}|{('add',label(u),label(c)) for u,c in adds})
    if '-v' in sys.argv:
        print('edge list:'); [print('  drop',d,'->',c) for d,c in drops]; [print('  add ',u,'->',c) for u,c in adds]
        print('edge list, as README §Edge list states it:'); print('| Change | From | To |'); print('|---|---|---|')
        for d,c in drops: print(f'| drop | `{label(d)}` | `{label(c)}` |')
        for u,c in adds: print(f'| add | `{label(u)}` | `{label(c)}` |')
        print('whitelist, as README §Whitelist states it:')
        print('| Card | Loses | Through the dropped edge | That card\'s Why, the only tie |'); print('|---|---|---|---|')
        seen=set(); cov=set()
        for d,x in drops:
            sent=next((t.strip() for t in re.split(r'(?<=[.;:])\s+(?=[`A-Z(])',sec(x,'Why these dependencies')) if hit(d,t)),'').replace('|','/')
            for c in O:
                lost=[u for cc,u in white if cc==c and (c==x or x in oldclo(c)) and (u==d or u in oldclo(d)) and (c,u) not in seen]
                if not lost: continue
                seen|={(c,u) for u in lost}
                print(f'| `{label(c)}` | {", ".join(label(u) for u in lost)} | `{label(d)}` → `{label(x)}` | {sent} |')
        cov=seen
        print('whitelisted losses',len(white),'each under one dropped edge',len(cov&set(white)))
    if '-w' in sys.argv:
        for a,b in zip(p,p[1:]):
            sh=sorted({x.replace('ebook-app/','') for x in S[a] if ov([x],S[b])})
            print(f'    {a[3:13]}(M{cards[a]["ms"]})>{b[3:13]}(M{cards[b]["ms"]}): {"added" if (a,b) in adds else "edge"} {" ".join(sh)}')
    if '-d' in sys.argv:
        app=[c for c in O if A in cards[c]['mods']]
        print('app cards',len(app),'start earlier',sum(depth[c]<d0[c] for c in app),'all open cards earlier',sum(depth[c]<d0[c] for c in O),'of',len(O))
        import collections; F=collections.defaultdict(set)
        for c in app:
            for m in S[c]:
                if m.startswith(A+'/'): F[m[len(A)+1:]].add(c[3:9])
        for r,fs in sorted(F.items()): print('  route',r,len(fs),' '.join(sorted(fs)))
