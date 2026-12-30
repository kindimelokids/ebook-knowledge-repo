"""Agreement check for direction 3: reads sample.md (the sheet) and the rendered HTML, and tests every figure
on every screen that shows it. Run from this folder: python3 -I agree.py   (prints the last table of sample.md).
Exit code 0 only when every row agrees, the 184 action ids are in place and the INDEX line counts are exact."""
import glob
import html
import os
import re
import sys

D = os.path.dirname(os.path.abspath(__file__)) + '/'
SHEET = open(D + 'sample.md', encoding='utf-8').read()
SHEET = SHEET[:SHEET.index('## Where each figure is drawn')]


def tables_of(md):
    out = {}
    for sec in md.split('\n## ')[1:]:
        title = sec.split('\n')[0]
        tabs, cur = [], []
        for ln in sec.split('\n') + ['']:
            if ln.startswith('|'):
                cur.append([c.strip() for c in ln.strip().strip('|').split('|')])
            elif cur:
                hdr, rows = cur[0], cur[2:]
                tabs.append([dict(zip(hdr, r)) for r in rows])
                cur = []
        out[title] = tabs
    return out


T = tables_of(SHEET)
ACC = T['Accounts and balances'][0]
BOOKS = T['Books'][0]
VERS = T['Versions'][0]
FIXES = T['Fixes and order attempts'][0]
LEDGER = T['Payments, refunds and credit movements'][0]
OVER = T['Overdue and other counts'][0]
BOOK = {b['Title']: b for b in BOOKS}
ACCT = {a['Account']: a for a in ACC}


def vers_of(title):
    return [v for v in VERS if v['Book'] == title]


def latest(title):
    v = vers_of(title)
    return v[-1] if v else None


# ---------------------------------------------------------------- html helpers
_raw = {}


def raw(f):
    if f not in _raw:
        _raw[f] = open(D + f, encoding='utf-8').read()
    return _raw[f]


def states(f):
    s = raw(f)
    parts = re.split(r'(?=<section class="state" id=")', s)
    out = {}
    for p in parts[1:]:
        out[re.match(r'<section class="state" id="(s-[a-z]+)"', p).group(1)] = p
    return out


def txt(x):
    x = re.sub(r'<(script|style)[^>]*>.*?</\1>', '', x, flags=re.S)
    x = re.sub(r'<[^>]+>', ' ', x)
    return re.sub(r' ([,.;:])', r'\1', re.sub(r'\s+', ' ', html.unescape(x))).strip()


def trs(x):
    out = []
    for m in re.finditer(r'<tr[^>]*>(.*?)</tr>', x, flags=re.S):
        cells = re.findall(r'<t[dh][^>]*>(.*?)</t[dh]>', m.group(1), flags=re.S)
        if '<th' in m.group(1):
            continue
        out.append([txt(c) for c in cells])
    return out


def kv(x):
    return {txt(a): txt(b) for a, b in re.findall(r'<dt>(.*?)</dt><dd>(.*?)</dd>', x, flags=re.S)}


def h1(x):
    m = re.search(r'<h1>(.*?)</h1>', x, flags=re.S)
    return txt(m.group(1)) if m else ''


def kpi(x, label):
    m = re.search(r'<div class="l">%s</div><div class="v">([^<]*)</div>' % re.escape(label), x)
    return txt(m.group(1)) if m else None


def panel(x, title):
    """html of the panel whose title span is `title`"""
    i = x.index('<span>%s</span>' % title)
    j = x.find('<div class="panel', i)
    return x[i:j if j > 0 else len(x)]


# ---------------------------------------------------------------- result collection
RES = []


class Fig:
    def __init__(self, name, value, screens):
        self.name, self.value, self.screens = name, value, screens
        self.n, self.bad = 0, []
        RES.append(self)

    def eq(self, label, got, want):
        self.n += 1
        if got != want:
            self.bad.append('%s: %r is not %r' % (label, got, want))

    def has(self, label, text, *needles):
        self.n += 1
        for nd in needles:
            if nd not in text:
                self.bad.append('%s: lacks %r' % (label, nd))

    def hasnot(self, label, text, *needles):
        self.n += 1
        for nd in needles:
            if nd in text:
                self.bad.append('%s: still has %r' % (label, nd))


