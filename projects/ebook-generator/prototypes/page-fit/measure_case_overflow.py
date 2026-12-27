#!/usr/bin/env python3
"""Measure the reference / case book case page when a case's text grows.

Runs the theme's own CSS in headless Chrome:
- sweeps each of the seven parts' word count and bullet/item count until its
  fixed-ratio box overflows (measured in the rendered DOM via --dump-dom);
- renders a case at 1x, 1.5x, 2x and 3x the baseline through --print-to-pdf and
  counts PDF pages, to see whether a long case continues onto a new page or
  clips inside its one page.

Run from this directory: python3 measure_case_overflow.py
Writes results/case-overflow.json.
"""
import json
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import fit_prototype as fp  # noqa: E402
import pdftext  # noqa: E402

HEADS = ['Complaints', 'Diagnosis', 'Investigations', 'Treatment', 'Advice',
         'Follow-up', 'Complications']
HEADS_NONMED = ['Situation', 'What it is', 'How to check', 'What to do', 'Advice',
                'When to review', 'What can go wrong']


def split_words(total, items, seed):
    base = total // items
    rem = total % items
    return [base + (1 if i < rem else 0) for i in range(items)]


def bullets_exact(n_items, per_item, seed, ordered=False):
    """n_items entries of exactly per_item words each (drug/dose/note for ordered)."""
    if ordered:
        lis = []
        for i in range(n_items):
            drug = 'Drug %d' % (i + 1)
            rest = max(0, per_item - 2)
            dose_w = rest // 2
            note_w = rest - dose_w
            lis.append('<li>%s <span class="dose">%s</span> <span class="note">%s</span></li>'
                       % (fp.esc(drug), fp.esc(fp.words(dose_w, seed + i * 5)),
                          fp.esc(fp.words(note_w, seed + i * 3))))
        return '<ol>%s</ol>' % ''.join(lis)
    return '<ul>%s</ul>' % ''.join('<li>%s</li>' % fp.esc(fp.words(per_item, seed + i * 7))
                                   for i in range(n_items))


def bullets(amount, item_words_target, seed, ordered=False):
    if amount <= 0:
        return ''
    items = max(1, min(8, round(amount / max(1, item_words_target))))
    per = split_words(amount, items, seed)
    if ordered:
        lis = []
        for i, w in enumerate(per):
            drug = 'Drug %d' % (i + 1)
            rest = max(0, w - 2)
            dose_w = rest // 2
            note_w = rest - dose_w
            lis.append('<li>%s <span class="dose">%s</span> <span class="note">%s</span></li>'
                       % (fp.esc(drug), fp.esc(fp.words(dose_w, seed + i * 5)),
                          fp.esc(fp.words(note_w, seed + i * 3))))
        return '<ol>%s</ol>' % ''.join(lis)
    return '<ul>%s</ul>' % ''.join('<li>%s</li>' % fp.esc(fp.words(w, seed + i * 7))
                                   for i, w in enumerate(per))


def part_body(idx, amount, seed, items_at_8=None):
    if idx in (0, 2, 4, 6):
        if items_at_8 is not None:
            return bullets_exact(items_at_8, 8, seed, ordered=False)
        return bullets(amount, 8, seed, ordered=False)
    if idx == 3:
        if items_at_8 is not None:
            return bullets_exact(items_at_8, 8, seed, ordered=True)
        return bullets(amount, 10, seed, ordered=True)
    if items_at_8 is not None:
        return '<p>%s</p>' % fp.esc(fp.words(8, seed))
    return '<p>%s</p>' % fp.esc(fp.words(max(1, amount), seed))


def default_parts(scale=1.0, seed=42):
    # same structure and baseline budget as fit_prototype._case_page_html
    return [
        bullets(int(27 * scale), 9, seed),
        '<p>%s</p>' % fp.esc(fp.words(int(14 * scale), seed + 11)),
        bullets(int(24 * scale), 8, seed + 20),
        bullets(int(30 * scale), 10, seed + 30, ordered=True),
        bullets(int(24 * scale), 8, seed + 40),
        '<p>%s</p>' % fp.esc(fp.words(int(12 * scale), seed + 50)),
        bullets(int(24 * scale), 8, seed + 60),
    ]


