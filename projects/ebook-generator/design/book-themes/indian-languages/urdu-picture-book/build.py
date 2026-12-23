#!/usr/bin/env python3
"""Urdu sample of the picture-book theme (card p3-12): right to left, mirrored, Nastaliq.
Writes sample-screen.html, sample-print-interior.html, sample-wrap-cover.html, sample-wrap-cover-guides.html here.
Run: python3 build.py (here). Needs art.py beside it (copied unchanged from ../../picture-book/source/art.py).
The text is the designer's own Urdu translation of Part 1 of the English sample; the art is the English sample's."""
import os, sys, html
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import art

TITLE = "پِپ اور بڑی سرخ پتنگ"
SUB = "دوستوں کی مدد کی ایک کہانی"
AUTHOR = "میرا آنند"
YEAR = "2026"

COLORS = {
    "paper": "#FFFFFF", "ink": "#000000", "cover-bg": "#BFE6F2", "cover-title": "#C4501A", "spine": "#F08A3C",
    "accent": "#F08A3C", "accent-soft": "#FFE9B8", "frame": "#F08A3C", "rule": "#E4D6BC", "card": "#FFF4DC",
    "art-sky": "#BFE6F2", "art-sky-eve": "#F8C79B", "art-sky-night": "#2F3E7A", "art-cloud": "#FFFFFF", "art-sun": "#FFD45E",
    "art-moon": "#FFF1C2", "art-star": "#FFE9A8", "art-hill": "#9AD283", "art-hill-dark": "#6DB06A", "art-trunk": "#8A5A3C",
    "art-leaf": "#4E9E5B", "art-leaf-light": "#7CC070", "art-fox": "#F08A3C", "art-fox-dark": "#C9622A", "art-cream": "#FFF1D6",
    "art-bunny": "#C9BCE0", "art-bunny-dark": "#A898C9", "art-pink": "#F4A3B5", "art-owl": "#9A6B4B", "art-owl-light": "#D9B38C",
    "art-beak": "#F2A93B", "art-turtle": "#7CC59B", "art-shell": "#3F9468", "art-shell-light": "#8AD1A8", "art-kite": "#E5483B",
    "art-kite-dark": "#B5322A", "art-kite-yellow": "#FFD45E", "art-kite-blue": "#4C8FD6", "art-water": "#6FB7E3",
    "art-water-light": "#A8D8F0", "art-eye": "#3A2A22", "art-string": "#7A6556", "art-flower-a": "#F4A3B5",
    "art-flower-b": "#FFFFFF", "art-white": "#FFFFFF", "art-paper-line": "#E4D6BC", "kite-blue-g": "#2A6FB5",
}

ROOT = """
:root {
  /* page and margins (theme tokens, unchanged) */
  --zero: 0in; --page: 8.5in; --bleed: 0.125in; --spine-w: 0.0587in; --wrap-w: 17.32in; --wrap-h: 8.75in;
  --m-edge: 0.5in; --m-top: 0.6in; --m-bottom: 0.6in; --m-inner: 0.8in; --m-outer: 0.6in; --m-cover: 0.7in;
  --sp-1: 0.08in; --sp-2: 0.16in; --sp-3: 0.24in; --sp-4: 0.4in; --sp-5: 0.6in; --sp-6: 0.9in;
  --frame-h: 4.6in; --frame-radius: 0.3in; --frame-border: 0.07in; --tab-radius: 0.2in;
  --radius-s: 0.12in; --radius-m: 0.2in; --rule-w: 0.02in; --dot-w: 0.03in;
  /* fonts: Latin first (digits, English words), then Noto Nastaliq Urdu for the Arabic-script letters.
     System fonts, no web fonts; the production font is Phase 4's (licensing, embedding). */
  --font-display: "Arial Rounded MT Bold", "SF Pro Rounded", "Avenir Next", "Noto Nastaliq Urdu", sans-serif;
  --font-story: "Chalkboard SE", "Comic Sans MS", "Avenir Next", "Noto Nastaliq Urdu", sans-serif;
  --font-body: "Avenir Next", "Helvetica Neue", "Noto Nastaliq Urdu", sans-serif;
  /* type scale (theme tokens, unchanged) */
  --fs-cover-title: 54pt; --fs-title: 42pt; --fs-h2: 30pt; --fs-story: 24pt; --fs-tab: 18pt; --fs-lead: 20pt;
  --fs-body: 16pt; --fs-small: 12pt; --fs-folio: 14pt; --fs-back-title: 30pt; --fs-back: 15pt;
  --lh-story: 1.42; --lh-body: 1.38; --lh-tight: 1.12;
  --track: 0.04em; --cover-art-h: 5.35in; --byline-top: 3.05in; --measure-copy: 4.4in; --vig-size: 2.6in; --toc-num-w: 0.5in;
  --barcode-w: 2in; --barcode-h: 1.2in; --barcode-inset: 0.25in;
  --fw-bold: 700; --fw-regular: 400;
  /* script tokens for Urdu (new; the theme has none): Nastaliq stacks its letters in tall diagonals, so a line needs
     more height than Latin, and the text block ends higher so the page number has a zone of its own. */
  --lh-nq-story: 2.85; --lh-nq-head: 2.1; --lh-nq-body: 2.1; --lh-nq-back: 2.3; --lh-nq-small: 2.8;
  --m-bottom-text: 0.9in; --m-folio: 0.55in; --m-head: 0.6in; --story-lines: 2;
  /* colours (theme tokens, unchanged) */
%COLORS%
}
"""