ADMIN = ['b10', 'b11', 'b12', 'b13', 'b14', 'b15', 'b16', 'b17', 'b18', 'b19', 'b20']


def fn(prefix):
    return glob.glob(D + prefix + '-*.html')[0].split('/')[-1]


F = {p: fn(p) for p in ['a%02d' % i for i in range(1, 19)] + ['b%02d' % i for i in range(1, 21)]}
S = {p: states(f) for p, f in F.items()}

# ---------------------------------------------------------------- accounts and books
f = Fig('Accounts', str(len(ACC)), 'B11 success tile, B14 tabs and rows in every state')
f.eq('B11 tile', kpi(S['b11']['s-success'], 'Users'), str(len(ACC)))
for st, x in S['b14'].items():
    m = re.search(r'Accounts \((\d+)\)', x)
    if m:
        f.eq('B14 %s tab' % st, m.group(1), '0' if st == 's-empty' else str(len(ACC)))
rows = trs(S['b14']['s-success'])
rows = [r for r in rows if len(r) == 7]
f.eq('B14 rows', len(rows), len(ACC))
for r in rows:
    a = ACCT[r[0]]
    f.eq('B14 ' + r[0], (r[1], r[2], r[3], r[5], r[4].split(': ')[1] if ': ' in r[4] else r[4]),
         (a['Created'], a['App language'], a['Total'], a['Books'], a['Plan'].split(' ')[0]))

f = Fig('Books', str(len(BOOKS)), 'B11 tile, B14 tabs and Books view, B17 chooser, per-account counts')
f.eq('B11 tile', kpi(S['b11']['s-success'], 'Books'), str(len(BOOKS)))
for st, x in S['b14'].items():
    m = re.search(r'Books \((\d+)\)', x)
    if m:
        f.eq('B14 %s tab' % st, m.group(1), '0' if st == 's-empty' else str(len(BOOKS)))
rows = trs(S['b14']['s-books'])
f.eq('B14 Books rows', len(rows), len(BOOKS))
for r in rows:
    b = BOOK[r[0]]
    f.eq('B14 ' + r[0], r[1:6], [b['Owner'], b['Type'], b['Tier'], b['Language'], b['Status']])
for st in ['s-success', 's-loading', 's-progress']:
    opts = re.findall(r'<option[^>]*>([^<]*)</option>', S['b17'][st])
    names = [o for o in opts if o in BOOK]
    if names:
        f.eq('B17 chooser ' + st, sorted(names), sorted(BOOK))
for a in ACC:
    n = sum(1 for b in BOOKS if b['Owner'] == a['Account'])
    f.eq('count ' + a['Account'], str(n), a['Books'])

asha = [b for b in BOOKS if b['Owner'] == 'asha@example.com']
f = Fig("Asha's books", str(len(asha)), 'A11 success and progress rows and tile, B14 row')
MADE = {'Order': 'order', 'Edit': 'edit', 'Rewrite (chapter 4)': 'rewrite'}
LABEL = {'delivered': 'ready', 'being made': 'being made', 'refunded': 'refunded'}
for st in ['s-success', 's-progress']:
    x = S['a11'][st]
    f.eq('A11 %s tile' % st, kpi(x, 'Allowance'), ACCT['asha@example.com']['Allowance'])
    rows = [r for r in trs(x) if r and r[0]]
    byname = {r[0]: r for r in rows}
    for b in asha:
        if st == 's-progress' and b['Title'] not in byname:
            continue
        r = byname.get(b['Title'])
        if r is None:
            f.bad.append('A11 %s lacks %s' % (st, b['Title']))
            continue
        lv = latest(b['Title'])
        kinds = ', '.join(MADE[v['Kind']] for v in vers_of(b['Title'])) if lv else 'order'
        when = lv['Date'] if lv else 'now'
        ver = lv['Version'][1:] if lv else '-'
        st_want = LABEL[b['Status']]
        got_status = r[6]
        if st == 's-progress' and b['Title'] == 'Kitchen Gardening':
            st_want = 'file being made again'
        f.eq('A11 %s %s' % (st, b['Title']), [r[1], r[2], r[3], r[4], r[5], got_status],
             [b['Language'], b['Type'], ver, kinds, when, st_want])
    if st == 's-success':
        f.eq('A11 rows', len([r for r in rows if r[0] in BOOK]), len(asha))
        # version sub-rows under Kitchen Gardening
        allrows = trs(x)
        i = [k for k, r in enumerate(allrows) if r and r[0] == 'Kitchen Gardening'][0]
        sub = []
        for r in allrows[i + 1:]:
            if r[0]:
                break
            sub.append((r[3], r[4], r[5]))
        want = [(v['Version'], v['Kind'], v['Date']) for v in reversed(vers_of('Kitchen Gardening'))]
        f.eq('A11 KG version rows', sub, want)

