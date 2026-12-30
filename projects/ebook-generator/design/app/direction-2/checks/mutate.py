"""Mutation test for check_sample.py: copy direction-2 to a temporary folder, break one thing at a time,
and show that the matching check fails. The repository files are never changed.
Usage: python3 mutate.py        (exit 1 if any mutation goes unnoticed)"""
import os, re, shutil, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, '..'))
def run(d):
    p = subprocess.run([sys.executable, os.path.join(HERE, 'check_sample.py'), d], capture_output=True, text=True)
    return [l for l in p.stdout.splitlines() if l.startswith('FAIL')], p.returncode
def in_state(html, sid, fn):
    m = re.search(r'<section class="state" id="s-' + sid + r'".*?</section>', html, re.S)
    assert m, sid
    new = fn(m.group(0)); assert new != m.group(0), 'mutation changed nothing'
    return html[:m.start()] + new + html[m.end():]
def sub1(a, b): return lambda s: s.replace(a, b, 1)
def after(marker, a, b):
    def f(s):
        i = s.index(marker); return s[:i] + s[i:].replace(a, b, 1)
    return f
def drop_line(text):
    def f(s):
        return '\n'.join(l for l in s.split('\n') if text not in l)
    return f
def drop_row(text):
    def f(s):
        m = re.search(r'<tr>(?:(?!</tr>).)*' + re.escape(text) + r'.*?</tr>', s, re.S); return s[:m.start()] + s[m.end():]
    return f