def case_page(num, ci, case_no, first, parts_bodies, heads=None):
    band = ('<div class="band first"><div class="small">Chapter %d</div>'
            '<div class="big">Care area %d</div></div>' % (ci + 1, ci + 1)) if first else (
           '<div class="band"><div class="small">Chapter %d &middot; Care area %d</div></div>'
           % (ci + 1, ci + 1))
    heads = heads or HEADS
    classes = ['', '', '', '', '', '', 'cx']
    part_html = ''.join('<div class="part %s"><div class="lab">%s</div><div>%s</div></div>'
                        % (classes[i], heads[i], parts_bodies[i]) for i in range(7))
    return ('<section class="page"><div class="rh"><span>%s</span><span>Care area %d</span></div>%s'
            '<div class="case-head"><div class="case-no">Case %d</div>'
            '<div class="case-title">Case %d of chapter %d</div></div>'
            '<div class="photo">%s</div><div class="parts">%s</div><div class="pn">%d</div></section>'
            % (fp.esc(fp.CASE_TITLE), ci + 1, band, case_no, case_no, ci + 1,
               fp.ART_CASE, part_html, num))


def probe_variants(pages_and_labels, tmpdir, name):
    """Render one HTML of pages, probe overflow; return label -> overflow bool."""
    body = ''.join(p for p, _ in pages_and_labels)
    html = fp.doc(name, body, fp.CASE_CSS)
    hp = os.path.join(tmpdir, name + '.html')
    with open(hp, 'w', encoding='utf-8') as f:
        f.write(html)
    result = fp.probe_overflow(hp)
    if 'probe_missing' in result or 'probe_parse_error' in result:
        raise RuntimeError('probe failed: %s' % result)
    bad = {x['page']: x for x in result.get('overflow_pages', [])}
    out = {}
    for idx, (_, label) in enumerate(pages_and_labels, 1):
        out[label] = idx in bad
    return out, hp