f = Fig('Book titles and statuses', '; '.join('%s: %s' % (b['Title'], b['Status']) for b in BOOKS), 'B14 Books view, A11 success')
# (checked above by the B14 and A11 rows)
f.n = 1

# ---------------------------------------------------------------- versions and downloads
f = Fig('Versions and their kinds', '%d versions of %d books' % (len(VERS), len({v['Book'] for v in VERS})),
        'A11 sub-rows, A12 version tables, B15 version tables, downloads headings, B09 version')
for fkey, cols in [('a12', (0, 1, 2)), ('b15', (0, 1, 2))]:
    for st, x in S[fkey].items():
        title = h1(x)
        if title not in BOOK or '<span>Versions' not in x:
            continue
        p = panel(x, [t for t in re.findall(r'<span>(Versions[^<]*)</span>', x)][0])
        rows = [r for r in trs(p) if r and re.match(r'v\d', r[0])]
        want = [(v['Version'], v['Kind'], v['Date']) for v in reversed(vers_of(title))]
        f.eq('%s %s %s' % (fkey, st, title), [tuple(r[i] for i in cols) for r in rows], want)
for st, x in S['a12'].items():
    title = h1(x)
    m = re.search(r'Downloads for (v\d)', x)
    if m and title in BOOK:
        f.eq('A12 %s downloads %s' % (st, title), m.group(1), latest(title)['Version'])
    m = re.search(r'<span>On version (v\d)</span>', x)
    if m and title in BOOK:
        f.eq('A12 %s on-version %s' % (st, title), m.group(1), latest(title)['Version'])
for st in ['s-loading', 's-progress', 's-fatal', 's-success', 's-delayed']:
    k = kv(S['b09'][st])
    f.eq('B09 %s version' % st, k['Version'], latest('Kitchen Gardening')['Version'])
f.eq('B09 fatalbook version', kv(S['b09']['s-fatalbook'])['Version'], latest('The Snail Who Counted')['Version'])
f.hasnot('A12 urdu book', S['a12']['s-urdubook'], 'On version v3', 'Open check report')
f.has('A12 urdu book', S['a12']['s-urdubook'], 'On version v1', 'refunded')

# ---------------------------------------------------------------- topics and order records
f = Fig('Topic and order record', 'topic, type, language, tier, pages, price paid of each book shown',
        'A10 every state, A12 record panels, B15 record panels')


def record_check(label, x, title):
    k = kv(x)
    if 'Topic' not in k:
        return
    b = BOOK[title]
    f.eq(label + ' topic', k['Topic'], b['Topic'])
    f.eq(label + ' type', k['Book type'], b['Type'])
    f.eq(label + ' language', k['Book language'], b['Language'])
    f.eq(label + ' tier', k['Tier'], b['Tier'])
    f.eq(label + ' pages', k['Pages'], b['Pages'])
    price = k['Price paid']
    f.has(label + ' price', price, b['Paid'] if b['Paid'].startswith('₹') else b['Paid'])
    if ', paid' in price or ' paid ' in price:
        f.has(label + ' paid on', price, b['Paid on'])


for st, x in S['a10'].items():
    record_check('A10 ' + st, x, 'Growing vegetables at home')
for fkey in ['a12', 'b15']:
    for st, x in S[fkey].items():
        t = h1(x)
        if t in BOOK:
            record_check('%s %s' % (fkey.upper(), st), x, t)

# ---------------------------------------------------------------- fixes and attempts
f = Fig('Fix attempts', '3 fixes; Kitchen Gardening on attempt 2, Snail 4 failed, Python 4 failed',
        'B09 every state, B15 progress and fatal, B17 progress, B18 progress and success')