M = [  # (name, file, state or None, function on the state html or the whole file, check that must fail)
 ('B14 #s-granted shows Maya with 5 books', 'b14-admin-users-and-books.html', 'granted', after('maya@example.com', '<span class="ltr">4</span>', '<span class="ltr">5</span>'), 'B14 every state'),
 ('B16 loses Chess spend', 'b16-admin-payments-and-credits.html', 'success', drop_row('Credits spent: an order (Chess for beginners)'), 'B16'),
 ('A11 Chess link opens the wrong order', 'a11-my-library.html', None, sub1('a10-order-progress.html#s-fatalz', 'a10-order-progress.html#s-fatal'), 'link'),
 ('A11 #s-phone: Hindi book with 1 version', 'a11-my-library.html', 'phone', sub1('Hindi book · 2 versions', 'Hindi book · 1 version'), 'version'),
 ('A11 #s-urdu: Hindi book with 1 version', 'a11-my-library.html', 'urdu', sub1('2 ورژن', '1 ورژن'), 'version'),
 ('A11 #s-success loses Weekend sourdough', 'a11-my-library.html', 'success', sub1('<h3 lang="en" dir="ltr">Weekend sourdough</h3>', '<h3 lang="en" dir="ltr">Weekend bread</h3>'), 'every one of Maya'),
 ('A11 #s-phone loses Weekend sourdough', 'a11-my-library.html', 'phone', sub1('<h3 lang="en" dir="ltr">Weekend sourdough</h3>', '<h3 lang="en" dir="ltr">Weekend bread</h3>'), 'every one of Maya'),
 ('A11 #s-progress (21 Dec 14:10) shows 42 credits', 'a11-my-library.html', 'progress', lambda s: s.replace('data-credits="33"', 'data-credits="42"').replace('<span class="ltr">33</span>', '<span class="ltr">42</span>'), 'Credits in every frame'),
 ('B07 allowance back to the old 10', 'b07-billing-and-balance.html', 'success', sub1('Plan allowance</span><span class="n ltr">4</span>', 'Plan allowance</span><span class="n ltr">10</span>'), 'allowance'),
 ('B04 paused topbar back to 32', 'b04-monthly-plan.html', 'paused', lambda s: s.replace('data-credits="38"', 'data-credits="32"').replace('<span class="ltr">38</span>&nbsp;credits', '<span class="ltr">32</span>&nbsp;credits'), 'Credits in every frame'),
 ('A spec id planted after an input inside a frame', 'b12-admin-prices-packs-and-plan.html', 'success', lambda s: re.sub(r'(<input[^>]*>)', r'\1<p>(f11 AC12)</p>', s, 1), 'No spec ids'),
 ('A11 Chess cover says Book again', 'a11-my-library.html', 'success', sub1('<span class="cover s">Order</span>', '<span class="cover s">Book</span>'), 'cover'),
 ('A dated frame missing from the sheet (A10)', 'sample-sheet.md', None, lambda s: s.replace('A10 "Other order"', 'A99 "Other order"').replace('opens the A10 frame', 'opens the A99 frame'), 'is listed in the sheet'),
 ('A comma after a number span may start a line (inline-block)', 'b17-admin-costs.html', None, sub1('span.ltr{display:inline;', 'span.ltr{display:inline-block;'), 'comma'),
 ('Sheet ledger loses the Chess spend (the old split 10 + 32)', 'sample-sheet.md', None, drop_line('Credits spent: an order (Chess for beginners)'), 'Replay'),
 ('Sheet ledger loses the Chess return', 'sample-sheet.md', None, drop_line('Credits returned: the order for Chess for beginners'), 'Replay'),
 # m5: one mutation per finding of the m4 review (and the labels the m5 checks added)
 ('A10 "In progress" (a 1 Dec order) drawn again as now, at 42 credits', 'a10-order-progress.html', 'progress', lambda s: s.replace('data-at="2026-12-01T14:15"', 'data-at="2026-12-23T11:00"', 1).replace('data-credits="23"', 'data-credits="42"', 1).replace('<span class="ltr">23</span>&nbsp;credits', '<span class="ltr">42</span>&nbsp;credits', 1), 'order status'),
 ('A10 "Delayed" alternative loses its label', 'a10-order-progress.html', 'recov', sub1('An alternative: ', 'Note: '), 'alternative flag'),
 ('A16 "Failed" alternative with the wrong balance (42, not 42 + 8)', 'a16-rewrite-with-ai.html', 'fatal', lambda s: s.replace('data-credits="50"', 'data-credits="42"', 1).replace('<span class="ltr">50</span>&nbsp;credits', '<span class="ltr">42</span>&nbsp;credits', 1), 'replay'),
 ('B07 phone-only frame tagged as Maya again, 42 credits', 'b07-billing-and-balance.html', 'phoneonly', lambda s: s.replace('data-user="+91 98765 43210" data-credits="20"', 'data-user="maya@example.com" data-credits="42"', 1).replace('<span class="ltr">20</span>&nbsp;', '<span class="ltr">42</span>&nbsp;', 1), 'phone-only frame'),
 ('A10 phone-only frame tagged as Maya again, 42 credits', 'a10-order-progress.html', 'sms', lambda s: s.replace('data-user="+91 98765 43210" data-credits="20"', 'data-user="maya@example.com" data-credits="42"', 1).replace('<span class="ltr">20</span>&nbsp;', '<span class="ltr">42</span>&nbsp;', 1), 'phone-only frame'),
 ('A11 #s-urdu loses the ended Chess order', 'a11-my-library.html', 'urdu', lambda s: re.sub(r'<div class="card"><div class="book"><span class="cover s">[^<]*</span><div class="grow stack-s"><h3 lang="en" dir="ltr">Chess for beginners.*?</div></div></div>', '', s, 1, re.S), 'lists the same items'),
 ('A11 #s-progress loses the free preview', 'a11-my-library.html', 'progress', lambda s: re.sub(r'<div class="card"><div class="book"><span class="cover ">Book</span><div class="grow stack-s"><h3 lang="en" dir="ltr">Growing herbs.*?</div></div></div>', '', s, 1, re.S), 'lists the same items'),
 ('B04 "paused" (a failed renewal) drawn on 23 Dec, before the first renewal', 'b04-monthly-plan.html', 'paused', sub1('data-at="2027-01-12T20:15"', 'data-at="2026-12-23T11:00"'), 'failed renewal'),
 ('A16 "In progress" back to chapter 2', 'a16-rewrite-with-ai.html', 'progress', sub1('Rewriting chapter 4', 'Rewriting chapter 2'), 'chapter 4'),
]
base = tempfile.mkdtemp(prefix='d2-mut-'); miss = 0
try:
    fails, rc = run(SRC + os.sep)
    print('unmutated copy:', 'passes' if rc == 0 else 'FAILS (%d)' % len(fails)); miss += rc != 0
    for name, f, sid, fn, expect in M:
        d = os.path.join(base, 'copy'); shutil.rmtree(d, ignore_errors=True)
        shutil.copytree(SRC, d, ignore=shutil.ignore_patterns('checks'))
        p = os.path.join(d, f); t = open(p).read()
        open(p, 'w').write(in_state(t, sid, fn) if sid else (lambda n: (n if n != t else 1 / 0))(fn(t)))
        fails, rc = run(d + os.sep)
        hit = [x for x in fails if expect in x]
        print(('CAUGHT ' if hit else 'MISSED ') + name + '\n        -> ' + (hit[0][:200] if hit else (fails[0][:200] if fails else 'no check failed')))
        miss += not hit
finally:
    shutil.rmtree(base, ignore_errors=True)
print(miss, 'mutation(s) not caught'); sys.exit(1 if miss else 0)
