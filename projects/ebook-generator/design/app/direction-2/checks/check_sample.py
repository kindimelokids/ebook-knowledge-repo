"""Direction 2, Part A and B: every sample figure is checked against the built pages.
The data come from sample-sheet.md (ledger, accounts, books, opening balances); the credits shown in
every frame come from a replay of that ledger. Paths are resolved from this file's location.
Usage: python3 check_sample.py [direction-2 dir]      (exit 1 when any check fails)
       python3 check_sample.py --table                 (prints the table of section 7 of sample-sheet.md)"""
import re, html, sys, glob, os, datetime as dt
HERE = os.path.dirname(os.path.abspath(__file__))
D = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].startswith('-') else os.path.join(HERE, '..')) + os.sep
NOW = dt.datetime(2026, 12, 23, 11, 0)
MON = {m: i + 1 for i, m in enumerate('Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split())}
def pdt(s):
    m = re.match(r'(\d+) (\w{3})(?: (\d+):(\d+))?$', s.strip())
    return dt.datetime(2026, MON[m.group(2)], int(m.group(1)), int(m.group(3) or 0), int(m.group(4) or 0))
# ---- the sheet
SHEET = open(D + 'sample-sheet.md').read()
def section(title):
    m = re.search(r'^## ' + re.escape(title) + r'.*?$(.*?)(?=^## |\Z)', SHEET, re.S | re.M)
    return m.group(1) if m else ''
def tables(text):
    out = []; cur = None
    for line in text.splitlines():
        if line.startswith('|'):
            cells = [c.strip() for c in line.strip().strip('|').split('|')]
            if cur is None: cur = {'head': cells, 'rows': []}
            elif set(''.join(cells)) <= set('-: '): pass
            else: cur['rows'].append(cells)
        elif cur is not None: out.append(cur); cur = None
    if cur is not None: out.append(cur)
    return out
def table_with(text, first):
    return next(t for t in tables(text) if t['head'][0].startswith(first))
USERS = [tuple(r) for r in table_with(section('Accounts and balances'), 'Account')['rows']]
BOOKS = [(r[1], r[2], '', r[3], r[4], r[5], int(r[6])) for r in table_with(section('Books, payments and windows'), '#')['rows']]
LEDGER = [tuple(r) for r in table_with(section('The credit and payment ledger'), 'Date')['rows']]
OPENING = {r[0]: (int(r[1]), int(r[2])) for r in table_with(section('Accounts and balances'), 'Opening')['rows']}
EARLY = [(pdt(r[0].split(',')[0]), int(r[1]), int(r[2])) for r in table_with(section('Accounts and balances'), 'Maya, before')['rows']]
def replay(user, at):
    """(allowance, never-expire) of a user at a moment: allowance is spent first (f09 AC16);
    a returned or granted credit never expires (f09 AC15)."""
    if user == 'maya@example.com' and at < dt.datetime(2026, 12, 17):
        st = [e for e in EARLY if e[0] <= at]
        return (st[-1][1], st[-1][2]) if st else (EARLY[0][1], EARLY[0][2])
    A, N = OPENING[user]
    for d, u, w, a, s in sorted(LEDGER, key=lambda r: pdt(r[0])):
        m = re.match(r'(\d+) credits', a)
        if u != user or not m or s != 'Done' or pdt(d) > at: continue
        n = int(m.group(1))
        if re.search(r'returned|granted|added', w): N += n
        else: take = min(n, A); A -= take; N -= n - take
    return A, N
def txt(h):
    h = re.sub(r'<style.*?</style>', '', h, flags=re.S)
    h = re.sub(r'<input[^>]*value="([^"]*)"[^>]*>', r' \1 ', h)
    h = re.sub(r'<textarea[^>]*>(.*?)</textarea>', r' \1 ', h, flags=re.S)
    h = re.sub(r'<[^>]+>', ' ', h); h = html.unescape(h); h = h.replace('\u00a0', ' ')
    return re.sub(r'\s+', ' ', h)
RAW = {}; PAGE = {}
for f in glob.glob(D + '[ab][0-9]*.html'):
    h = open(f).read(); b = os.path.basename(f)[:3]
    RAW[b] = h
    PAGE[b] = {'all': txt(h)}
    for m in re.finditer(r'<section class="state" id="s-([a-z0-9]+)".*?</section>', h, re.S):
        PAGE[b][m.group(1)] = txt(m.group(0))
def get(ref):
    b, _, st = ref.partition('#'); return PAGE[b][st or 'all']
def state_html(b, st):
    return re.search(r'<section class="state" id="s-' + st + r'".*?</section>', RAW[b], re.S).group(0)
fmt = lambda d: f'{d.day} {d.strftime("%b")} {d:%H:%M}'
fmtd = lambda d: f'{d.day} {d.strftime("%b")}'
rows=[]   # (figure, value, where, ok)
def has(fig,val,refs,regex=False):
    ok=True; bad=[]
    for r in refs:
        t=get(r)
        hit = re.search(val,t) if regex else (val in t)
        if not hit: ok=False; bad.append(r)
    rows.append((fig,val,', '.join(refs),ok,bad))
def lacks(fig,val,refs,regex=False):
    ok=True; bad=[]
    for r in refs:
        t=get(r)
        hit = re.search(val,t) if regex else (val in t)
        if hit: ok=False; bad.append(r)
    rows.append((fig,'absent: '+val,', '.join(refs),ok,bad))
ALL=['b%02d'%i for i in range(1,21)]
# ---- balance of maya: 42 = allowance 4 + never expire 38 (replayed below)
has('Maya balance','Balance 42 credits',['b07#success'])
has('Maya allowance left','Plan allowance 4 ends 12 Jan',['b07#success'])
has('Maya never-expire','Never expire 38',['b07#success'])
has('Plan card allowance','4 left',['b04#progress']); has('Plan ending allowance','4 credits left',['b04#ending'])
has('Paused: credits kept','38 credits that never expire',['b04#paused'])
has('Topbar before the plan, 12 Dec (credits that never expire then)',r'15 credits English',['b04#empty','b04#loading'],True); has('Topbar with the allowance removed, now',r'38 credits English',['b04#paused','b04#recov'],True)
has('Balance after subscribing on 12 Dec (15 + 40)','now 55',['b04#success']); has('Balance today in the topbar',r'42 credits English',['b04#progress','b03#recov','b07#progress'],True)
has('Pack on top of 42','now 102 credits',['b03#success']); has('Admin grant on top of 42','balance is now 52',['b14#granted'])
# ---- the ledger, replayed: allowance, never-expire and total, now and in every dated frame
NOWBAL = {u[0]: int(u[3]) for u in USERS}
for u in OPENING:
    A, N = replay(u, NOW)
    rows.append((f'Replay {u}: balance now', f'allowance {A} + never expire {N} = {A+N}; B14 shows {NOWBAL[u]}', 'sheet ledger, B14 balance', A + N == NOWBAL[u], []))
A, N = replay('maya@example.com', NOW)
has('Replay Maya: allowance now (B07, B04)', f'Plan allowance {A} ends 12 Jan', ['b07#success'])
has('Replay Maya: never-expire now (B07)', f'Never expire {N}', ['b07#success'])
has('Replay Maya: B04 plan card allowance', f'{A} left', ['b04#progress']); has('Replay Maya: B04 ending allowance', f'{A} credits left', ['b04#ending'])
has('Replay Maya: B04 paused keeps the never-expire part', f'{N} credits that never expire', ['b04#paused'])
has('Ledger count in B16', f'{len(LEDGER)} entries', ['b16#success']); has('Ledger count on the home', f'{len(LEDGER)} entries', ['b11#success'])
has('Accounts count', '5 accounts', ['b14#success', 'b11#success']); has('Books count', f'{len(BOOKS)} books', ['b14#success', 'b11#success'])
for u in USERS:
    n = sum(1 for b in BOOKS if b[0] == u[0]); rows.append((f'Books of {u[0]}', f'{n} = column {u[5]}', 'sheet books, accounts', n == int(u[5]), []))
# ---- plan and renewal
has('Plan paid 12 Dec, month 12 Dec to 12 Jan','Plan month: 12 Dec to 12 Jan',['b06#success']); has('Plan receipt date','12 Dec 2026',['b06#success']); has('Pack receipt date','12 Nov 2026',['b06#success']); has('Book receipt date','21 Dec 2026',['b06#success'])
has('Payments list dates','12 Dec Plan month ₹ 399',['b07#success']); has('Renewal','Next renewal 12 Jan',['b04#progress','b04#success']) ; has('Renewal on the account','renews 12 Jan',['b14#success'])
lacks('Old plan dates','28 Nov',ALL); lacks('Old renewal date',r'(renew|Renewal|Ends on)[^.]{0,30}28 Dec',ALL,True)
lacks('Price change on 20 Dec only on the sheet','₹ 449',ALL)
# ---- fix windows = delivery + 168 h
W=[('Weekend sourdough',dt.datetime(2026,12,21,14,30),['b08#progress','b09#success']),
   ('The Hindi book',dt.datetime(2026,12,10,15,0),['b08#progress','b09#fatalr']),
   ('Growing vegetables',dt.datetime(2026,12,1,14,30),['b08#recov'])]
for n,dl,refs in W:
    e=dl+dt.timedelta(hours=168); s=fmt(e)
    if n=='Growing vegetables': s=f'{e.day} {e.strftime("%b")} 2026, {e:%H:%M}'
    has(f'Book window end: {n} (delivered {fmt(dl)} + 168 h)',s,refs)
rw=dt.datetime(2026,12,20,18,10); has('Rewrite window end: chapter 2 of the Hindi book (20 Dec 18:10 + 168 h)',fmt(rw+dt.timedelta(hours=168)),['b08#progress','b09#fatalr'])
rw2=dt.datetime(2026,12,5,10,40); has('Rewrite window end: chapter 2 of Growing vegetables (5 Dec 10:40 + 168 h)',fmt(rw2+dt.timedelta(hours=168)),['b15#success','b15#o4'])
lacks('No stale "window is open" on the 5 Dec rewrite','window is open',['b15#success','b15#progress'])
# ---- amounts
has('Standard 24 to 100 = ₹ 149','₹ 149',['b01#success','b05#empty','b06#success','b07#success','b09#fatalm','b15#o2']); has('Pack 60 = ₹ 499','₹ 499',['b01#success','b03#list','b05#pack','b07#progress']); has('Pack 60 = 499 in the admin form','60 499 6.99',['b12#success'])
has('Plan = ₹ 399','₹ 399',['b01#success','b04#progress','b06#success']); has('Premium 120 pages paid 18 credits','18 credits',['b15#success','b15#o1','b17#success'])
has('Urdu book 9 credits in the failure frame','9 credits',['b09#fatal']); has('Hindi rewrite 8 credits in the failure frame','8 credits',['b09#fatalr'])
lacks('B09 A does not claim 18 credits','18 credits',['b09#fatal'])
has('Too-old refund: Basic ₹ 99 paid 2 Jun','₹ 99, 2 Jun',['b15#o3']); has('Sana joined 2 Jun','2 Jun',['b14#success'])
has('B17 Empty: a chosen order with no costs','Chess for beginners.*Ended, credits returned.*No costs yet ₹ 0.00 Total cost ₹ 0.00',['b17#empty'],True)
has('A11: Chess is an ended order with no file','Chess for beginners.*no file.*Nothing to download',['a11#success'],True)
lacks('Chess is not a book in B14','Chess for beginners',['b14#success','b14#empty'])
has('B12 Standard 101 to 150 in force since 23 Dec (was 179)','Standard 101 to 150 pages 199 2.49 in force since 23 Dec \\(was ₹ 179 and \\$ 2.29 ?\\)',['b12#progress','b12#recov','b12#success','b12#phone'],True)
has('B08 Hindi book history shows v1 and v2','v1 · Order · 10 Dec v2 · Rewrite with AI · 20 Dec',['b08#progress','b08#phone'])
has('B08 Refused: Hindi rewrite window closed, 8 credits back','8 credits for the rewrite of chapter 2 of the Hindi book came back on 23 Dec 06:10',['b08#recov'])
lacks('B08 Refused names no window of another book','until 27 Dec 18:10',['b08#recov'])
# ---- names, counts
lacks('Old title','Soil basics',ALL); lacks('Latin Hindi title','Kheti ki',ALL); lacks('Chess under an admin fix','Chess for beginners (admin',ALL)
lacks('Pay screens use the sourdough, not the 120-page book','Growing vegetables',['b05#empty','b05#success','b05#progress','b06#success'])
has('Overdue count','2 orders or fixes, 1 file',['b11#success']); has('Overdue list count','(2)',['b18#progress']); has('Findings count','Findings: 1',['b11#progress']); has('Finding date','2 Jun',['b19#success'])
has('Free sign-up credits (current setting)','20 free credits',['b11#success']); has('Wordings','27 wordings, 4 waiting',['b11#success']); has('Wordings waiting','Translations waiting for you (4)',['b20#progress'])
has('Running rewrite is the chapter 4 one, 8 credits','chapter 4 started 23 Dec 10:58',['b15#progress']); has('Running rewrite in the ledger','23 Dec 10:58 maya@example.com Credits spent: rewrite, chapter 4',['b16#success'])
has('Costs total with the running rewrite','₹ 39.30',['b17#success']); has('Credits paid total','39 credits',['b17#success'])
has('Sourdough fix running (B09, B11, B18)','23 Dec 10:20',['b09#progress','b11#progress','b18#progress'])


# ---- a small HTML tree (text and attributes), for frames, cards and links
from html.parser import HTMLParser
VOID = {'br', 'img', 'input', 'hr', 'meta', 'link', 'path', 'circle', 'rect', 'line', 'polyline', 'ellipse', 'polygon', 'use'}
class Node:
    def __init__(s, tag, attrs, parent):
        s.tag = tag; s.attrs = dict(attrs); s.parent = parent; s.kids = []
        s.cls = (s.attrs.get('class') or '').split()
        if parent: parent.kids.append(s)
class TreeP(HTMLParser):
    def __init__(s): super().__init__(convert_charrefs=True); s.root = Node('#root', [], None); s.cur = s.root
    def handle_starttag(s, tag, attrs):
        n = Node(tag, [(k, v or '') for k, v in attrs], s.cur)
        if tag not in VOID: s.cur = n
    def handle_startendtag(s, tag, attrs): Node(tag, [(k, v or '') for k, v in attrs], s.cur)
    def handle_endtag(s, tag):
        c = s.cur
        while c is not s.root and c.tag != tag: c = c.parent
        if c is not s.root: s.cur = c.parent
    def handle_data(s, d):
        n = Node('#text', [], s.cur); n.data = d
def tree(h):
    p = TreeP(); p.feed(re.sub(r'<style.*?</style>', '', h, flags=re.S)); return p.root
def walk(n):
    yield n
    for k in n.kids: yield from walk(k)
def text_of(n):
    out = []
    for x in walk(n):
        if x.tag == '#text': out.append(x.data)
        elif x.tag == 'input' and x.attrs.get('value'): out.append(' ' + x.attrs['value'] + ' ')
    return re.sub(r'\s+', ' ', html.unescape(' '.join(out))).strip()
def with_class(n, c): return [x for x in walk(n) if c in x.cls]
SECS = lambda b: [(m.group(1), m.group(0)) for m in re.finditer(r'<section class="state" id="s-([a-z0-9]+)".*?</section>', RAW[b], re.S)]
def frames_of(b):
    return [(sid, fr) for sid, sh in SECS(b) for fr in with_class(tree(sh), 'frame')]

# ---- m4/m5: the credits in every frame come from the replay of the frame's own account; dated frames are
# listed in the sheet; an alternative frame says so on the page and in the sheet; a phone-only frame is the phone account
S6 = section('Frames that are not')
RENEW = (lambda m: dt.datetime(2027 if MON[m.group(2)] < 12 else 2026, MON[m.group(2)], int(m.group(1)), 0, 0))(re.search(r'next renewal is (\d+) (\w{3})', SHEET))
def cap_of(b, sid):
    m = re.search(r'<p class="cap">(.*?)</p>', state_html(b, sid), re.S); return txt(m.group(1)) if m else ''
pages_user = []
for b in sorted(RAW):
    fl = [(sid, fr) for sid, fr in frames_of(b) if 'data-user' in fr.attrs]
    if not fl: continue
    bad = []; dated = set(); skipped = 0
    for sid, fr in fl:
        at = dt.datetime.strptime(fr.attrs['data-at'], '%Y-%m-%dT%H:%M'); u = fr.attrs['data-user']; basis = fr.attrs['data-basis']
        isalt = fr.attrs.get('data-alt') == '1'
        shown = int(fr.attrs['data-credits'])
        pill = [x for x in walk(fr) if 'bal' in x.cls and 'pill' in x.cls]
        seen = int(re.search(r'\d+', text_of(pill[0])).group(0)) if pill else None
        if seen != shown: bad.append(f'{sid}: topbar shows {seen}, data says {shown}'); continue
        if at != NOW or isalt: dated.add((at, isalt))
        cap = cap_of(b, sid)
        if at != NOW and fmt(at) not in cap: bad.append(f'{sid}: drawn on {fmt(at)} but the caption does not say so')
        if isalt != ('An alternative' in cap): bad.append(f'{sid}: alternative flag {isalt} and caption disagree')
        if basis.startswith('alt:') and not isalt: bad.append(f'{sid}: basis {basis} and alternative flag {isalt} disagree')
        if sid in ('sms', 'phoneonly'):
            if not u.startswith('+'): bad.append(f'{sid}: a phone-only frame is tagged as {u}, not a phone-only account')
        if u not in OPENING: skipped += 1; continue
        A_, N_ = replay(u, at); nowA, nowN = replay(u, NOW)
        exp = A_ + N_ if basis == 'total' else N_ if basis == 'never' else int(basis.split(':')[1]) + A_ + N_ if basis.startswith('alt:') else nowA + nowN + int(basis.split('+')[1])
        if exp != shown: bad.append(f'{sid}: shows {shown}, replay of {u} at {fmt(at)} gives {exp}')
        if b == 'b04' and sid in ('paused', 'recov') and at < RENEW: bad.append(f'{sid}: a failed renewal is drawn on {fmt(at)}, before the first renewal on {fmt(RENEW)}')
    rows.append((f'Credits in every frame of {b.upper()} match the ledger replay', f'{len(fl)} frames, {skipped} of other or new accounts', b, not bad, bad))
    for at, isalt in sorted(dated):
        ok = any(b.upper() in l and fmt(at) in l and (not isalt or 'alternative' in l) for l in S6.splitlines())
        rows.append((f'{b.upper()} frame dated {fmt(at)}{" (an alternative)" if isalt else ""} is listed in the sheet', f'{b.upper()} and {fmt(at)}{" and the word alternative" if isalt else ""} on one line of section 6', b, ok, []))
# ---- m5: an A10 frame shows an order in the state the sheet has it in at the frame's moment
STORY = {}
DT = r'\d+ \w{3}(?: \d+:\d+)?'
for r in table_with(section('Books, payments and windows'), 'Book')['rows']:
    ds = re.findall(DT, r[1]); dl = re.findall(DT, r[2]); en = re.search(r'on (' + DT + r') the \d+ credits came back', r[4])
    if ds: STORY[re.sub(r' \(.*', '', r[0])] = (pdt(ds[-1]), pdt(dl[0]) if dl else None, pdt(en.group(1)) if en else None)
A10KIND = {'loading': 'making', 'progress': 'making', 'phone': 'making', 'attempt': 'making', 'preview': 'making', 'recov': 'making', 'sour': 'making', 'success': 'ready', 'fatal': 'ended', 'fatalm': 'ended', 'fatalz': 'ended'}
for sid, fr in frames_of('a10'):
    if sid not in A10KIND or 'data-user' not in fr.attrs: continue
    at = dt.datetime.strptime(fr.attrs['data-at'], '%Y-%m-%dT%H:%M'); k = A10KIND[sid]
    title = re.search(r'Topic (.+?) Type', text_of(fr)).group(1); paid, deliv, ended = STORY[title]
    if fr.attrs.get('data-alt') == '1': continue   # an alternative says so on the page and in the sheet (checked above)
    ok = (paid <= at and (deliv is None or at < deliv)) if k == 'making' else (deliv is not None and at >= deliv) if k == 'ready' else (ended is not None and at >= ended)
    rows.append((f'A10 #{sid}: order status: {title} is in the state its frame shows ({k}) on {fmt(at)}', f'paid {fmt(paid)}' + (f', delivered {fmt(deliv)}' if deliv else '') + (f', ended {fmt(ended)}' if ended else ''), f'a10#{sid}', ok, []))
# ---- m5: the running rewrite on the sheet is chapter 4 of Growing vegetables (3 versions, so a rewrite that ends makes version 4)
has('A16 progress is the running rewrite: chapter 4', 'Rewriting chapter 4 Growing vegetables on a balcony · started 23 Dec 10:58', ['a16#progress'])
lacks('A16: no frame rewrites chapter 2 (that rewrite is the 5 Dec one)', '[Cc]hapter 2', ['a16'], True)
has('A16 success: version 4', 'Chapter 4 rewritten: version 4', ['a16#success'])
# ---- m5: My Library lists the same items in every state and language at one moment (books, ended orders, previews)
LISTED = [(r[0], pdt(r[2])) for r in table_with(section('Books, payments and windows'), 'Listed item')['rows']]
for sid, sh in SECS('a11'):
    for fr in with_class(tree(sh), 'frame'):
        if fr.attrs.get('data-user') != 'maya@example.com' or sid in ('loading', 'empty', 'recov', 'fatal'): continue
        at = dt.datetime.strptime(fr.attrs['data-at'], '%Y-%m-%dT%H:%M')
        want = sorted(n for n, f in LISTED if f <= at); got = sorted(text_of([h for h in walk(c) if h.tag == 'h3'][0]) for c in with_class(fr, 'book'))
        rows.append((f'A11 #{sid} lists the same items as the sheet at {fmt(at)}', f'{len(want)} items: ' + ', '.join(want), f'a11#{sid}', got == want, [f'got {len(got)}: ' + ', '.join(got)] if got != want else []))
# ---- m4: every book of Maya is in My Library, with its version count, in every state that lists books
MAYA = [b for b in BOOKS if b[0] == 'maya@example.com' and b[5] != 'Being made']
for sid in ('progress', 'success', 'urdu', 'phone'):
    cards = [c for c in with_class(tree(state_html('a11', sid)), 'book')]
    titles = {text_of([h for h in walk(c) if h.tag == 'h3'][0]): c for c in cards}
    miss = [b[1] for b in MAYA if b[1] not in titles]
    rows.append((f'A11 #{sid}: every one of Maya\'s {len(MAYA)} books is listed', ', '.join(b[1] for b in MAYA), f'a11#{sid}', not miss, miss))
    wrong = []
    for b in MAYA:
        c = titles.get(b[1])
        if c is None: continue
        v = len(with_class(c, 'vrow')); mm = re.search(r'(\d+) (?:versions?|ورژن)', text_of(c))
        if sid == 'progress' and b[1] == 'Weekend sourdough':   # drawn on 21 Dec 14:10: still being made, no version yet
            if v != 0 or 'Being made' not in text_of(c): wrong.append(f'{b[1]}: should be being made, no version')
            continue
        if v != b[6] or not mm or int(mm.group(1)) != b[6]: wrong.append(f'{b[1]}: {v} rows, says {mm.group(1) if mm else None}, sheet {b[6]}')
    rows.append((f'A11 #{sid}: version rows and stated counts match the sheet', ', '.join(f'{b[6]}' for b in MAYA), f'a11#{sid}', not wrong, wrong))
# ---- m4: Chess is an order: its cover says so (not "Book")
for sid in ('success', 'phone'):
    cards = [c for c in with_class(tree(state_html('a11', sid)), 'book') if 'Chess for beginners' in text_of(c)]
    cv = [text_of(with_class(c, 'cover')[0]) for c in cards]
    rows.append((f'A11 #{sid}: Chess cover tile says Order', 'Order', f'a11#{sid}', bool(cv) and all(x == 'Order' for x in cv), cv))
# ---- m4: spec ids stay out of the frames (the scope is the whole frame, whatever is inside it)
for b in sorted(RAW):
    ft = ' '.join(text_of(fr) for _, fr in frames_of(b))
    hits = re.findall(r'\b(?:AC\d+|f\d\d (?:AC|States)|F\d{1,2}\.\d\d)', ft)
    rows.append((f'No spec ids inside the frames of {b.upper()}', f'{len(ft)} characters scanned', b, not hits, hits[:3]))
# ---- m4: no break opportunity before punctuation that follows a date or number span
for b in sorted(RAW):
    fh = ' '.join(m.group(0) for _, sh in SECS(b) for m in re.finditer(r'<span class="ltr">[^<]*</span>[,.;:]', sh))
    css = re.search(r'<style>(.*?)</style>', RAW[b], re.S).group(1)
    ok = (not fh) or bool(re.search(r'span\.ltr\{display:inline;', css))
    if fh: rows.append((f'{b.upper()}: a comma after a number span cannot start a line', 'span.ltr is inline, not inline-block', b, ok, []))
# ---- m3 ripple checks (kept)
FILES = lambda b: RAW[b]
b14 = RAW['b14']; ok = True; bad = []
for sid, sh in SECS('b14'):
    t = txt(sh)
    for mm in re.finditer(r'maya@example\.com 14 Oct English (\d+) credits \S+ (\d+)', t):
        if mm.group(2) != '4': ok = False; bad.append(sid + ':' + mm.group(2))
    for mm in re.finditer(r'Books (\d+)', t):
        if mm.group(1) != '4': ok = False; bad.append(sid + ':detail ' + mm.group(1))
rows.append(('B14 every state: Maya has 4 books', '4 in each user row and detail', 'b14, all states', ok, bad))
for d_, u_, w_, a_, s_ in LEDGER:
    if 'Chess for beginners' in w_ and u_ == 'maya@example.com':
        has(f'B16: the sheet ledger entry of {d_} (Chess) is in B16', f'{d_} {u_} {w_} {a_}', ['b16#success'])
n_rows = len(re.findall(r'<tr><td>', state_html('b16', 'success')))
rows.append(('B16: table rows equal the sheet ledger', f'{len(LEDGER)} = {n_rows} rows', 'b16#success', n_rows == len(LEDGER), []))
has('B16 carries the entry count', f'{len(LEDGER)} entries from 17 Dec 00:00', ['b16'])
has('B08 Hindi book has v1 and v2 like A11', 'v1 · Order · 10 Dec v2 · Rewrite with AI · 20 Dec', ['b08#progress'])
class Lk:
    pass
def target_text(h):
    f, _, st = h.partition('#s-'); b = f[:3]
    if not st: return txt(RAW[b])
    m = re.search(r'<section class="state" id="s-' + st + '".*?</section>', RAW[b], re.S); return txt(m.group(0)) if m else ''
for sid, sh in SECS('a11'):
    for c in with_class(tree(sh), 'book'):
        h3 = [h for h in walk(c) if h.tag == 'h3']
        title = text_of(h3[0]) if h3 else ''
        for a in [x for x in walk(c) if x.tag == 'a' and x.attrs.get('href', '').startswith(('a10', 'a12'))]:
            h = a.attrs['href']
            if 'Growing herbs' in title: continue
            rows.append((f'A11 #{sid} link "{title}" -> {h} is about the same order', title, h, title in target_text(h), []))
has('B13 retired style: short pill', 'Retired Books already made keep it', ['b13#success'])
lacks('B13: the long pill is gone', 'Retired: books keep it', ['b13#success'])
lacks('Credit order never "Refunded in full"', 'Refunded in full', ['b17#empty'])
has('B17 Empty calls Chess an order, not a book', 'Book or order Chess for beginners (maya@example.com), order', ['b17#empty'])
has('B17 Empty header says order', 'Order by maya@example.com. No book was made.', ['b17#empty'])
has('A11 Chess row: order ended, credits returned', 'Chess for beginners Order ended, no book was made · no file Credits returned', ['a11#success'])
lacks('A11 Chess row not called Refunded', 'Chess for beginners Order ended, no book was made · no file Refunded', ['a11#success'])

bad=[r for r in rows if not r[3]]
if __name__=='__main__' and '--table' in sys.argv:   # the table of section 7 of sample-sheet.md (repeated rows are grouped)
    esc = lambda s: str(s).replace('|', '\\|')
    GROUPS = [(r'^Credits in every frame of (\w+)', 'Credits in every frame of (all pages) match the replay of the frame\'s own account', 'each page'),
              (r'^No spec ids inside the frames of (\w+)', 'No spec ids inside the frames of (all pages)', 'each page'),
              (r'^(\w+): a comma after a number span', 'A comma after a number span cannot start a line (span.ltr is inline)', 'each page'),
              (r'^(\w+) frame dated .* is listed in the sheet', 'Every frame that is not "now" or is an alternative is listed in section 6', 'each page'),
              (r'^(A10 #\w+): order status', 'A10: every real frame shows its order in the state the sheet has at the frame\'s moment', 'a10'),
              (r'^(A11 #\w+) lists the same items', 'A11: every state lists the same items as the sheet at its moment', 'a11'),
              (r'^(A11 #\w+): every one of Maya', 'A11: every one of Maya\'s 4 books is listed', 'a11'),
              (r'^(A11 #\w+): version rows', 'A11: version rows and stated counts match the sheet', 'a11')]
    out = []; seen = {}
    for r in rows:
        for pat, name, where in GROUPS:
            m = re.match(pat, r[0])
            if m:
                if name not in seen: seen[name] = [name, [], where, True]; out.append(seen[name])
                seen[name][1].append(m.group(1)); seen[name][3] &= r[3]; break
        else: out.append([r[0], r[1], r[2], r[3]])
    print('| Figure | Value | Where | Result |\n|---|---|---|---|')
    for n, v, w, ok in out: print('| ' + ' | '.join([esc(n), esc(', '.join(v) if isinstance(v, list) else v), esc(w), 'agrees' if ok else 'FAILS']) + ' |')
    sys.exit(1 if bad else 0)
if __name__=='__main__':
    for r in rows:
        print(('ok  ' if r[3] else 'FAIL'),r[0],'|',r[1],'|',r[2], ('| '+'; '.join(map(str,r[4])) if r[4] else ''))
    print(len(rows),'checks,',len(bad),'failed'); sys.exit(1 if bad else 0)