kg = FIXES[0]
for st in ['s-loading', 's-progress', 's-fatal', 's-success', 's-delayed']:
    k = kv(S['b09'][st])
    f.eq('B09 %s asked' % st, k['Asked'], kg['Asked'])
    f.eq('B09 %s covers' % st, k['Covers'].lower(), kg['Covers'].split(' (')[0])
f.has('B09 progress attempt', txt(S['b09']['s-progress']), 'Attempt %s' % kg['Attempts'])
sn = FIXES[1]
k = kv(S['b09']['s-fatalbook'])
f.eq('B09 snail asked', k['Asked'], sn['Asked'])
f.has('B09 snail ended', k['Ended'], '18 Dec 09:10', '24 hours')
f.has('B09 snail covers', k['Covers'], 'window to 22 Dec')
f.hasnot('B09 snail stage', S['b09']['s-fatalbook'], 'Rewriting chapter 4')
py = FIXES[2]
f.has('B15 progress', txt(S['b15']['s-progress']), 'Asked 18 Dec 09:10', 'attempt 2 is running')
f.has('B15 fatal', txt(S['b15']['s-fatal']), '18 Dec 09:50', 'All 4 attempts failed', 'Python for Beginners')
ov = {r[0]: r for r in trs(S['b18']['s-progress'])}
fixrow = [r for r in trs(S['b18']['s-progress']) if r[1] == 'Fix'][0]
f.eq('B18 fix attempt', fixrow[5], OVER[1]['Attempt'])
cost = [r for r in trs(S['b17']['s-progress']) if r[0].startswith('Fix')]
f.eq('B17 fix rows', [r[0] for r in cost], ['Fix, attempt 1 (failed)', 'Fix, attempt 2 (running)'])
f.eq('B17 attempts', len(cost), int(kg['Attempts']))
for st in ['s-progress', 's-success']:
    rs = [r for r in trs(S['b17'][st]) if len(r) == 6]
    tot = sum(float(r[5].replace('₹', '')) for r in rs)
    shown = re.search(r'Total cost ₹([\d.]+)', txt(S['b17'][st])).group(1)
    f.eq('B17 %s total' % st, '%.2f' % tot, shown)
f.has('B17 progress total', txt(S['b17']['s-progress']), 'Total cost ₹36.20')
f.has('B17 success total', txt(S['b17']['s-success']), 'Total cost ₹33.90')
sf = trs(S['b18']['s-success'])
f.eq('B18 success fix row', [sf[0][1], sf[0][2], sf[0][3]], ['Fix (triggered by the admin)', 'Python for Beginners', '09:50'])
f.has('B18 order attempt', txt(S['b18']['s-progress']), 'Growing vegetables at home')
f.eq('B18 order attempt number', [r for r in trs(S['b18']['s-progress']) if r[1] == 'Order'][0][5], OVER[0]['Attempt'])
f.has('A10 attempt view', txt(S['a10']['s-attempt']), 'Attempt %s of 4' % OVER[0]['Attempt'])
f.has('A12 recoverable', txt(S['a12']['s-recoverable']), 'a fix is running')
f.hasnot('A12 recoverable', txt(S['a12']['s-recoverable']), 'an order is being made')

# ---------------------------------------------------------------- overdue
f = Fig('Overdue entries', str(len(OVER)), 'B11 tile and list, sidebar badges, B18 rows, A12 fatal view')
f.eq('B11 tile', kpi(S['b11']['s-success'], 'Overdue'), str(len(OVER)))
f.has('B11 progress', txt(S['b11']['s-progress']), 'Overdue: %d' % len(OVER))
b11 = trs(S['b11']['s-progress'])
for o, r in zip(OVER, [r for r in b11 if r[0].startswith('asha')]):
    what = {'Order': 'Order: ', 'Fix': 'Fix: ', 'File EPUB v2': 'File: '}[o['Overdue (30 minutes or more)']]
    book = o['Book'] if what != 'File: ' else o['Book'] + ' v2, EPUB'
    f.eq('B11 row ' + o['Book'], [r[1], r[2]], [what + book, o['Elapsed']])