CSS = """
@page { size: var(--page) var(--page); margin: 0; }
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { background: var(--c-paper); color: var(--c-ink); font-family: var(--font-body); -webkit-print-color-adjust: exact; print-color-adjust: exact; }
.page { position: relative; width: var(--page); height: var(--page); overflow: hidden; background: var(--c-paper); }
.page + .page { break-before: page; }
/* mirrored: the binding is on the right, so an odd page, which is the left-hand page of its spread (page 1 stands alone on the right), has its inner margin on the right */
.odd { padding: var(--m-top) var(--m-inner) var(--m-bottom-text) var(--m-outer); }
.even { padding: var(--m-top) var(--m-outer) var(--m-bottom-text) var(--m-inner); }
.runhead { position: absolute; top: var(--m-head); font: var(--fw-regular) var(--fs-small)/var(--lh-nq-body) var(--font-body); color: var(--c-ink); }
.odd .runhead { left: var(--m-outer); text-align: left; }
.even .runhead { right: var(--m-outer); text-align: right; }
.folio { position: absolute; bottom: var(--m-folio); font: var(--fw-bold) var(--fs-folio)/1 var(--font-display); color: var(--c-ink); direction: ltr; }
.odd .folio { left: var(--m-outer); }
.even .folio { right: var(--m-outer); }
svg { display: block; width: 100%; height: 100%; }
%FILLS%
.frame svg, .cover .art svg, .vig svg { transform: scaleX(-1); }

/* story page */
.frame { position: relative; margin-top: var(--sp-4); height: var(--frame-h); border: var(--frame-border) solid var(--c-frame); border-radius: var(--frame-radius); overflow: hidden; background: var(--c-art-sky); }
.tab { position: absolute; top: var(--zero); right: var(--sp-3); padding: var(--zero) var(--sp-3); background: var(--c-accent-soft); color: var(--c-ink); font: var(--fw-bold) var(--fs-tab)/var(--lh-nq-head) var(--font-display); border-radius: var(--zero) var(--zero) var(--tab-radius) var(--tab-radius); }
.odd .tab { right: auto; left: var(--sp-3); }
.story { margin-top: var(--sp-1); text-wrap: balance; height: calc(var(--story-lines) * var(--fs-story) * var(--lh-nq-story)); font: var(--fw-regular) var(--fs-story)/var(--lh-nq-story) var(--font-story); color: var(--c-ink); }

/* covers */
.cover { background: var(--c-cover-bg); }
.cover .bgx { position: absolute; background: var(--c-cover-bg); left: calc(var(--zero) - var(--bl)); right: calc(var(--zero) - var(--br)); top: calc(var(--zero) - var(--bt)); bottom: calc(var(--zero) - var(--bb)); }
.cover .art { position: absolute; left: calc(var(--zero) - var(--bl)); right: calc(var(--zero) - var(--br)); bottom: calc(var(--zero) - var(--bb)); height: var(--cover-art-h); }
.cover h1 { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--m-cover); text-align: center; font: var(--fw-bold) var(--fs-cover-title)/var(--lh-nq-head) var(--font-display); color: var(--c-cover-title); }
.cover .byline { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--byline-top); text-align: center; font: var(--fw-bold) var(--fs-lead)/1 var(--font-display); color: var(--c-ink); }
.cover .byline span { display: inline-block; background: var(--c-paper); padding: var(--sp-1) var(--sp-3); border-radius: var(--radius-m); line-height: var(--lh-nq-head); }
.page .cover { --bl: var(--zero); --br: var(--zero); --bt: var(--zero); --bb: var(--zero); }

/* title, copyright, contents, blank */
.center { display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; }
.title-page h1 { font: var(--fw-bold) var(--fs-title)/var(--lh-nq-head) var(--font-display); color: var(--c-cover-title); }
.title-page .sub { margin-top: var(--sp-3); font: var(--fw-regular) var(--fs-lead)/var(--lh-nq-body) var(--font-story); color: var(--c-ink); }
.title-page .by { margin-top: var(--sp-5); font: var(--fw-bold) var(--fs-lead)/var(--lh-nq-head) var(--font-display); color: var(--c-ink); }
.title-page .vig { width: var(--vig-size); height: var(--vig-size); margin-bottom: var(--sp-4); }
.copyright { display: flex; flex-direction: column; justify-content: flex-end; font: var(--fw-regular) var(--fs-small)/var(--lh-nq-small) var(--font-body); color: var(--c-ink); }
.copyright p { margin-top: var(--sp-2); max-width: var(--measure-copy); }
.copyright .holder { font-weight: var(--fw-bold); }
h2 { font: var(--fw-bold) var(--fs-h2)/var(--lh-nq-head) var(--font-display); color: var(--c-cover-title); }
.toc h2 { margin-top: var(--sp-4); margin-bottom: var(--sp-3); }
.toc ol { list-style: none; }
.toc li { display: flex; align-items: baseline; padding: var(--sp-1) var(--zero); font: var(--fw-regular) var(--fs-lead)/var(--lh-nq-body) var(--font-story); color: var(--c-ink); }
.toc li .dots { flex: 1; border-bottom: var(--dot-w) dotted var(--c-ink); margin: var(--zero) var(--sp-2); transform: translateY(calc(-1 * var(--sp-2))); }
.toc li .n { display: inline-block; width: var(--toc-num-w); font-family: var(--font-display); color: var(--c-ink); }
.toc li .pg { font-family: var(--font-display); direction: ltr; }
.toc .sep { height: var(--sp-3); }

/* back cover. The author stays at the lower left: the barcode area is the printer's and keeps the lower right. */
.back .card { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--m-cover); background: var(--c-card); border-radius: var(--frame-radius); padding: var(--sp-4) var(--sp-5); }
.back h2 { font-size: var(--fs-back-title); text-align: center; margin-bottom: var(--sp-2); }
.back p { font: var(--fw-regular) var(--fs-back)/var(--lh-nq-back) var(--font-story); color: var(--c-ink); margin-bottom: var(--sp-2); }
.back .author { position: absolute; left: var(--m-cover); bottom: var(--m-cover); font: var(--fw-bold) var(--fs-lead)/var(--lh-nq-head) var(--font-display); color: var(--c-ink); background: var(--c-paper); padding: var(--zero) var(--sp-3); border-radius: var(--radius-m); }

/* wrap cover, left to right: front, spine, back (binding on the right) */
.wrap { position: relative; width: var(--wrap-w); height: var(--wrap-h); overflow: hidden; background: var(--c-cover-bg); }
.wrap .panel { position: absolute; top: var(--bleed); width: var(--page); height: var(--page); }
.wrap .panel.frontp { left: var(--bleed); --bl: var(--bleed); --br: var(--zero); --bt: var(--bleed); --bb: var(--bleed); }
.wrap .panel.backp { left: calc(var(--bleed) + var(--page) + var(--spine-w)); --bl: var(--zero); --br: calc(var(--wrap-w) - var(--bleed) - 2 * var(--page) - var(--spine-w)); --bt: var(--bleed); --bb: var(--bleed); }
.wrap .spine { position: absolute; left: calc(var(--bleed) + var(--page)); width: var(--spine-w); top: var(--zero); bottom: var(--zero); background: var(--c-spine); }
.guide { position: absolute; border: var(--rule-w) dashed var(--c-ink); }
.guide.trim { left: var(--bleed); top: var(--bleed); width: calc(2 * var(--page) + var(--spine-w)); height: var(--page); border-color: var(--c-kite-blue-g); }
.guide.barcode { background: var(--c-paper); border-style: solid; width: var(--barcode-w); height: var(--barcode-h); right: calc(var(--wrap-w) - var(--bleed) - 2 * var(--page) - var(--spine-w) + var(--barcode-inset)); top: calc(var(--bleed) + var(--page) - var(--barcode-h) - var(--barcode-inset)); font: var(--fw-bold) var(--fs-small)/1 var(--font-body); color: var(--c-ink); display: flex; align-items: center; justify-content: center; direction: ltr; }
.guide.sp-l, .guide.sp-r { top: var(--zero); bottom: var(--zero); width: var(--zero); border-width: var(--zero) var(--rule-w) var(--zero) var(--zero); }
.guide.sp-l { left: calc(var(--bleed) + var(--page)); }
.guide.sp-r { left: calc(var(--bleed) + var(--page) + var(--spine-w)); }
.guide-note { position: absolute; left: var(--bleed); bottom: var(--sp-1); font: var(--fw-regular) var(--fs-small)/1 var(--font-body); color: var(--c-ink); background: var(--c-paper); padding: var(--sp-1); direction: ltr; }
"""