def main():
    out_dir = os.path.join(HERE, 'results')
    os.makedirs(out_dir, exist_ok=True)
    result = {'machine': 'macOS ' + os.uname().machine + ' (this machine)',
              'chrome': fp.CHROME, 'part_capacities': [], 'long_case': []}
    with tempfile.TemporaryDirectory() as tmp:
        # 1) word sweep per part
        variants = []
        labels = []
        amounts = list(range(10, 171, 10))
        for pi in range(7):
            for amount in amounts:
                parts = default_parts(1.0, seed=42 + pi)
                parts[pi] = part_body(pi, amount, seed=100 + pi * 17)
                variants.append((case_page(len(variants) + 1, 0, 1, True, parts),
                                 '%d:%d' % (pi, amount)))
        res, _ = probe_variants(variants, tmp, 'sweep-words')
        for pi in range(7):
            ok = [a for a in amounts if not res['%d:%d' % (pi, a)]]
            max_words = max(ok) if ok else 0
            # item count in the generated variant at max_words
            if pi in (0, 2, 4, 6):
                items = max(1, min(8, round(max_words / 8))) if max_words else 0
            elif pi == 3:
                items = max(1, min(8, round(max_words / 10))) if max_words else 0
            else:
                items = 1 if max_words else 0
            result['part_capacities'].append({
                'part': HEADS[pi], 'max_words_no_overflow': max_words,
                'items_at_max_words': items,
                'first_overflow_words': (max_words + 10) if max_words < max(amounts) else None,
            })
        # 2) item sweep for bullet/treatment parts: items of 8 words each
        variants2 = []
        for pi in range(7):
            if pi not in (0, 2, 3, 4, 6):
                continue
            for n in range(1, 8):
                parts = default_parts(1.0, seed=42 + pi)
                parts[pi] = part_body(pi, 0, seed=300 + pi * 13, items_at_8=n)
                variants2.append((case_page(len(variants2) + 1, 0, 1, True, parts),
                                  '%d:%d' % (pi, n)))
        res2, _ = probe_variants(variants2, tmp, 'sweep-items')
        item_caps = {}
        for pi in (0, 2, 3, 4, 6):
            ok = [n for n in range(1, 8) if not res2['%d:%d' % (pi, n)]]
            item_caps[pi] = max(ok) if ok else 0
        for item in result['part_capacities']:
            pi = HEADS.index(item['part'])
            if pi in item_caps:
                item['max_items_at_8_words'] = item_caps[pi]

        # 2b) same word sweep under the non-medical heading set (feature-05 AC13)
        variants_nm = []
        for pi in range(7):
            for amount in amounts:
                parts = default_parts(1.0, seed=42 + pi)
                parts[pi] = part_body(pi, amount, seed=100 + pi * 17)
                variants_nm.append((case_page(len(variants_nm) + 1, 0, 1, True, parts,
                                              HEADS_NONMED), '%d:%d' % (pi, amount)))
        res_nm, _ = probe_variants(variants_nm, tmp, 'sweep-words-nonmed')
        nm_caps = []
        for pi in range(7):
            ok = [a for a in amounts if not res_nm['%d:%d' % (pi, a)]]
            nm_caps.append({'part': HEADS_NONMED[pi],
                            'max_words_no_overflow': max(ok) if ok else 0})
        result['part_capacities_non_medical'] = nm_caps

        # 3) long case: baseline and 1.5x / 2x / 3x, one page per case; probe + PDF count
        scales = [1.0, 1.5, 2.0, 3.0]
        long_pages = []
        long_html_parts = []
        for i, sc in enumerate(scales):
            parts = default_parts(sc, seed=42 + i * 7)
            pg = case_page(i + 1, 0, 1, True, parts)
            long_html_parts.append(pg)
            long_pages.append(('', str(sc)))
        probe_res, long_html_path = probe_variants(
            [(p, lbl) for p, (_, lbl) in zip(long_html_parts, long_pages)], tmp, 'long-cases')
        pdf_path = os.path.join(tmp, 'long-cases.pdf')
        secs = fp.render_pdf(long_html_path, pdf_path)
        pages_pdf = fp.pdf_pages(pdf_path)
        extracted = pdftext.extract_pages(pdf_path)
        for i, sc in enumerate(scales):
            result['long_case'].append({
                'scale_of_baseline': sc,
                'words_on_case_page': pdftext.count_words(extracted[i]),
                'case_pages_in_pdf': 1,
                'pdf_pages_for_n_cases': pages_pdf,
                'overflow_in_dom': probe_res[str(sc)],
                'clipped_by': 'part { overflow: hidden } and .page { overflow: hidden }'
                if probe_res[str(sc)] else None,
            })
        result['long_case_pdf'] = {'cases': len(scales), 'pdf_pages': pages_pdf,
                                   'render_seconds': secs}
        # 4) 5 long cases at 2x in one book: page count stays 5, no continuation page
        five = []
        for i in range(5):
            parts = default_parts(2.0, seed=42 + i)
            five.append(case_page(i + 1, 0, i + 1, i == 0, parts))
        html5 = fp.doc('five-long', ''.join(five), fp.CASE_CSS)
        hp5 = os.path.join(tmp, 'five-long.html')
        open(hp5, 'w', encoding='utf-8').write(html5)
        pdf5 = os.path.join(tmp, 'five-long.pdf')
        fp.render_pdf(hp5, pdf5)
        result['five_long_cases_2x'] = {'cases': 5, 'pdf_pages': fp.pdf_pages(pdf5)}
        cap_sum = sum(x['max_words_no_overflow'] for x in result['part_capacities'])
        result['total_part_word_cap_sum'] = cap_sum
        result['writer_rule'] = (
            'Keep every case part within its measured word cap (and its item cap); '
            'a case over the cap is regenerated or shortened (feature-05 AC28, A4), '
            'never shrunk or clipped. A generated case longer than one page does not '
            'flow to a second page in this theme: part { overflow: hidden } clips it '
            'and the PDF page count stays unchanged.')
    with open(os.path.join(out_dir, 'case-overflow.json'), 'w', encoding='utf-8') as f:
        json.dump(result, f, indent=2)
    print(json.dumps({'part_capacities': result['part_capacities'],
                      'part_capacities_non_medical': result['part_capacities_non_medical'],
                      'long_case': result['long_case'],
                      'five_long_cases_2x': result['five_long_cases_2x'],
                      'total_part_word_cap_sum': result['total_part_word_cap_sum']},
                     indent=2, ensure_ascii=False))
    print('wrote results/case-overflow.json')


if __name__ == '__main__':
    main()