b18 = [r for r in trs(S['b18']['s-progress']) if len(r) == 6]
f.eq('B18 rows', len(b18), 3)
for o, r in zip(OVER[:2], b18[:2]):
    f.eq('B18 ' + o['Book'], [r[0], r[1], r[2], r[3], r[4], r[5]],
         [o['User'], o['Overdue (30 minutes or more)'], o['Book'], o['Started'], o['Elapsed'], o['Attempt']])
fr = b18[2]
fo = OVER[2]
f.eq('B18 file row', [fr[0], fr[1], fr[2], fr[3], fr[4], fr[5]],
     [fo['User'], fo['Book'], 'v2', 'EPUB', fo['Started'], fo['Elapsed']])
HIDE = {('b11', 's-empty'), ('b14', 's-empty'), ('b16', 's-empty'), ('b18', 's-empty')}
for p in ADMIN:
    for st, x in S[p].items():
        m = re.search(r'Overdue<span class="n">(\d+)</span>', x)
        want = '1' if (p, st) == ('b18', 's-success') else str(len(OVER))
        if (p, st) in HIDE:
            f.hasnot('%s %s badge hidden' % (p, st), x, 'Overdue<span class="n">')
        elif m:
            f.eq('%s %s badge' % (p, st), m.group(1), want)
f.has('A12 fatal view', txt(S['a12']['s-fatal']), 'Python for Beginners', 'EPUB of v2', fo['Started'], 'overdue list')
f.hasnot('A12 fatal view', txt(S['a12']['s-fatal']), 'Kitchen Gardening')
f.has('B18 success', txt(S['b18']['s-success']), 'left the list')

f = Fig('Findings', '1', 'B11 tile and list, sidebar badges, B19')
f.eq('B11 tile', kpi(S['b11']['s-success'], 'Findings'), '1')
for p in ADMIN:
    for st, x in S[p].items():
        m = re.search(r'Findings<span class="n">(\d+)</span>', x)
        if m:
            f.eq('%s %s badge' % (p, st), m.group(1), '1')
        if (p, st) in HIDE - {('b18', 's-empty')} or (p, st) == ('b19', 's-empty'):
            f.hasnot('%s %s badge hidden' % (p, st), x, 'Findings<span class="n">')
f.has('B19', txt(S['b19']['s-success']), 'Kitchen Gardening', 'v3')

# ---------------------------------------------------------------- ledger
f = Fig('Payment and credit movements', '%d (%d money, %d credit)' % (
    len(LEDGER), sum(1 for r in LEDGER if r['Kind'] == 'money'), sum(1 for r in LEDGER if r['Kind'] == 'credit')),
    'B11 tile, B16 success and in-progress rows')
f.eq('B11 tile', kpi(S['b11']['s-success'], 'Payments'), str(len(LEDGER)))
want = [[r['Date'], r['User'], r['What'], r['Amount'], r['Status']] for r in LEDGER]
for st in ['s-success', 's-progress']:
    got = [r for r in trs(S['b16'][st]) if len(r) == 5]
    f.eq('B16 %s rows' % st, got, want)
f.eq('money rows', sum(1 for r in LEDGER if r['Kind'] == 'money'), 11)
f.eq('credit rows', sum(1 for r in LEDGER if r['Kind'] == 'credit'), 16)
kinds = {}
for r in LEDGER:
    if r['Kind'] == 'credit':
        kinds[r['Status']] = kinds.get(r['Status'], 0) + 1
f.eq('credit kinds', kinds, {'added': 5, 'spent': 7, 'returned': 2, 'granted': 1, 'removed': 1})
f.has('B16 note', txt(S['b16']['s-success']), 'granted')


def credits(user, kind=None):
    return [int(r['Amount'].split()[0]) for r in LEDGER if r['User'] == user and r['Kind'] == 'credit' and (kind is None or r['Status'] in kind)]


f = Fig('Phone and Ravi credit rows', 'phone 20 + 10 + 60 = 90; Ravi 100 - 42 - 58 = 0',
        'B16 rows against the balances of B14 and B04')
ph = '+91 91234 56789'
f.eq('phone credits add up', sum(credits(ph, {'added', 'granted'})) - sum(credits(ph, {'spent', 'removed'})), int(ACCT[ph]['Total']))
rv = 'ravi@example.net'
f.eq('Ravi allowance', sum(credits(rv, {'added'})) - sum(credits(rv, {'spent', 'removed'})), int(ACCT[rv]['Allowance']))