Q1, Q2 = "\u201c", "\u201d"
PART1 = ("ہوا والی صبح", [
    "پِپ لومڑ جاگ اٹھا۔ دھوپ تیز تھی اور ہوا کھیل رہی تھی۔",
    f"بڑے درخت کے نیچے پِپ کو ایک سرخ پتنگ ملی۔ {Q1}واہ، کتنی پیاری!{Q2}",
    "پِپ پتنگ لے کر پہاڑی پر دوڑا۔ ہوا زور سے کھینچنے لگی۔",
    "سنسن! ڈور ہاتھ سے پھسل گئی۔ پتنگ اوپر، اوپر، اوپر اڑ گئی!"])
OTHER_PARTS = ["وہ کہاں گئی؟", "تھوڑی سی مدد", "اوپر، اوپر، سب ساتھ"]
TALK_T, KEY_T = "آؤ بات کریں اور کھیلیں", "جوابات کی کنجی"
DESC = [
    "چھوٹے لومڑ پِپ کو ایک بڑی سرخ پتنگ ملی، اور پھر ہوا اسے اڑا لے گئی۔",
    "وہ کہاں گئی؟ خرگوش، کچھوا اور الّو ہر ایک کچھ نہ کچھ جانتا ہے، اور سب مل کر کافی جانتے ہیں۔",
    "مدد مانگنے، شکریہ کہنے اور اچھا دن بانٹنے کی ایک نرم سی کہانی۔ ہر صفحے پر ایک تصویر اور چند الفاظ، بلند آواز سے پڑھنے (read aloud) کے لیے۔",
    "آخر میں چند مشورے، سوال اور ایک چھوٹا سا کھیل، مل کر لطف اٹھانے کے لیے۔",
]
FIRST, TALK, KEY = 5, 21, 24


