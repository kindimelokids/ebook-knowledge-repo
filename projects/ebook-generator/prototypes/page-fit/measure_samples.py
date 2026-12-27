#!/usr/bin/env python3
"""Measure words per page and extras pages for the four themes and the Hindi and
Urdu samples, from rendered PDFs.

Renders each sample HTML in samples/ with headless Chrome, extracts per-page
text with pdftext.py, counts words and maps page kinds/extras declared below
(from each theme's style-spec page map).  Writes results/samples.json and
results/samples.csv.  Run from this directory:
    python3 measure_samples.py
"""
import csv
import json
import os
import statistics
import subprocess
import sys
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import pdftext  # noqa: E402

CHROME = os.environ.get(
    'CHROME', '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome')


def page_map(name, count):
    """Kind and extras for each page, from the theme's style-spec page maps."""
    m = {}
    if name == 'course-workbook':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('contents', []), 25: ('answer_key', []), 26: ('back', [])})
        for base in (5, 10, 15, 20):
            m.update({
                base: ('opener', []),
                base + 1: ('body', []),
                base + 2: ('body', ['tips']),
                base + 3: ('extras', ['worksheet', 'mcqs']),
                base + 4: ('extras', ['qna', 'checklist']),
            })
    elif name == 'how-to-guide':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('contents', []), 23: ('answer_key', []),
                  24: ('answer_key', []), 25: ('back', [])})
        for base in (5, 11, 17):
            m.update({
                base: ('body', []),
                base + 1: ('body', []),
                base + 2: ('extras', ['tips']),
                base + 3: ('extras', ['worksheet']),
                base + 4: ('extras', ['mcqs']),
                base + 5: ('extras', ['qna', 'checklist']),
            })
    elif name == 'reference-case-book':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('disclaimer', []), 5: ('contents', []),
                  23: ('answer_key', []), 24: ('back', [])})
        for p in list(range(6, 10)) + list(range(12, 16)) + list(range(18, 21)):
            m[p] = ('body', [])
        for p in (10, 16, 21):
            m[p] = ('extras', ['tips', 'worksheet'])
        for p in (11, 17, 22):
            m[p] = ('extras', ['mcqs', 'qna', 'checklist'])
    elif name == 'picture-book':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('contents', []), 21: ('extras', ['tips', 'worksheet']),
                  22: ('extras', ['mcqs']), 23: ('extras', ['qna']),
                  24: ('answer_key', []), 25: ('back', [])})
        for p in range(5, 21):
            m[p] = ('body', [])
    elif name == 'hindi-course-workbook':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('contents', []), 5: ('opener', []), 6: ('body', []),
                  7: ('body', ['tips']),
                  8: ('extras', ['worksheet', 'mcqs']),
                  9: ('extras', ['qna', 'checklist'])})
    elif name == 'urdu-picture-book':
        m.update({1: ('cover', []), 2: ('title', []), 3: ('copyright', []),
                  4: ('contents', []), 9: ('back', [])})
        for p in range(5, 9):
            m[p] = ('body', [])
    for p in range(1, count + 1):
        m.setdefault(p, ('other', []))
    return m


SAMPLES = [
    ('course-workbook', 'samples/course-workbook.html'),
    ('how-to-guide', 'samples/how-to-guide.html'),
    ('reference-case-book', 'samples/reference-case-book.html'),
    ('picture-book', 'samples/picture-book.html'),
    ('hindi-course-workbook', 'samples/hindi-course-workbook.html'),
    ('urdu-picture-book', 'samples/urdu-picture-book.html'),
]


def render_pdf(html_path, pdf_path):
    t0 = time.time()
    p = subprocess.run([
        CHROME, '--headless=new', '--disable-gpu', '--no-sandbox',
        '--no-pdf-header-footer', '--print-to-pdf=' + pdf_path,
        'file://' + os.path.abspath(html_path),
    ], stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if p.returncode != 0 or not os.path.exists(pdf_path):
        raise RuntimeError('Chrome failed for %s: %s' % (html_path, p.stderr.decode('utf-8', 'replace')))
    return round(time.time() - t0, 3)


def main():
    out_dir = os.path.join(HERE, 'results')
    os.makedirs(out_dir, exist_ok=True)
    results = {'machine': 'macOS ' + os.uname().machine + ' (this machine)',
               'chrome': CHROME, 'samples': []}
    with tempfile.TemporaryDirectory() as tmp:
        for name, rel in SAMPLES:
            html_path = os.path.join(HERE, rel)
            pdf_path = os.path.join(tmp, name + '.pdf')
            secs = render_pdf(html_path, pdf_path)
            pages = pdftext.extract_pages(pdf_path)
            pm = page_map(name, len(pages))
            rows = []
            for i, text in enumerate(pages, 1):
                kind, extras = pm[i]
                rows.append({'page': i, 'kind': kind, 'extras': extras,
                             'words': pdftext.count_words(text)})
            body = [r['words'] for r in rows if r['kind'] == 'body']
            extras_pages = {}
            for r in rows:
                for ex in r['extras']:
                    extras_pages.setdefault(ex, []).append(r['page'])
            samples_summary = {
                'name': name,
                'pdf_pages': len(pages),
                'render_seconds': secs,
                'body_pages': [r['page'] for r in rows if r['kind'] == 'body'],
                'body_words': body,
                'body_stats': {
                    'mean': round(statistics.mean(body), 1) if body else None,
                    'median': statistics.median(body) if body else None,
                    'min': min(body) if body else None,
                    'max': max(body) if body else None,
                },
                'extras_pages': {k: sorted(v) for k, v in extras_pages.items()},
                'extras_page_counts': {k: len(set(v)) for k, v in extras_pages.items()},
                'all_pages': rows,
            }
            results['samples'].append(samples_summary)
            print('%-22s pages=%2d body=%s words/page=%s extras=%s' % (
                name, len(pages), samples_summary['body_pages'],
                samples_summary['body_stats'], samples_summary['extras_page_counts']))
    with open(os.path.join(out_dir, 'samples.json'), 'w', encoding='utf-8') as f:
        json.dump(results, f, ensure_ascii=False, indent=2)
    with open(os.path.join(out_dir, 'samples.csv'), 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['sample', 'page', 'kind', 'extras', 'words'])
        for s in results['samples']:
            for r in s['all_pages']:
                w.writerow([s['name'], r['page'], r['kind'],
                            '|'.join(r['extras']), r['words']])
    print('wrote results/samples.json and results/samples.csv')


if __name__ == '__main__':
    main()