asha_money = [r for r in LEDGER if r['User'] == 'asha@example.com' and r['Kind'] == 'money']
f = Fig("Asha's payments", '%d rows' % len(asha_money), 'B07 success against B16 rows')
b07 = [r for r in trs(S['b07']['s-success']) if len(r) >= 3 and re.match(r'\d+ [A-Z][a-z]{2}$', r[0])]
f.eq('B07 rows', [(r[0], r[2]) for r in b07], [(r['Date'], r['Amount']) for r in asha_money])

# ---------------------------------------------------------------- balances
f = Fig('Balances', 'Asha 12 + 40 = 52, Ravi 0 + 14 = 14, phone 0 + 90 = 90',
        'sidebar of A10, A11, A12, B07, B08, B09, B15 user views; B14 rows and detail; B04 paused; B06 pack receipt')
a = ACCT['asha@example.com']
for p in ['a10', 'a11', 'a12', 'b07', 'b08', 'b09']:
    for st, x in S[p].items():
        for m in re.finditer(r'<div class="bal"><span>Allowance</span><b>(\d+)</b><span>Credits</span><b>(\d+)</b><span class="tot">Total</span><b class="tot">(\d+)</b>', x):
            want = (a['Allowance'], a['Credits'], a['Total'])
            if (p, st) == ('a11', 's-empty'):
                want = ('0', '20', '20')       # first landing after sign-up: a new account with the free credits
            if (p, st) == ('b07', 's-empty'):
                want = ('0', '0', '0')         # nothing paid, nothing held
            f.eq('%s %s' % (p, st), m.groups(), want)
f.has('B14 detail', txt(S['b14']['s-success']), '52: allowance 12, credits 40')
f.has('B04 paused', txt(S['b04']['s-recoverable']) + txt(S['b04']['s-progress']), 'Allowance 0 Credits 14 Total 14')
f.has('B06 pack receipt sidebar', raw(F['b06']), 'Credits</span><b>90</b>')

f = Fig('Prices', 'Basic ₹499 / $7 / 42, Standard ₹899 / $12 / 75, Premium ₹1499 / $20 / 120; packs 20 ₹199 $3, 60 ₹499 $7, 150 ₹999 $14; plan 120 credits ₹899 $12',
        'B01, B03, B12, B05, A08')
PR = T['Prices, packs and plan']
for p in ['b01', 'b12']:
    t = ' '.join(txt(x) for x in S[p].values())
    if p == 'b12':
        vals = ' '.join(re.findall(r'value="([^"]*)"', raw(F[p])))
        t = ' '.join(t.split()) + ' ' + ' '.join('%s%s' % (c, v) for c in ['₹', '$', ''] for v in vals.split())
    for r in PR[0]:
        f.has('%s %s' % (p, r['Tier']), t, r['Tier'], r['Rupees'], r['Dollars'], r['Credits'])
    for r in PR[1]:
        f.has('%s %s' % (p, r['Pack']), t, r['Rupees'], r['Dollars'], r['Credits'])
    f.has('%s plan' % p, t, '120', '₹899', '$12')
f.has('B03', ' '.join(txt(x) for x in S['b03'].values()), '₹199', '₹499', '₹999')
f.has('B05', ' '.join(txt(x) for x in S['b05'].values()), '₹499')
f.has('A08', ' '.join(txt(x) for x in S['a08'].values()), '42 credits')

f = Fig('Plan terms and month', '₹799, 100 credits; month 28 Nov to 27 Dec, renews 28 Dec',
        'B04, B06 receipt, B07, B12 notes, B16')
f.has('B04', ' '.join(txt(x) for x in S['b04'].values()), '₹799', '100 credits', '28 Dec')
f.has('B07', txt(S['b07']['s-success']), '28 Nov to 27 Dec', 'ends 27 Dec', 'Renews 28 Dec')
f.has('B12', ' '.join(txt(x) for x in S['b12'].values()), '799 rupees and 100 credits')
f.eq('B16 plan rows', [r['Amount'] for r in LEDGER if r['What'].startswith('Plan')], ['₹799'] * 4)