def page(pg, cls, inner, head=None, folio=True):
    side = "odd" if pg % 2 == 1 else "even"
    h = f'<div class="runhead">{html.escape(head)}</div>' if head else ""
    f = f'<div class="folio">{pg}</div>' if folio else ""
    return f'<section class="page {side} {cls}" id="p{pg}">{h}{inner}{f}</section>'


def fills_css():
    return "\n".join(f".fill-{n} {{ fill: var(--c-art-{n}); }} .stroke-{n} {{ stroke: var(--c-art-{n}); }}" for n in art.PALETTE)


def cover_front():
    return (f'<div class="cover front"><div class="bgx"></div><div class="art">{art.cover_art()}</div>'
            f'<h1>{TITLE}</h1><div class="byline"><span>{AUTHOR}</span></div></div>')


def back_panel():
    paras = "".join(f"<p>{html.escape(p)}</p>" for p in DESC)
    return (f'<div class="cover back"><div class="bgx"></div><div class="card"><h2>{TITLE}</h2>{paras}</div>'
            f'<div class="author">{AUTHOR}</div></div>')


def story_pages():
    sc = art.scenes()
    out = []
    ptitle, sents = PART1
    for si, s in enumerate(sents):
        pg = FIRST + si
        tab = f'<div class="tab">حصہ 1: {html.escape(ptitle)}</div>' if si == 0 else ""
        inner = f'<figure class="frame">{sc[pg]}{tab}</figure><p class="story">{s}</p>'
        out.append(page(pg, "pg-story", inner, head=(TITLE if pg % 2 == 0 else f"حصہ 1: {ptitle}")))
    return out


