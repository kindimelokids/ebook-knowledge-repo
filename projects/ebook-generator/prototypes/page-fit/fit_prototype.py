#!/usr/bin/env python3
"""Page-fit prototype: write -> render -> count -> adjust, for 24/60/120-page books
of each of the four book types, using each theme's own CSS and headless Chrome.

Run from this directory:
    python3 fit_prototype.py
Writes results/fit.json and results/fit.csv.  Every render is timed and counted
from the rendered PDF (`/Type /Page` objects); the final HTML is probed in
Chrome (--dump-dom) for any clipped/overflowing box.
"""
import csv
import html
import json
import math
import os
import re
import subprocess
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
CHROME = os.environ.get(
    'CHROME', '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome')
TEMPLATES = os.path.join(HERE, 'templates')


def esc(s):
    return html.escape(str(s), quote=False)


def read_css(name):
    with open(os.path.join(TEMPLATES, name + '.css'), encoding='utf-8') as f:
        return f.read()


# --------------------------------------------------------------------------- synthetic text
BANK = ('small steps make a clear plan and an easy habit for every day while careful work '
        'keeps the home tidy and the mind calm with simple actions that add up over time '
        'when people follow a short routine or check a single shelf each week and write '
        'down what worked before they begin another task').split()


def words(n, seed=0, bank=None):
    b = bank if bank is not None else BANK
    if n <= 0:
        return ''
    return ' '.join(b[(seed + i) % len(b)] for i in range(n))


def sentence(n, seed=0):
    out = []
    for i in range(n):
        s = words(8 + (seed + i) % 5, seed * 7 + i * 3)
        out.append(s.capitalize() + '.')
    return ' '.join(out)