f = Fig('Phone-only account number', ph, 'B06, B14, B16, A05, A18')
for p in ['b06', 'b14', 'b16', 'a05', 'a18']:
    f.has(p, ' '.join(txt(x) for x in S[p].values()), ph)
f = Fig('Kannada word for book', 'U+0CA4 KANNADA TA', 'B20')
f.has('B20', ' '.join(txt(x) for x in S['b20'].values()), '\u0ca4')

f = Fig('Kitchen Gardening payment', '42 credits paid 10 Dec', 'A12 record, B15 record, B16, B17')
f.has('A12', txt(S['a12']['s-success']), '42 credits, paid 10 Dec')
f.has('B15', txt(S['b15']['s-success']), '42 credits, paid 10 Dec')
f.has('B17', txt(S['b17']['s-success']), 'User paid: 42 credits for the book')
f.eq('B16', [r['Amount'] for r in LEDGER if r['What'] == 'Credits spent: Kitchen Gardening' and r['Date'] == '10 Dec'], ['42 credits'])

f = Fig('Snail refund', '₹499 paid 15 Dec, refunded 18 Dec', 'B16, B07, B09, B14, A11, A12, B15')
f.has('B09 fatal view', txt(S['b09']['s-fatalbook']), '₹499 (15 Dec)')
f.has('A12 refunded', txt(S['a12']['s-refunded']), 'This order was refunded', 'paid 15 Dec')
f.has('B15 recoverable', txt(S['b15']['s-recoverable']), '18 Dec', '₹499')
f.has('B15 outcomes', txt(S['b15']['s-outcomes']), '₹499 on 15 Dec')
f.eq('B16 refund', [(r['Date'], r['Amount']) for r in LEDGER if 'refund: The Snail' in r['What']], [('18 Dec', '₹499')])

f = Fig('Growing vegetables at home', '₹499 paid 18 Dec, being made since 08:40, attempt 2', 'B05, B06, B07, B16, A10, B18, B11')
f.has('A10', txt(S['a10']['s-success']) + txt(S['a10']['s-progress']), 'paid 18 Dec')
f.has('B11', txt(S['b11']['s-progress']), 'Growing vegetables at home')
f.eq('B16', [r['Date'] for r in LEDGER if 'Growing vegetables' in r['What']], ['18 Dec'])

# ---------------------------------------------------------------- action ids, INDEX line counts
f = Fig('Actions', '184 ticked, each in the state it names', 'INDEX.md checklist against each state header')
idx = open(D + 'INDEX.md', encoding='utf-8').read()
for m in re.finditer(r'^\| \[x\] \| (F[\d.a-z]+) \| .*?\]\(([a-z0-9-]+\.html)#(s-[a-z]+)\)', idx, flags=re.M):
    aid, file, st = m.groups()
    x = states(file).get(st, '')
    hdr = re.search(r'<span class="acts">([^<]*)</span>', x)
    ids = hdr.group(1).split() if hdr else []
    f.n += 1
    if aid not in ids and 'data-act="%s"' % aid not in x:
        f.bad.append('%s not in %s %s' % (aid, file, st))
f.eq('rows ticked', len(re.findall(r'^\| \[x\] \| F', idx, flags=re.M)), 184)

f = Fig('INDEX line counts', 'every row of the Files table equals the file', 'INDEX.md Files table')
for m in re.finditer(r'^\| \[([^\]]+)\]\(([^)]+)\) \| (?:file|HTML) \| (\d+) \|', idx, flags=re.M):
    name, link, n = m.groups()
    actual = len(open(D + link, encoding='utf-8').read().split('\n')) - 1
    f.eq(name, int(n), actual)

# ---------------------------------------------------------------- report
if __name__ == '__main__':
    print('| Figure | Sheet value | Screens checked | Tests | Result |')
    print('| --- | --- | --- | --- | --- |')
    bad = 0
    for r in RES:
        res = 'agree' if not r.bad else 'DISAGREE: ' + '; '.join(r.bad[:4])
        bad += len(r.bad)
        print('| %s | %s | %s | %d | %s |' % (r.name, r.value, r.screens, r.n, res))
    ok = sum(1 for r in RES if not r.bad)
    print('\nResult: %d of %d figures agree (%d tests).' % (ok, len(RES), sum(r.n for r in RES)))
    sys.exit(1 if bad else 0)