def contents_page():
    rows = ""
    titles = [PART1[0]] + OTHER_PARTS
    for i, t in enumerate(titles):
        rows += f'<li><span class="n">{i+1}</span><span>{html.escape(t)}</span><span class="dots"></span><span class="pg">{FIRST + 4*i}</span></li>'
    rows += '<li class="sep"></li>'
    rows += f'<li><span>{TALK_T}</span><span class="dots"></span><span class="pg">{TALK}</span></li>'
    rows += f'<li><span>{KEY_T}</span><span class="dots"></span><span class="pg">{KEY}</span></li>'
    return page(4, "toc", f'<h2>فہرست</h2><ol>{rows}</ol>', folio=False)


def front_pages(print_mode):
    P = []
    if print_mode:
        P.append(page(1, "title-page center", f'<h1>{TITLE}</h1><div class="sub">{SUB}</div><div class="by">{AUTHOR}</div>', folio=False))
    else:
        P.append(f'<section class="page odd" id="p1">{cover_front()}</section>')
    P.append(page(2, "title-page center", f'<div class="vig">{art.vignette()}</div><h1>{TITLE}</h1><div class="sub">{SUB}</div><div class="by">{AUTHOR}</div>', folio=False))
    P.append(page(3, "copyright", f'<p class="holder">\u00a9 {YEAR} {AUTHOR}</p><p><i style="font-style:normal">{TITLE}</i></p><p>جملہ حقوق محفوظ ہیں۔ اس کتاب کا کوئی حصہ مصنف کی تحریری اجازت کے بغیر نقل یا تقسیم نہیں کیا جا سکتا۔</p>', folio=False))
    P.append(contents_page())
    return P


def doc(pages, title, extra_css=""):
    root = ROOT.replace("%COLORS%", "\n".join(f"  --c-{k}: {v};" for k, v in COLORS.items()))
    css = root + CSS.replace("%FILLS%", fills_css()) + extra_css
    return (f'<!DOCTYPE html>\n<html lang="ur" dir="rtl"><head><meta charset="utf-8"><title>{html.escape(title)}</title><style>{css}</style></head><body>\n'
            + "\n".join(pages) + "\n</body></html>\n")


def build():
    body = story_pages()
    screen = front_pages(False) + body + [f'<section class="page odd" id="p9">{back_panel()}</section>']
    open(os.path.join(HERE, "sample-screen.html"), "w").write(doc(screen, "Urdu picture book, screen PDF (excerpt)"))
    interior = front_pages(True) + body + ['<section class="page odd blank" id="p9"></section>']
    open(os.path.join(HERE, "sample-print-interior.html"), "w").write(doc(interior, "Urdu picture book, print interior (excerpt)"))
    wrap = f'<div class="wrap"><div class="spine"></div><div class="panel frontp">{cover_front()}</div><div class="panel backp">{back_panel()}</div></div>'
    pgcss = "@page { size: var(--wrap-w) var(--wrap-h); } "
    open(os.path.join(HERE, "sample-wrap-cover.html"), "w").write(doc([wrap], "Urdu picture book, wrap cover", pgcss))
    guides = (f'<div class="wrap"><div class="spine"></div><div class="panel frontp">{cover_front()}</div><div class="panel backp">{back_panel()}</div>'
              '<div class="guide trim"></div><div class="guide sp-l"></div><div class="guide sp-r"></div><div class="guide barcode">barcode area (clear)</div>'
              '<div class="guide-note">guides, not printed: blue dashed = trim; outside it = bleed; spine between the two lines. Left to right: front, spine, back.</div></div>')
    open(os.path.join(HERE, "sample-wrap-cover-guides.html"), "w").write(doc([guides], "Urdu picture book, wrap cover with guides", pgcss))


build()
print("ok")