# --------------------------------------------------------------------------- PDF render / count
def render_pdf(html_path, pdf_path):
    t0 = time.time()
    p = subprocess.run([
        CHROME, '--headless=new', '--disable-gpu', '--no-sandbox',
        '--no-pdf-header-footer', '--print-to-pdf=' + pdf_path,
        'file://' + os.path.abspath(html_path),
    ], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if p.returncode != 0 or not os.path.exists(pdf_path):
        raise RuntimeError('Chrome failed: %s' % p.stderr.decode('utf-8', 'replace'))
    return round(time.time() - t0, 3)


def pdf_pages(pdf_path):
    data = open(pdf_path, 'rb').read()
    return len(re.findall(rb'/Type\s*/Page\b', data))


PROBE_SCRIPT = r'''
<div id="__probe" style="display:none"></div>
<script>
(function(){
  function run(){
    var pages = [];
    var els = document.querySelectorAll('.page');
    for (var i = 0; i < els.length; i++) {
      var p = els[i];
      var bad = [];
      var conts = p.querySelectorAll('.part, .body, .parts');
      for (var j = 0; j < conts.length; j++) {
        var c = conts[j];
        if (c.scrollHeight > c.clientHeight + 1 || c.scrollWidth > c.clientWidth + 1) {
          bad.push({cls: String(c.className || ''), sh: c.scrollHeight, ch: c.clientHeight,
                    sw: c.scrollWidth, cw: c.clientWidth});
        }
      }
      if (p.scrollHeight > p.clientHeight + 1 || p.scrollWidth > p.clientWidth + 1) {
        bad.push({cls: 'page', sh: p.scrollHeight, ch: p.clientHeight,
                  sw: p.scrollWidth, cw: p.clientWidth});
      }
      if (bad.length) pages.push({page: i + 1, containers: bad});
    }
    document.getElementById('__probe').textContent = JSON.stringify({overflow_pages: pages});
  }
  if (document.readyState === 'complete') run();
  else window.addEventListener('load', run);
})();
</script>
'''


def probe_overflow(html_path):
    p = subprocess.run([
        CHROME, '--headless=new', '--disable-gpu', '--no-sandbox', '--dump-dom',
        'file://' + os.path.abspath(html_path),
    ], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    dom = p.stdout.decode('utf-8', 'replace')
    m = re.search(r'<div id="__probe"[^>]*>(.*?)</div>', dom, re.S)
    if not m:
        return {'probe_missing': True}
    try:
        return json.loads(html.unescape(m.group(1)))
    except Exception:
        return {'probe_parse_error': True}


def doc(title, body, css):
    return ('<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>%s</title>'
            '<style>%s\n#__probe{display:none}</style></head><body>%s%s</body></html>'
            % (esc(title), css, body, PROBE_SCRIPT))


ART = ('<svg viewBox="0 0 240 120" preserveAspectRatio="xMidYMid slice" role="img" aria-label="placeholder art">'
       '<rect width="240" height="120" class="bgt"/><rect x="30" y="30" width="80" height="60" class="a4" rx="4"/>'
       '<rect x="130" y="30" width="80" height="60" class="a1" rx="4"/></svg>')
ART_PIC = ('<svg viewBox="0 0 710 460" preserveAspectRatio="xMidYMid slice" role="img" aria-hidden="true">'
           '<rect width="710" height="460" class="fill-sky"/>'
           '<circle cx="120" cy="90" r="42" class="fill-sun"/>'
           '<path d="M-20,330 C120,260 280,290 420,320 S650,270 740,310 L740,480 L-20,480 Z" class="fill-hill"/>'
           '</svg>')
ART_CASE = ('<svg viewBox="0 0 620 200" preserveAspectRatio="xMidYMid slice" role="img" aria-label="placeholder art">'
            '<rect width="620" height="200" style="fill:var(--c-tint)"/>'
            '<circle cx="80" cy="170" r="150" style="fill:var(--c-rule);opacity:.55"/>'
            '<circle cx="560" cy="20" r="110" style="fill:var(--c-rule);opacity:.55"/></svg>')
ART_HOW = ('<svg viewBox="0 0 240 180" preserveAspectRatio="xMidYMid slice" role="img" aria-label="placeholder art">'
           '<rect class="a-tealt" width="240" height="180"/><rect class="a-soft" x="0" y="150" width="240" height="30"/>'
           '<circle class="a-tyre" cx="60" cy="100" r="38"/><circle class="a-tyre" cx="170" cy="100" r="38"/></svg>')


# =========================================================================== COURSE / WORKBOOK
COURSE_CSS = read_css('course')
COURSE_TITLE = 'A Home in Small Steps'
COURSE_AUTHOR = 'Maya Fernandes'
COURSE_TOC_ROWS = 22
COURSE_KEY_CH = 4


def _course_toc_rows(cps):
    rows = []
    for ci, cp in enumerate(cps):
        nsec = 2 * (cp - 1) + 1 if cp >= 1 else 1
        rows.append(('ch', 'Chapter %d: Clear and Simple Steps' % (ci + 1)))
        for si in range(nsec):
            rows.append(('se', '%d.%d Section %d' % (ci + 1, si + 1, si + 1)))
        rows.append(('ex', 'Tips, worksheet, quiz, questions, self check'))
    rows.append(('pl', 'Answer key'))
    return rows


def _course_toc_page_count(cps):
    return max(1, math.ceil(len(_course_toc_rows(cps)) / COURSE_TOC_ROWS))


def _course_key_pages(C):
    return max(1, math.ceil(C / COURSE_KEY_CH))


def build_course(p):
    C = p['chapters']
    cps = p['content_pages']
    scale = p.get('word_scale', 1.0)
    toc_pages = _course_toc_page_count(cps)
    key_pages = _course_key_pages(C)
    toc_rows = _course_toc_rows(cps)
    content_start = 4 + toc_pages
    pages_html = []
    num = 1

    def page(inner, plain=False, label=''):
        nonlocal num
        side = 'recto' if num % 2 == 1 else 'verso'
        if plain:
            hd = ''
        else:
            head = label if num % 2 == 1 else COURSE_TITLE
            hd = '<div class="head">%s</div><div class="folio">%d</div>' % (esc(head), num)
        out = '<section class="page %s" data-page="%d">%s%s</section>' % (side, num, hd, inner)
        num += 1
        return out

    # 1 cover
    pages_html.append(
        '<section class="page recto" data-page="1" style="padding:0">'
        '<div class="cover"><div class="bar"></div><div class="ctitle">%s</div>'
        '<div class="csub">A practical course with exercises</div>'
        '<div class="frame fr-cover">%s</div><div class="cauthor">%s</div></div></section>'
        % (esc(COURSE_TITLE), ART, esc(COURSE_AUTHOR)))
    num = 2
    # 2 title, 3 copyright
    pages_html.append(page(
        '<div class="tp"><div class="bar"></div><h1>%s</h1><div class="sub">A practical course with exercises</div>'
        '<div class="au">%s</div></div>' % (esc(COURSE_TITLE), esc(COURSE_AUTHOR)), plain=True))
    pages_html.append(page(
        '<div class="cr"><p>&copy; 2026 %s</p><p>%s</p></div>'
        % (esc(COURSE_AUTHOR), esc(COURSE_TITLE)), plain=True))

    # contents pages: compute chapter start pages
    chapter_starts = []
    cur = content_start
    for cp in cps:
        chapter_starts.append(cur)
        cur += cp + 3
    key_start = cur

    items = []
    for ci, cp in enumerate(cps):
        st = chapter_starts[ci]
        nsec = 2 * (cp - 1) + 1
        items.append(('ch', 'Chapter %d: Clear and Simple Steps' % (ci + 1), st))
        for si in range(nsec):
            items.append(('se', '%d.%d Section %d' % (ci + 1, si + 1, si + 1),
                          st + 1 + min(si // 2, cp - 1)))
        items.append(('ex', 'Tips, worksheet, quiz, questions, self check', st + cp))
    items.append(('pl', 'Answer key', key_start))
    for pi in range(toc_pages):
        chunk = items[pi * COURSE_TOC_ROWS:(pi + 1) * COURSE_TOC_ROWS]
        rows = ''.join('<div class="row %s"><span class="lbl">%s</span><span class="dots"></span><span>%d</span></div>'
                       % (k, esc(lbl), pg) for k, lbl, pg in chunk)
        pages_html.append(page('<div class="toc"><h2>Contents</h2>%s</div>' % rows, plain=True))

    def callout(kind, text):
        cls = 'callout key' if kind == 'Key point' else 'callout'
        return '<div class="%s"><span class="lab">%s</span>%s</div>' % (cls, esc(kind), esc(text))

    def section_html(num_s, title, paras, ck, ct, cap, has_img, seed):
        body = '<h3><span class="num">%s</span>%s</h3>' % (esc(num_s), esc(title))
        body += ''.join('<p>%s</p>' % esc(x) for x in paras)
        if has_img:
            body += ('<figure><div class="frame fr-sec">%s</div><figcaption class="cap">%s</figcaption></figure>'
                     % (ART, esc(cap)))
        return '<div class="sec"><div class="m">%s</div><div class="s">%s</div></div>' % (
            body, callout(ck, ct))

    for ci, cp in enumerate(cps):
        st = chapter_starts[ci]
        title = 'Clear and Simple Steps'
        label = 'Chapter %d: %s' % (ci + 1, title)
        nsec = 2 * (cp - 1) + 1
        # opener
        toc_list = ''.join('<li><b>%d.%d</b>Section %d</li>' % (ci + 1, si + 1, si + 1)
                           for si in range(nsec))
        toc_list += '<li><b>&#8226;</b>Tips, worksheet, quiz, questions and self check</li>'
        op = ('<div class="opener"><div class="opener-top"><div class="opener-num">%d</div>'
              '<div><div class="opener-kicker">Chapter %d</div><h1>%s</h1></div></div>'
              '<p class="lead">%s</p><div class="frame fr-open">%s</div>'
              '<ul class="inthis">%s</ul></div>'
              % (ci + 1, ci + 1, esc(title), esc(words(int(18 * scale), ci * 11)), ART, toc_list))
        pages_html.append(page(op, label=label))
        # content pages
        sec_idx = 0
        for pj in range(cp):
            is_last = (pj == cp - 1)
            count = (nsec - sec_idx) if is_last else min(2, nsec - sec_idx)
            inner = ''
            for _ in range(count):
                si = sec_idx + 1
                has_img = not is_last
                pw = int((46 if has_img else 44) * scale)
                paras = [words(pw, ci * 97 + sec_idx * 31),
                         words(int(pw * 0.25), ci * 53 + sec_idx * 17)]
                ck = 'Key point' if sec_idx % 2 == 0 else 'Tip'
                ct = words(int(10 * scale), ci * 7 + sec_idx * 5)
                cap = words(int(6 * scale), ci + sec_idx * 3) if has_img else ''
                inner += section_html('%d.%d' % (ci + 1, si), 'Section %d' % si, paras, ck, ct, cap, has_img, ci)
                sec_idx += 1
            if is_last:
                inner += ('<div class="sec"><div class="m"><div class="summary"><span class="lab">Summary</span>'
                          '<p>%s</p></div></div></div>' % esc(words(int(25 * scale), ci * 13 + 5)))
                tips = ''.join('<li>%s</li>' % esc(words(int(15 * scale), ci * 19 + i * 4)) for i in range(3))
                inner += ('<div class="sec" style="margin-bottom:0"><div class="m"><h2>Tips</h2>'
                          '<ol class="tips">%s</ol></div><div class="s"><div class="callout">'
                          '<span class="lab">How to use these</span>Pick one tip and try it this week.</div></div></div>'
                          % tips)
            pages_html.append(page(inner, label=label))
        # extras page 1: worksheet + MCQs
        fields = ''
        for fi in range(3):
            fields += ('<div class="field"><label>%s</label><div class="write h1w"></div></div>'
                       % esc('Question %d about the zone' % (fi + 1)))
        trs = ''.join('<tr><td>%s</td><td class="wr"></td></tr>' % d for d in ('Mon', 'Tue', 'Wed', 'Thu', 'Fri'))
        tbl = '<table><tr><th style="width:var(--s7)">Day</th><th>The task</th></tr>%s</table>' % trs
        ws = ('<div class="sec"><div class="m"><h2>Worksheet: my zone</h2>%s%s</div>'
              '<div class="s"><div class="callout"><span class="lab">Worksheet</span>%s</div></div></div>'
              % (fields, tbl, esc(words(int(16 * scale), ci * 3 + 1))))
        mq = ''
        for qi in range(5):
            opts = ''.join('<div><b>%s.</b>%s</div>' % ('ABCD'[oi], esc(words(3, seed=qi * 7 + oi)))
                           for oi in range(4))
            mq += ('<div class="mcq"><div class="q"><span class="n">%d.</span><span>%s</span></div>'
                   '<div class="opts">%s</div></div>' % (qi + 1, esc(words(7, seed=ci * 9 + qi)), opts))
        mc = ('<div class="sec" style="margin-bottom:0"><div class="m"><h2>Quiz: choose one answer</h2>%s</div>'
              '<div class="s"><div class="callout"><span class="lab">Answers</span>Check the answer key at the back.'
              '</div></div></div>' % mq)
        pages_html.append(page(ws + mc, label=label))
        # extras page 2: QnA + checklist
        qn = ''.join('<div class="qna"><div class="q">%d. %s</div><div class="write h3w"></div></div>'
                     % (qi + 1, esc(words(9, seed=ci * 13 + qi))) for qi in range(3))
        qs = ('<div class="sec"><div class="m"><h2>Questions and answers</h2>%s</div>'
              '<div class="s"><div class="callout"><span class="lab">Your own words</span>Write two or three sentences.'
              '</div></div></div>' % qn)
        rows = ''.join('<tr><td class="st">%s</td><td class="bx"><span class="box"></span></td>'
                       '<td class="bx"><span class="box"></span></td><td class="bx"><span class="box"></span></td></tr>'
                       % esc(words(7, seed=ci * 5 + si)) for si in range(4))
        cl = ('<div class="sec" style="margin-bottom:0"><div class="m"><h2>How much did you learn?</h2>'
              '<table class="check"><tr><th style="text-align:left">I can ...</th><th>Yes</th><th>Partly</th>'
              '<th>Not yet</th></tr>%s</table></div><div class="s"><div class="callout key">'
              '<span class="lab">Next step</span>Read that section again before you move on.</div></div></div>' % rows)
        pages_html.append(page(qs + cl, label=label))

    # answer key pages
    key_groups = [list(range(i, min(i + COURSE_KEY_CH, C))) for i in range(0, C, COURSE_KEY_CH)]
    for gi, grp in enumerate(key_groups):
        cols = ''
        for ci in grp:
            mk = ''.join('<span>%d. %s</span>' % (qi + 1, 'ABCD'[(qi + ci) % 4]) for qi in range(5))
            qa = ''.join('<p><b>%d.</b> %s</p>' % (qi + 1, esc(words(21, seed=ci * 23 + qi)))
                         for qi in range(3))
            cols += ('<div class="ch"><h3>Chapter %d: Clear and Simple Steps</h3><div class="mk">%s</div>%s</div>'
                     % (ci + 1, mk, qa))
        inner = ('<h2>Answer key</h2><p class="note" style="margin-bottom:var(--s4)">'
                 'Quiz answers are letters. Model answers may differ from your own words.</p>'
                 '<div class="key2">%s</div>' % cols)
        pages_html.append(page(inner, label='Answer key'))

    # back cover
    ps = ''.join('<p>%s</p>' % esc(words(27, seed=100 + i * 3)) for i in range(4))
    pages_html.append(
        '<section class="page %s" data-page="%d" style="padding:0">'
        '<div class="back"><div class="btitle">%s</div><div class="bar"></div>'
        '<div class="bcopy" style="max-width:var(--col-main)">%s</div>'
        '<div class="bauthor">%s</div></div></section>'
        % ('recto' if (key_start + key_pages) % 2 == 1 else 'verso',
           key_start + key_pages, esc(COURSE_TITLE), ps, esc(COURSE_AUTHOR)))
    return doc(COURSE_TITLE, ''.join(pages_html), COURSE_CSS)


# =========================================================================== HOW-TO / GUIDE
HOW_CSS = read_css('howto')
HOW_TITLE = 'Fix a Flat'
HOW_AUTHOR = 'Maya Rao'
HOW_TOC_ROWS = 12


def _how_toc_pages(C):
    return max(1, math.ceil((C + 1) / HOW_TOC_ROWS))


def _how_key_pages(C):
    return max(1, math.ceil(C / 2))


def build_howto(p):
    C = p['chapters']
    cps = p['content_pages']
    scale = p.get('word_scale', 1.0)
    toc_pages = _how_toc_pages(C)
    key_pages = _how_key_pages(C)
    content_start = 4 + toc_pages
    chapter_starts = []
    cur = content_start
    for cp in cps:
        chapter_starts.append(cur)
        cur += cp + 4
    key_start = cur
    pages_html = []
    num = 1

    def wrap(side, inner, head='', foot='', cls=''):
        return '<section class="page %s %s" data-p="%d"><div class="head">%s</div><div class="body">%s</div><div class="foot">%s</div></section>' % (
            side, cls, num, esc(head), inner, esc(foot))

    # page 1 cover
    pages_html.append(
        '<section class="page recto cover" data-p="1"><div class="band"></div>'
        '<div class="art">%s</div><div class="txt"><div><h1>%s</h1>'
        '<p class="sub" style="margin-top:var(--sp-4)">A hands-on guide to mending a bicycle tyre</p></div>'
        '<div class="au">%s</div></div></section>' % (ART_HOW, esc(HOW_TITLE), esc(HOW_AUTHOR)))
    num = 2
    pages_html.append(
        '<section class="page verso titlepage nohead" data-p="2"><div class="head"></div>'
        '<div class="body"><div class="bar"></div><h1>%s</h1><div class="sub">A hands-on guide to mending a bicycle tyre</div>'
        '<div class="au">%s</div></div><div class="foot"></div></section>' % (esc(HOW_TITLE), esc(HOW_AUTHOR)))
    num = 3
    pages_html.append(
        '<section class="page recto copy nohead" data-p="3"><div class="head"></div><div class="body">'
        '<p><b>%s</b><br>A hands-on guide to mending a bicycle tyre</p><p>&copy; 2026 %s. All rights reserved.</p>'
        '</div><div class="foot"></div></section>' % (esc(HOW_TITLE), esc(HOW_AUTHOR)))
    num = 4
    toc_items = [('ch', '%d Care and repair of the wheel' % (ci + 1), chapter_starts[ci]) for ci in range(C)]
    toc_items.append(('key', 'Answer key', key_start))
    for pi in range(toc_pages):
        chunk = toc_items[pi * HOW_TOC_ROWS:(pi + 1) * HOW_TOC_ROWS]
        items = ''.join('<div class="item"><span class="n">%s</span><span>%s</span><span class="p">%d</span></div>'
                        % (esc(('' if k == 'key' else str(ci + 1))), esc(lbl), pg)
                        for ci, (k, lbl, pg) in zip(range(pi * HOW_TOC_ROWS, len(chunk)), chunk))
        inner = '<h1>Contents</h1>' + items
        pages_html.append('<section class="page %s toc nohead" data-p="%d"><div class="head"></div>'
                          '<div class="body">%s</div><div class="foot"></div></section>'
                          % ('recto' if num % 2 == 1 else 'verso', num, inner))
        num += 1

    def step_html(idx, with_img, seed, short=False):
        tw = int((22 if not short else 13) * scale)
        out = ('<div class="step"><div class="badge">%d</div><div><h3>Step %d</h3><p>%s</p>'
               % (idx, idx, esc(words(tw, seed))))
        if with_img:
            out += ('<figure><div class="frame">%s</div><figcaption>Step %d: a short caption.</figcaption></figure>'
                    % (ART_HOW, idx))
        out += '</div></div>'
        return out

    for ci in range(C):
        cp = cps[ci]
        label = 'Chapter %d' % (ci + 1)
        if cp == 2:
            # page A: chead, cols, steps 1-2
            ach = ('<div class="achieve"><h2>What you will achieve</h2><p>%s</p></div>'
                   % esc(words(int(23 * scale), ci * 5 + 1)))
            need = ''.join('<li>%s</li>' % esc(words(int(4 * scale), ci * 7 + i)) for i in range(4))
            need_html = '<div><h2>What you need</h2><ul class="dots">%s</ul></div>' % need
            steps = ('<div><h2>Steps</h2><div style="display:flex;flex-direction:column;gap:var(--sp-5)">%s%s</div></div>'
                     % (step_html(1, False, ci * 11 + 1), step_html(2, True, ci * 11 + 2)))
            inner_a = ('<div class="chead"><div class="num">%d</div><div class="ttl">Repair step %d</div></div>'
                       '<div class="cols">%s%s</div>%s' % (ci + 1, ci + 1, ach, need_html, steps))
            pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner_a,
                                   head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
            num += 1
            # page B: steps 3-4, mistakes, check
            steps_b = ('<div style="display:flex;flex-direction:column;gap:var(--sp-5)">%s%s</div>'
                       % (step_html(3, False, ci * 11 + 3), step_html(4, True, ci * 11 + 4)))
            mistakes = ''.join('<li>%s</li>' % esc(words(int(9 * scale), ci * 13 + i * 2)) for i in range(3))
            inner_b = ('<div style="display:flex;flex-direction:column;gap:var(--sp-4)">%s'
                       '<div class="mistakes"><h2>Common mistakes</h2><ul class="dots">%s</ul></div>'
                       '<div class="check"><h2>How to check it worked</h2><p>%s</p></div></div>'
                       % (steps_b, mistakes, esc(words(int(20 * scale), ci * 17 + 4))))
            pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner_b,
                                   head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
            num += 1
        else:
            # one content page chapter: shorter text, two steps, one image
            ach = ('<div class="achieve"><h2>What you will achieve</h2><p>%s</p></div>'
                   % esc(words(int(16 * scale), ci * 5 + 1)))
            need = ''.join('<li>%s</li>' % esc(words(3, ci * 7 + i)) for i in range(3))
            need_html = '<div><h2>What you need</h2><ul class="dots">%s</ul></div>' % need
            steps = ('<div><h2>Steps</h2><div style="display:flex;flex-direction:column;gap:var(--sp-4)">%s%s</div></div>'
                     % (step_html(1, False, ci * 11 + 1, True), step_html(2, False, ci * 11 + 2, True)))
            mistakes = ''.join('<li>%s</li>' % esc(words(6, ci * 13 + i * 2)) for i in range(2))
            inner = ('<div class="chead"><div class="num">%d</div><div class="ttl">Repair step %d</div></div>'
                     '<div class="cols">%s%s</div>%s'
                     '<div class="mistakes"><h2>Common mistakes</h2><ul class="dots">%s</ul></div>'
                     '<div class="check"><h2>How to check it worked</h2><p>%s</p></div>'
                     % (ci + 1, ci + 1, ach, need_html, steps, mistakes,
                        esc(words(int(14 * scale), ci * 17 + 4))))
            pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner,
                                   head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
            num += 1
        # extras: tips
        tips = ''.join('<div class="tip"><div class="badge">%d</div><div><h3>Tip %d</h3><p>%s</p></div></div>'
                       % (i + 1, i + 1, esc(words(int(24 * scale), ci * 29 + i * 5))) for i in range(3))
        inner = ('<div class="xhead"><span class="t">Tips</span></div><p>Three small things that make this chapter easier.</p>'
                 '<div style="display:flex;flex-direction:column;gap:var(--sp-6)">%s</div>' % tips)
        pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner,
                               head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
        num += 1
        # worksheet
        ws = ('<div class="xhead"><span class="t">Worksheet</span></div><p>Fill this in before you touch a tool.</p>'
              '<div class="ws"><div class="row"><span class="lab">The flat wheel is the</span>'
              '<span class="opt"><span class="cb"></span>front</span><span class="opt"><span class="cb"></span>back</span></div>'
              '<div class="row"><span class="lab">My wheel is held by</span>'
              '<span class="opt"><span class="cb"></span>lever</span><span class="opt"><span class="cb"></span>nuts</span></div>'
              '<div class="row"><span class="lab">Tools I have</span><span class="fill"></span></div>'
              '<div class="row"><span class="lab">Where I will work</span><span class="fill"></span></div>'
              '<div><span class="lab" style="font-family:var(--f-head);font-weight:var(--fw-bold);font-size:var(--fs-small)">'
              'Sketch where the chain sits</span><div class="sketch" style="margin-top:var(--sp-3)"></div></div></div>')
        pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', ws,
                               head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
        num += 1
        # MCQs
        mqs = ''
        for qi in range(5):
            opts = ''.join('<div class="o"><b>%s</b><span>%s</span></div>'
                           % ('ABCD'[oi], esc(words(4, seed=ci * 31 + qi * 5 + oi))) for oi in range(4))
            mqs += ('<div class="mcq"><div class="badge">%d</div><div><div class="q">%s</div>'
                    '<div class="opts">%s</div></div></div>'
                    % (qi + 1, esc(words(7, seed=ci * 37 + qi)), opts))
        inner = ('<div class="xhead"><span class="t">Multiple-choice questions</span></div>'
                 '<p>Pick one answer for each. The answers are in the answer key at the back.</p>'
                 '<div style="display:flex;flex-direction:column;gap:var(--sp-5)">%s</div>' % mqs)
        pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner,
                               head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
        num += 1
        # QnA + checklist
        qna = ''.join('<div class="qna"><div class="q">%d. %s</div><div class="lines"><i></i><i></i><i></i></div></div>'
                      % (i + 1, esc(words(8, seed=ci * 41 + i))) for i in range(3))
        rows = ''.join('<div class="crow"><span class="cb"></span><span>%s</span></div>'
                       % esc(words(8, seed=ci * 43 + i)) for i in range(4))
        inner = ('<div class="xhead"><span class="t">Questions and answers</span></div>'
                 '<div style="display:flex;flex-direction:column;gap:var(--sp-4)">%s</div>'
                 '<div><h2>How much did you learn?</h2><div class="scale">Tick each one you can do now.</div>%s</div>'
                 % (qna, rows))
        pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner,
                               head=label if num % 2 == 1 else HOW_TITLE, foot=str(num)))
        num += 1

    # answer key pages: 2 chapters per page
    for gi in range(key_pages):
        grp = list(range(gi * 2, min(gi * 2 + 2, C)))
        blocks = ''
        for ci in grp:
            ka = ''.join('<div class="ka"><b>%d.</b><span>%s</span></div>'
                         % (qi + 1, esc('ABCD'[(qi + ci) % 4] + '. ' + words(5, seed=ci * 47 + qi)))
                         for qi in range(5))
            ma = ''.join('<div class="ka"><b>%d.</b><span>%s</span></div>'
                         % (qi + 1, esc(words(21, seed=ci * 53 + qi))) for qi in range(3))
            blocks += ('<div class="key"><div class="kt">Chapter %d: Repair step %d</div>'
                       '<h3 class="sm">Multiple-choice answers</h3>%s'
                       '<h3 class="sm">Model answers to the questions</h3>%s</div>'
                       % (ci + 1, ci + 1, ka, ma))
        inner = ('<div class="xhead"><span class="t">Answer key</span></div>'
                 '<div style="display:flex;flex-direction:column;gap:var(--sp-6)">%s</div>' % blocks)
        head = 'Answer key' if num % 2 == 1 else HOW_TITLE
        pages_html.append(wrap('recto' if num % 2 == 1 else 'verso', inner, head=head, foot=str(num)))
        num += 1
    # back cover
    ps = ''.join('<p>%s</p>' % esc(words(26, seed=200 + i * 3)) for i in range(4))
    pages_html.append(
        '<section class="page %s back" data-p="%d"><div class="band"></div><div class="txt">'
        '<div><h1>%s</h1>%s</div><div class="au">%s</div></div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, esc(HOW_TITLE), ps, esc(HOW_AUTHOR)))
    return doc(HOW_TITLE, ''.join(pages_html), HOW_CSS)


# =========================================================================== REFERENCE / CASE BOOK
CASE_CSS = read_css('case')
CASE_TITLE = 'Everyday Medicine'
CASE_AUTHOR = 'Dr. Asha Verma'
CASE_HEADS = ['Complaints', 'Diagnosis', 'Investigations', 'Treatment', 'Advice',
              'Follow-up', 'Complications']
CASE_TOC_ROWS = 24
CASE_KEY_CH = 3


def _case_toc_pages(C, total_cases):
    return max(1, math.ceil((C + total_cases + 1) / CASE_TOC_ROWS))


def _case_key_pages(C):
    return max(1, math.ceil(C / CASE_KEY_CH))


def _case_page_html(num, ci, case_no, first, case_seed, scale=1.0):
    band = ('<div class="band first"><div class="small">Chapter %d</div><div class="big">Care area %d</div></div>'
            % (ci + 1, ci + 1)) if first else (
            '<div class="band"><div class="small">Chapter %d &middot; Care area %d</div></div>' % (ci + 1, ci + 1))
    parts = []
    # part 1 complaints (3 bullets)
    b1 = ''.join('<li>%s</li>' % esc(words(int(9 * scale), case_seed + i * 3)) for i in range(3))
    parts.append(('', 'Complaints', '<ul>%s</ul>' % b1))
    parts.append(('', 'Diagnosis', '<p>%s</p>' % esc(words(int(14 * scale), case_seed + 11))))
    b3 = ''.join('<li>%s</li>' % esc(words(int(8 * scale), case_seed + 20 + i * 2)) for i in range(3))
    parts.append(('', 'Investigations', '<ul>%s</ul>' % b3))
    t4 = ''.join('<li>%s <span class="dose">%s</span> <span class="note">%s</span></li>'
                 % (esc(words(2, case_seed + 30 + i * 3)), esc(words(4, case_seed + 31 + i * 3)),
                    esc(words(4, case_seed + 32 + i * 3))) for i in range(3))
    parts.append(('', 'Treatment', '<ol>%s</ol>' % t4))
    b5 = ''.join('<li>%s</li>' % esc(words(int(8 * scale), case_seed + 40 + i * 2)) for i in range(3))
    parts.append(('', 'Advice', '<ul>%s</ul>' % b5))
    parts.append(('', 'Follow-up', '<p>%s</p>' % esc(words(int(12 * scale), case_seed + 50))))
    b7 = ''.join('<li>%s</li>' % esc(words(int(8 * scale), case_seed + 60 + i * 2)) for i in range(3))
    parts.append(('cx', 'Complications', '<ul>%s</ul>' % b7))
    part_html = ''.join('<div class="part %s"><div class="lab">%s</div><div>%s</div></div>'
                        % (cls, head, body) for cls, head, body in parts)
    return ('<section class="page"><div class="rh">%s</div>%s'
            '<div class="case-head"><div class="case-no">Case %d</div>'
            '<div class="case-title">Case %d of chapter %d</div></div>'
            '<div class="photo">%s</div><div class="parts">%s</div><div class="pn">%d</div></section>'
            % ('<span>%s</span><span>Care area %d</span>' % (esc(CASE_TITLE), ci + 1),
               band, case_no, case_no, ci + 1, ART_CASE, part_html, num))


def build_case(p):
    C = p['chapters']
    counts = p['cases']
    scale = p.get('word_scale', 1.0)
    total_cases = sum(counts)
    toc_pages = _case_toc_pages(C, total_cases)
    key_pages = _case_key_pages(C)
    content_start = 5 + toc_pages
    chapter_starts = []
    case_start = []
    cur = content_start
    for ci in range(C):
        chapter_starts.append(cur)
        case_start.append(cur)
        cur += counts[ci] + 2
    key_start = cur
    pages_html = []
    num = 1
    # 1 cover
    pages_html.append(
        '<section class="page cover cover-front"><div class="caps">A case book</div>'
        '<div class="cover-title">%s</div><div class="cover-sub">Common conditions in primary care</div>'
        '<div class="cover-rule"></div><div class="cover-art">%s</div>'
        '<div class="cover-author">%s</div></section>' % (esc(CASE_TITLE), ART_CASE, esc(CASE_AUTHOR)))
    num += 1
    # 2 title
    pages_html.append(
        '<section class="page tp"><div class="tp-title">%s</div>'
        '<div class="tp-sub">Common conditions in primary care</div><div class="tp-rule"></div>'
        '<div class="tp-author">%s</div></section>' % (esc(CASE_TITLE), esc(CASE_AUTHOR)))
    num += 1
    # 3 copyright
    pages_html.append(
        '<section class="page cr"><div class="t">&copy; 2026 %s</div><div>%s</div></section>'
        % (esc(CASE_AUTHOR), esc(CASE_TITLE)))
    num += 1
    # 4 disclaimer
    disc_ps = ''.join('<p>%s</p>' % esc(words(int(27 * scale), 500 + i * 5)) for i in range(4))
    pages_html.append(
        '<section class="page"><div class="disc"><div class="h-page">Medical disclaimer</div>%s</div></section>'
        % disc_ps)
    num += 1
    # contents pages
    toc_items = []
    for ci in range(C):
        toc_items.append(('ch', 'Chapter %d &middot; Care area %d' % (ci + 1, ci + 1), chapter_starts[ci]))
        for k in range(counts[ci]):
            toc_items.append(('case', 'Case %d' % (k + 1), chapter_starts[ci] + k))
    toc_items.append(('key', 'Answer key', key_start))
    for pi in range(toc_pages):
        chunk = toc_items[pi * CASE_TOC_ROWS:(pi + 1) * CASE_TOC_ROWS]
        rows = ''
        for kind, lbl, pg in chunk:
            cls = 'toc-ch' if kind == 'ch' else 'toc-case'
            rows += '<div class="%s"><span>%s</span><span class="lead"></span><span>%d</span></div>' % (
                cls, esc(lbl), pg)
        inner = '<div class="h-page">Contents</div>' + rows
        pages_html.append('<section class="page">%s</section>' % inner)
        num += 1
    # chapters: cases then extras
    for ci in range(C):
        for k in range(counts[ci]):
            pages_html.append(_case_page_html(num, ci, k + 1, k == 0,
                                              ci * 1000 + k * 71, scale))
            num += 1
        # extras page 1: tips + worksheet
        tips = ''.join('<div class="tip"><b>Tip %d</b>%s</div>'
                       % (ti + 1, esc(words(int(18 * scale), ci * 61 + ti * 5))) for ti in range(3))
        cols = ['Day', 'Reading 1', 'Reading 2', 'Reading 3', 'Note']
        head = ''.join('<th>%s</th>' % c for c in cols)
        ex = ''.join('<td class="ex">%s</td>' % c for c in ['Mon', '120', 'No', '2', 'None'])
        blanks = ('<tr><td></td><td></td><td></td><td></td><td></td></tr>') * 10
        inner = ('<div class="rh"><span>%s</span><span>Care area %d</span></div>'
                 '<div class="band"><div class="small">Chapter %d &middot; Extras</div></div>'
                 '<div class="h3x">Tips</div><div class="tips">%s</div>'
                 '<div class="h3x">Worksheet: my diary</div>'
                 '<div class="ws-intro">Fill in one line each day. The line in italics is an example.</div>'
                 '<table class="ws"><tr>%s</tr><tr>%s</tr>%s</table><div class="pn">%d</div>'
                 % (esc(CASE_TITLE), ci + 1, ci + 1, tips, head, ex, blanks, num))
        pages_html.append('<section class="page">%s</section>' % inner)
        num += 1
        # extras page 2: MCQs, QnA, checklist
        mqs = ''
        for qi in range(5):
            opts = ''.join('<div>%s. %s</div>' % ('ABCD'[oi], esc(words(4, seed=ci * 67 + qi * 5 + oi)))
                           for oi in range(4))
            mqs += ('<div class="q"><div class="qt">%d. %s</div><div class="opts">%s</div></div>'
                    % (qi + 1, esc(words(8, seed=ci * 71 + qi)), opts))
        qna = ''.join('<div class="q"><div class="qt">%d. %s</div><div class="lines"><i></i><i></i></div></div>'
                      % (qi + 1, esc(words(8, seed=ci * 73 + qi))) for qi in range(3))
        chk = ''.join('<div class="chk"><span class="box"></span><span>%s</span></div>'
                      % esc(words(8, seed=ci * 79 + qi)) for qi in range(4))
        inner = ('<div class="rh"><span>%s</span><span>Care area %d</span></div>'
                 '<div class="band"><div class="small">Chapter %d &middot; Extras</div></div>'
                 '<div class="h3x">Multiple-choice questions</div>%s'
                 '<div class="h3x">Questions and answers</div>%s'
                 '<div class="h3x">How much did you learn?</div>%s<div class="pn">%d</div>'
                 % (esc(CASE_TITLE), ci + 1, ci + 1, mqs, qna, chk, num))
        pages_html.append('<section class="page">%s</section>' % inner)
        num += 1
    # answer key pages
    for gi in range(key_pages):
        grp = list(range(gi * CASE_KEY_CH, min(gi * CASE_KEY_CH + CASE_KEY_CH, C)))
        blocks = ''
        for ci in grp:
            mc = ''.join('<span>%d <b>%s</b></span>' % (qi + 1, 'ABCD'[(qi + ci) % 4]) for qi in range(5))
            ps = ''.join('<p><b>%d.</b> %s</p>' % (qi + 1, esc(words(18, seed=ci * 83 + qi))) for qi in range(3))
            blocks += ('<h3>Chapter %d &middot; Care area %d</h3><div class="mc">%s</div>%s'
                       % (ci + 1, ci + 1, mc, ps))
        inner = ('<div class="rh"><span>%s</span><span>Answer key</span></div>'
                 '<div class="band first"><div class="small">Answers to the extras</div>'
                 '<div class="big">Answer key</div></div><div class="ak">%s</div><div class="pn">%d</div>'
                 % (esc(CASE_TITLE), blocks, num))
        pages_html.append('<section class="page">%s</section>' % inner)
        num += 1
    # back cover
    desc = ''.join('<p>%s</p>' % esc(words(int(28 * scale), 700 + i * 5)) for i in range(4))
    pages_html.append(
        '<section class="page cover cover-front"><div class="caps">About this book</div>'
        '<div class="back-title">%s</div><div class="back-desc">%s</div>'
        '<div class="back-author">%s</div><div class="barcode-zone"></div></section>'
        % (esc(CASE_TITLE), desc, esc(CASE_AUTHOR)))
    return doc(CASE_TITLE, ''.join(pages_html), CASE_CSS)


# =========================================================================== CHILDREN'S PICTURE BOOK
PIC_CSS = read_css('picture')
PIC_TITLE = 'Pip and the Big Red Kite'
PIC_AUTHOR = 'Mira Anand'
PIC_TOC_ROWS = 6


def _pic_toc_pages(P):
    return max(1, math.ceil((P + 2) / PIC_TOC_ROWS))


def build_picture(p):
    P = p['parts']
    sps = p['story_pages']
    scale = p.get('word_scale', 1.0)
    toc_pages = _pic_toc_pages(P)
    story_start = 4 + toc_pages
    part_starts = []
    cur = story_start
    for sp in sps:
        part_starts.append(cur)
        cur += sp
    extras_start = cur
    key_page = extras_start + 3
    back_page = key_page + 1
    pages_html = []
    num = 1
    # 1 cover
    pages_html.append(
        '<section class="page recto cover" id="p1"><div class="cover"><div class="bgx"></div>'
        '<div class="art">%s</div><h1>%s</h1><div class="byline"><span>by %s</span></div></div></section>'
        % (ART_PIC, esc(PIC_TITLE), esc(PIC_AUTHOR)))
    num = 2
    # 2 title
    pages_html.append(
        '<section class="page verso title-page center" id="p2"><h1>%s</h1>'
        '<div class="sub">A story about friends who help</div><div class="by">%s</div></section>'
        % (esc(PIC_TITLE), esc(PIC_AUTHOR)))
    num = 3
    # 3 copyright
    pages_html.append(
        '<section class="page recto copyright" id="p3"><p class="holder">&copy; 2026 %s</p>'
        '<p><i>%s</i></p><p>All rights reserved.</p></section>' % (esc(PIC_AUTHOR), esc(PIC_TITLE)))
    num = 4
    # contents pages
    toc_items = [('part', i, part_starts[i]) for i in range(P)]
    toc_items.append(('extras', 'Let’s talk and play', extras_start))
    toc_items.append(('extras', 'Answer key', key_page))
    for pi in range(toc_pages):
        chunk = toc_items[pi * PIC_TOC_ROWS:(pi + 1) * PIC_TOC_ROWS]
        lis = ''
        for kind, i_or_lbl, pg in chunk:
            if kind == 'part':
                lis += ('<li><span class="n">%d</span><span>Part %d</span><span class="dots"></span>'
                        '<span class="pg">%d</span></li>' % (i_or_lbl + 1, i_or_lbl + 1, pg))
            else:
                if i_or_lbl == 'Let’s talk and play':
                    lis += '<li class="sep"></li>'
                lis += ('<li><span>%s</span><span class="dots"></span>'
                        '<span class="pg">%d</span></li>' % (esc(i_or_lbl), pg))
        pages_html.append('<section class="page %s toc" id="p%d"><h2>Contents</h2><ol>%s</ol></section>'
                          % ('recto' if num % 2 == 1 else 'verso', num, lis))
        num += 1
    # story pages
    for pi in range(P):
        for j in range(sps[pi]):
            story = esc(sentence(2, pi * 13 + j * 5))
            tab = ('<div class="tab">Part %d: Part %d</div>' % (pi + 1, pi + 1)) if j == 0 else ''
            runhead = 'Part %d: Part %d' % (pi + 1, pi + 1) if num % 2 == 1 else PIC_TITLE
            pages_html.append(
                '<section class="page %s pg-story" id="p%d"><div class="runhead">%s</div>'
                '<figure class="frame">%s%s</figure><p class="story">%s</p>'
                '<div class="folio">%d</div></section>'
                % ('recto' if num % 2 == 1 else 'verso', num, esc(runhead), ART_PIC, tab, story, num))
            num += 1
    # extras pages: 1 tips+worksheet, 2 MCQs, 3 QnA
    tips = ''.join('<li><span class="badge sm">%d</span><span>%s</span></li>'
                   % (i + 1, esc(words(int(14 * scale), 800 + i * 4))) for i in range(3))
    pages_html.append(
        '<section class="page %s extra" id="p%d"><div class="runhead">Let’s talk and play</div>'
        '<h2>Let’s talk and play</h2><p class="lead">For the grown-up and the child to share after the story.</p>'
        '<div class="sec"><h3>Tips for reading together</h3><ul class="tips">%s</ul></div>'
        '<div class="sec"><h3>Worksheet: Make a kite</h3><div class="worksheet"><div class="wk">%s</div>'
        '<div><ol><li>Colour the kite.</li><li>Draw three bows on the tail. '
        '<span class="blanks"><i></i><i></i><i></i></span></li><li>Write a number: '
        '<span class="blanks"><i></i></span></li></ol></div></div></div>'
        '<div class="folio">%d</div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, tips, ART_PIC, num))
    num += 1
    mqs = ''.join('<div class="q"><span class="badge sm">%d</span><div><div class="text">%s</div>'
                  '<div class="opts"><span class="opt"><b>A</b>%s</span><span class="opt"><b>B</b>%s</span>'
                  '<span class="opt"><b>C</b>%s</span></div></div></div>'
                  % (qi + 1, esc(words(6, seed=900 + qi * 3)), esc(words(2, seed=901 + qi * 3)),
                     esc(words(2, seed=902 + qi * 3)), esc(words(2, seed=903 + qi * 3)))
                  for qi in range(5))
    pages_html.append(
        '<section class="page %s extra" id="p%d"><div class="runhead">%s</div>'
        '<div class="sec top"><h3>Pick the answer</h3><p class="lead">A grown-up reads each question.</p>%s</div>'
        '<div class="folio">%d</div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, esc(PIC_TITLE), mqs, num))
    num += 1
    qna = ''.join('<div class="q"><span class="badge sm">%d</span><div><div class="text">%s</div>'
                  '<div class="lines"><i></i><i></i></div></div></div>'
                  % (qi + 1, esc(words(6, seed=920 + qi * 3))) for qi in range(3))
    pages_html.append(
        '<section class="page %s extra" id="p%d"><div class="runhead">Let’s talk and play</div>'
        '<div class="sec top"><h3>Let’s talk about it</h3><p class="lead">Talk about each question together.</p>%s</div>'
        '<div class="folio">%d</div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, qna, num))
    num += 1
    # answer key page
    dts = ''.join('<dt>%d. %s</dt><dd>%s</dd>' % (qi + 1, esc(words(6, seed=940 + qi * 3)),
                                                  esc(words(9, seed=941 + qi * 3))) for qi in range(3))
    pages_html.append(
        '<section class="page %s extra key" id="p%d"><div class="runhead">%s</div><h2>Answer key</h2>'
        '<div class="grp"><h3 class="keyh">Let’s talk and play</h3><dl><dt>Pick the answer</dt>'
        '<dd>1. A &nbsp; 2. B &nbsp; 3. C &nbsp; 4. A &nbsp; 5. B</dd>%s</dl></div>'
        '<div class="folio">%d</div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, esc(PIC_TITLE), dts, num))
    num += 1
    # back cover
    ps = ''.join('<p>%s</p>' % esc(words(int(16 * scale), 960 + i * 4)) for i in range(4))
    pages_html.append(
        '<section class="page %s back" id="p%d"><div class="card"><h2>%s</h2>%s</div>'
        '<div class="author">%s</div></section>'
        % ('recto' if num % 2 == 1 else 'verso', num, esc(PIC_TITLE), ps, esc(PIC_AUTHOR)))
    return doc(PIC_TITLE, ''.join(pages_html), PIC_CSS)


BUILDERS = {
    'course-workbook': build_course,
    'how-to-guide': build_howto,
    'reference-case-book': build_case,
    'picture-book': build_picture,
}


# =========================================================================== fit loop

def init_params(kind, N):
    if kind == 'course-workbook':
        C = max(1, (N - 6) // 5)
        return {'chapters': C, 'content_pages': [2] * C}
    if kind == 'how-to-guide':
        C = max(1, (N - 5) // 6)
        return {'chapters': C, 'content_pages': [2] * C}
    if kind == 'reference-case-book':
        C = max(1, (N - 7) // 6)
        return {'chapters': C, 'cases': [4] * C}
    if kind == 'picture-book':
        P = max(1, (N - 9) // 4)
        return {'parts': P, 'story_pages': [4] * P}
    raise ValueError(kind)


def summarise_params(kind, p):
    if kind == 'course-workbook' or kind == 'how-to-guide':
        return {'chapters': p['chapters'], 'content_pages': list(p['content_pages']),
                'content_page_total': sum(p['content_pages'])}
    if kind == 'reference-case-book':
        return {'chapters': p['chapters'], 'cases_total': sum(p['cases']),
                'cases_per_chapter': list(p['cases'])}
    if kind == 'picture-book':
        return {'parts': p['parts'], 'story_pages_total': sum(p['story_pages']),
                'story_pages_per_part': list(p['story_pages'])}
    return p


def _adjust_mutate(kind, p, pages, N):
    """Mutate p in place to close the gap to N..N+2 by whole-page units."""
    if N <= pages <= N + 2:
        return False
    if kind == 'course-workbook':
        cps = p['content_pages']
        if pages < N:
            need = N - pages
            for i in range(len(cps)):
                if need == 0:
                    break
                if cps[i] < 3:
                    cps[i] += 1
                    need -= 1
            while need > 0:
                cps.append(2)
                need -= 5
            p['chapters'] = len(cps)
            return True
        else:
            need = pages - (N + 2)
            for i in range(len(cps)):
                if need == 0:
                    break
                if cps[i] > 1:
                    cps[i] -= 1
                    need -= 1
            if need > 0 and len(cps) > 1:
                cps.pop()
            p['chapters'] = len(cps)
            return True
    if kind == 'how-to-guide':
        cps = p['content_pages']
        if pages < N:
            need = N - pages
            for i in range(len(cps)):
                if need == 0:
                    break
                if cps[i] < 2:
                    cps[i] += 1
                    need -= 1
            while need > 0:
                cps.append(2)
                need -= 6
            p['chapters'] = len(cps)
            return True
        else:
            need = pages - (N + 2)
            for i in range(len(cps)):
                if need == 0:
                    break
                if cps[i] > 1:
                    cps[i] -= 1
                    need -= 1
            if need > 0 and len(cps) > 1:
                cps.pop()
            p['chapters'] = len(cps)
            return True
    if kind == 'reference-case-book':
        cases = p['cases']
        if pages < N:
            need = N - pages
            i = 0
            while need > 0:
                cases[i % len(cases)] += 1
                i += 1
                need -= 1
            return True
        else:
            need = pages - (N + 2)
            i = 0
            while need > 0 and i < 10000:
                idx = i % len(cases)
                if cases[idx] > 1:
                    cases[idx] -= 1
                    need -= 1
                i += 1
            return need <= 0
    if kind == 'picture-book':
        sps = p['story_pages']
        if pages < N:
            need = N - pages
            for i in range(len(sps)):
                if need == 0:
                    break
                sps[i] += 1
                need -= 1
            while need > 0:
                sps.append(1)
                need -= 1
            p['parts'] = len(sps)
            return True
        else:
            need = pages - (N + 2)
            for i in range(len(sps)):
                if need == 0:
                    break
                if sps[i] > 1:
                    sps[i] -= 1
                    need -= 1
            return need <= 0
    return False


def fit_one(kind, N, max_renders=5):
    p = init_params(kind, N)
    renders = []
    final_html = None
    with tempfile.TemporaryDirectory() as tmp:
        for r in range(1, max_renders + 1):
            html_text = BUILDERS[kind](p)
            html_path = os.path.join(tmp, '%s-%d.html' % (kind, r))
            pdf_path = os.path.join(tmp, '%s-%d.pdf' % (kind, r))
            with open(html_path, 'w', encoding='utf-8') as f:
                f.write(html_text)
            secs = render_pdf(html_path, pdf_path)
            pages = pdf_pages(pdf_path)
            in_range = N <= pages <= N + 2
            renders.append({
                'render': r, 'pdf_pages': pages, 'seconds': secs,
                'in_range': in_range, 'params': summarise_params(kind, p),
                'miss': None if in_range else ('below N' if pages < N else 'above N+2'),
            })
            final_html = html_path
            if in_range:
                break
            if r < max_renders:
                if not _adjust_mutate(kind, p, pages, N):
                    break
        overflow = probe_overflow(final_html) if final_html else {}
    final_pages = renders[-1]['pdf_pages'] if renders else None
    final_params = summarise_params(kind, p) if renders else None
    return {
        'type': kind, 'ordered_N': N,
        'renders_needed': len(renders),
        'final_pages': final_pages,
        'reached': bool(final_pages is not None and N <= final_pages <= N + 2),
        'renders': renders,
        'final_params': final_params,
        'overflow': overflow.get('overflow_pages', []),
        'overflow_probe_ok': 'probe_missing' not in overflow and 'probe_parse_error' not in overflow,
    }


def main():
    out_dir = os.path.join(HERE, 'results')
    os.makedirs(out_dir, exist_ok=True)
    kinds = ['course-workbook', 'how-to-guide', 'reference-case-book', 'picture-book']
    results = {'machine': 'macOS ' + os.uname().machine + ' (this machine)',
               'chrome': CHROME, 'books': []}
    for kind in kinds:
        for N in (24, 60, 120):
            rec = fit_one(kind, N)
            results['books'].append(rec)
            print('%-20s N=%3d renders=%d final=%s reached=%s overflow=%d first=%s' % (
                kind, N, rec['renders_needed'], rec['final_pages'], rec['reached'],
                len(rec['overflow']), rec['renders'][0]['pdf_pages']))
    with open(os.path.join(out_dir, 'fit.json'), 'w', encoding='utf-8') as f:
        json.dump(results, f, indent=2)
    with open(os.path.join(out_dir, 'fit.csv'), 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['type', 'ordered_N', 'render', 'pdf_pages', 'seconds', 'in_range', 'miss', 'params'])
        for b in results['books']:
            for r in b['renders']:
                w.writerow([b['type'], b['ordered_N'], r['render'], r['pdf_pages'],
                            r['seconds'], r['in_range'], r['miss'] or '', json.dumps(r['params'])])
    print('wrote results/fit.json and results/fit.csv')


if __name__ == '__main__':
    main()
