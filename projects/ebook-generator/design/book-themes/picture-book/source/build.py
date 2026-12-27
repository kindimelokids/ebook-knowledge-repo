import sys, html
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import art

OUT = os.path.dirname(os.path.dirname(os.path.abspath(__file__))) + "/"

TITLE = "Pip and the Big Red Kite"
SUB = "A story about friends who help"
AUTHOR = "Mira Anand"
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
    "art-flower-b": "#FFFFFF", "art-white": "#FFFFFF", "art-paper-line": "#E4D6BC",
    "art-sun-halo": "#D1E1C9", "art-sun-halo-eve": "#FACB8A", "art-hill-back": "#A3D79F", "art-hill-dark-back": "#82BE8C", "art-water-pale": "#97CEEC",
}

ROOT = """
:root {
  /* page and margins */
  --zero: 0in; --page: 8.5in; --bleed: 0.125in; --spine-w: 0.0587in; --wrap-w: 17.32in; --wrap-h: 8.75in;
  --m-edge: 0.5in; --band-h: 0.2in; --band-gap: 0.1in;
  --m-top: calc(var(--m-edge) + var(--band-h) + var(--band-gap)); --m-bottom: calc(var(--m-edge) + var(--band-h) + var(--band-gap)); --m-inner: 0.8in; --m-outer: 0.6in; --m-cover: 0.7in;
  /* spacing scale */
  --sp-1: 0.08in; --sp-2: 0.16in; --sp-3: 0.24in; --sp-4: 0.4in; --sp-5: 0.6in; --sp-6: 0.9in;
  /* image frame */
  --frame-h: 4.6in; --frame-radius: 0.3in; --frame-border: 0.07in; --tab-radius: 0.2in;
  --radius-s: 0.12in; --radius-m: 0.2in; --rule-w: 0.02in; --dot-w: 0.03in;
  /* fonts: system stacks; the production font is Phase 4's (licensing, embedding) */
  --font-display: "Arial Rounded MT Bold", "SF Pro Rounded", "Avenir Next", sans-serif;
  --font-story: "Chalkboard SE", "Comic Sans MS", "Avenir Next", sans-serif;
  --font-body: "Avenir Next", "Helvetica Neue", Arial, sans-serif;
  /* type scale */
  --fs-cover-title: 54pt; --fs-title: 42pt; --fs-h2: 30pt; --fs-story: 24pt; --fs-tab: 18pt; --fs-lead: 20pt;
  --fs-body: 16pt; --fs-small: 12pt; --fs-folio: 14pt; --fs-qmark: 40pt; --fs-back-title: 30pt; --fs-back: 15pt;
  --lh-story: 1.42; --lh-body: 1.38; --lh-tight: 1.12;
  --track: 0.04em; --cover-art-h: 5.35in; --byline-top: 3.05in; --measure-copy: 4.4in; --vig-size: 2.6in; --wk-w: 0.9in; --wk-h: 1.8in; --toc-num-w: 0.5in; --barcode-w: 2in; --barcode-h: 1.2in; --barcode-inset: 0.25in;
  --fw-bold: 700; --fw-regular: 400; --fw-display: 400;
  /* colours */
%COLORS%
}
"""

CSS = """
@page { size: var(--page) var(--page); margin: 0; }
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { background: var(--c-paper); color: var(--c-ink); font-family: var(--font-body); -webkit-print-color-adjust: exact; print-color-adjust: exact; }
.page { position: relative; width: var(--page); height: var(--page); overflow: hidden; background: var(--c-paper); }
.page + .page { break-before: page; }
.recto { padding: var(--m-top) var(--m-outer) var(--m-bottom) var(--m-inner); }
.verso { padding: var(--m-top) var(--m-inner) var(--m-bottom) var(--m-outer); }
.runhead { position: absolute; top: var(--m-edge); height: var(--band-h); line-height: var(--band-h); font: var(--fw-regular) var(--fs-small)/var(--band-h) var(--font-body); letter-spacing: var(--track); color: var(--c-ink); }
.recto .runhead { right: var(--m-outer); text-align: right; }
.verso .runhead { left: var(--m-outer); }
.folio { position: absolute; bottom: var(--m-edge); height: var(--band-h); line-height: var(--band-h); font: var(--fw-display) var(--fs-folio)/var(--band-h) var(--font-display); color: var(--c-ink); }
.recto .folio { right: var(--m-outer); }
.verso .folio { left: var(--m-outer); }
svg { display: block; width: 100%; height: 100%; }
%FILLS%
.qmark { font-family: var(--font-display); font-size: var(--fs-qmark); fill: var(--c-art-fox-dark); }
.qmark.small { font-size: var(--fs-lead); fill: var(--c-ink); }

/* story page */
.frame { position: relative; margin-top: var(--sp-2); height: var(--frame-h); border: var(--frame-border) solid var(--c-frame); border-radius: var(--frame-radius); overflow: hidden; background: var(--c-art-sky); }
.tab { position: absolute; top: var(--zero); left: var(--sp-3); padding: var(--sp-1) var(--sp-3); background: var(--c-accent-soft); color: var(--c-ink); font: var(--fw-display) var(--fs-tab)/var(--lh-tight) var(--font-display); border-radius: var(--zero) var(--zero) var(--tab-radius) var(--tab-radius); }
.recto .tab { left: auto; right: var(--sp-3); }
.story { margin-top: var(--sp-3); font: var(--fw-regular) var(--fs-story)/var(--lh-story) var(--font-story); color: var(--c-ink); }

/* covers */
.cover { background: var(--c-cover-bg); }
.cover .bgx { position: absolute; background: var(--c-cover-bg); left: calc(var(--zero) - var(--bl)); right: calc(var(--zero) - var(--br)); top: calc(var(--zero) - var(--bt)); bottom: calc(var(--zero) - var(--bb)); }
.cover .art { position: absolute; left: calc(var(--zero) - var(--bl)); right: calc(var(--zero) - var(--br)); bottom: calc(var(--zero) - var(--bb)); height: var(--cover-art-h); }
.cover h1 { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--m-cover); text-align: center; font: var(--fw-display) var(--fs-cover-title)/var(--lh-tight) var(--font-display); color: var(--c-cover-title); }
.cover .byline { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--byline-top); text-align: center; font: var(--fw-display) var(--fs-lead)/1 var(--font-display); color: var(--c-ink); }
.cover .byline span { display: inline-block; background: var(--c-paper); padding: var(--sp-1) var(--sp-3); border-radius: var(--radius-m); }
.page .cover { --bl: var(--zero); --br: var(--zero); --bt: var(--zero); --bb: var(--zero); }

/* title, copyright, contents, blank */
.center { display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; }
.title-page h1 { font: var(--fw-display) var(--fs-title)/var(--lh-tight) var(--font-display); color: var(--c-cover-title); }
.title-page .sub { margin-top: var(--sp-3); font: var(--fw-regular) var(--fs-lead)/var(--lh-body) var(--font-story); color: var(--c-ink); }
.title-page .by { margin-top: var(--sp-5); font: var(--fw-display) var(--fs-lead)/1 var(--font-display); color: var(--c-ink); }
.title-page .vig { width: var(--vig-size); height: var(--vig-size); margin-bottom: var(--sp-4); }
.copyright { display: flex; flex-direction: column; justify-content: flex-end; font: var(--fw-regular) var(--fs-small)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.copyright p { margin-top: var(--sp-2); max-width: var(--measure-copy); }
.copyright .holder { font-weight: var(--fw-bold); }
h2 { font: var(--fw-display) var(--fs-h2)/var(--lh-tight) var(--font-display); color: var(--c-cover-title); }
.toc h2 { margin-top: var(--sp-5); margin-bottom: var(--sp-4); }
.toc ol { list-style: none; }
.toc li { display: flex; align-items: baseline; padding: var(--sp-2) var(--zero); font: var(--fw-regular) var(--fs-lead)/var(--lh-body) var(--font-story); color: var(--c-ink); }
.toc li .dots { flex: 1; border-bottom: var(--dot-w) dotted var(--c-ink); margin: var(--zero) var(--sp-2); transform: translateY(calc(-1 * var(--sp-1))); }
.toc li .n { display: inline-block; width: var(--toc-num-w); font-family: var(--font-display); color: var(--c-ink); }
.toc li .pg { font-family: var(--font-display); }
.toc .sep { height: var(--sp-3); }

/* extras */
.extra h2 { margin-top: var(--zero); }
.extra .lead { margin-top: var(--sp-2); font: var(--fw-regular) var(--fs-body)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.sec { margin-top: var(--sp-3); }
.sec.top { margin-top: var(--zero); }
.sec.top .lead { margin-bottom: var(--sp-3); }
.sec h3 { font: var(--fw-display) var(--fs-lead)/var(--lh-tight) var(--font-display); color: var(--c-ink); margin-bottom: var(--sp-2); }
.tips li { list-style: none; display: flex; gap: var(--sp-3); margin-bottom: var(--sp-2); font: var(--fw-regular) var(--fs-body)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.badge { flex: none; width: var(--sp-5); height: var(--sp-5); border-radius: 50%; background: var(--c-accent); color: var(--c-ink); display: flex; align-items: center; justify-content: center; font: var(--fw-display) var(--fs-lead)/1 var(--font-display); }
.badge.sm { width: var(--sp-4); height: var(--sp-4); font-size: var(--fs-body); background: var(--c-accent-soft); }
.worksheet { display: flex; gap: var(--sp-4); background: var(--c-card); border-radius: var(--radius-m); padding: var(--sp-3) var(--sp-4); font: var(--fw-regular) var(--fs-body)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.worksheet .wk { width: var(--wk-w); height: var(--wk-h); flex: none; background: var(--c-paper); border-radius: var(--radius-s); }
.worksheet ol { margin-left: var(--sp-3); }
.worksheet li { margin-bottom: var(--sp-2); }
.blanks { display: inline-flex; gap: var(--sp-1); vertical-align: middle; }
.blanks i { display: inline-block; width: var(--sp-4); height: var(--sp-4); border: var(--rule-w) solid var(--c-ink); border-radius: 50%; background: var(--c-paper); }
.q { display: flex; gap: var(--sp-3); margin-bottom: var(--sp-3); font: var(--fw-regular) var(--fs-body)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.q .opts { display: flex; gap: var(--sp-3); margin-top: var(--sp-1); flex-wrap: wrap; }
.q .opt { display: inline-flex; align-items: center; gap: var(--sp-1); }
.q .opt b { display: inline-flex; width: var(--sp-4); height: var(--sp-4); border: var(--rule-w) solid var(--c-ink); border-radius: 50%; align-items: center; justify-content: center; font: var(--fw-display) var(--fs-small)/1 var(--font-display); flex: none; }
.q .text { font-weight: var(--fw-bold); }
.q > div:last-child { flex: 1; }
.lines { margin-top: var(--sp-2); }
.lines i { display: block; height: var(--sp-4); border-bottom: var(--rule-w) solid var(--c-ink); }
.key dl { margin-top: var(--sp-2); }
.key dt { font: var(--fw-display) var(--fs-body)/var(--lh-body) var(--font-display); color: var(--c-ink); margin-top: var(--sp-2); }
.key dd { font: var(--fw-regular) var(--fs-body)/var(--lh-body) var(--font-body); color: var(--c-ink); }
.key .keyh { font: var(--fw-display) var(--fs-lead)/1 var(--font-display); color: var(--c-ink); }
.key .grp { margin-top: var(--sp-4); }

/* back cover */
.back .card { position: absolute; left: var(--m-cover); right: var(--m-cover); top: var(--m-cover); background: var(--c-card); border-radius: var(--frame-radius); padding: var(--sp-4) var(--sp-5); }
.back h2 { font-size: var(--fs-back-title); text-align: center; margin-bottom: var(--sp-3); }
.back p { font: var(--fw-regular) var(--fs-back)/var(--lh-body) var(--font-story); color: var(--c-ink); margin-bottom: var(--sp-2); }
.back .author { position: absolute; left: var(--m-cover); bottom: var(--m-cover); font: var(--fw-display) var(--fs-lead)/1 var(--font-display); color: var(--c-ink); background: var(--c-paper); padding: var(--sp-1) var(--sp-3); border-radius: var(--radius-m); }

/* wrap cover */
.wrap { position: relative; width: var(--wrap-w); height: var(--wrap-h); overflow: hidden; background: var(--c-cover-bg); }
.wrap .panel { position: absolute; top: var(--bleed); width: var(--page); height: var(--page); }
.wrap .panel.backp { left: var(--bleed); --bl: var(--bleed); --br: var(--zero); --bt: var(--bleed); --bb: var(--bleed); }
.wrap .panel.frontp { left: calc(var(--bleed) + var(--page) + var(--spine-w)); --bl: var(--zero); --br: calc(var(--wrap-w) - var(--bleed) - 2 * var(--page) - var(--spine-w)); --bt: var(--bleed); --bb: var(--bleed); }
.wrap .spine { position: absolute; left: calc(var(--bleed) + var(--page)); width: var(--spine-w); top: var(--zero); bottom: var(--zero); background: var(--c-spine); }
.guide { position: absolute; border: var(--rule-w) dashed var(--c-ink); }
.guide.trim { left: var(--bleed); top: var(--bleed); width: calc(2 * var(--page) + var(--spine-w)); height: var(--page); border-color: var(--c-kite-blue-g); }
.guide.barcode { background: var(--c-paper); border-style: solid; width: var(--barcode-w); height: var(--barcode-h); left: calc(var(--bleed) + var(--page) - var(--barcode-w) - var(--barcode-inset)); top: calc(var(--bleed) + var(--page) - var(--barcode-h) - var(--barcode-inset)); font: var(--fw-bold) var(--fs-small)/1 var(--font-body); display: flex; align-items: center; justify-content: center; }
.guide.sp-l, .guide.sp-r { top: var(--zero); bottom: var(--zero); width: var(--zero); border-width: var(--zero) var(--rule-w) var(--zero) var(--zero); }
.guide.sp-l { left: calc(var(--bleed) + var(--page)); }
.guide.sp-r { left: calc(var(--bleed) + var(--page) + var(--spine-w)); }
.guide-note { position: absolute; left: var(--bleed); bottom: var(--sp-1); font: var(--fw-regular) var(--fs-small)/1 var(--font-body); color: var(--c-ink); background: var(--c-paper); padding: var(--sp-1); }
"""

PARTS = [
    ("A Windy Morning", [
        "Pip the fox woke up. The sun was bright and the wind was playing.",
        "Under the big tree, Pip found a red kite. \u201cOh, how lovely!\u201d",
        "Pip ran up the hill with the kite. The wind pulled and tugged.",
        "Whoosh! The string slipped away. The kite flew up, up, up!"]),
    ("Where Did It Go?", [
        "Pip looked left. Pip looked right. There was no kite anywhere.",
        "Bunny hopped over. \u201cI saw it fly toward the pond!\u201d",
        "At the pond, Turtle looked up. \u201cNot here, Pip. Try the old oak.\u201d",
        "High in the oak sat Owl. \u201cHoo! I can see your kite,\u201d said Owl."]),
    ("A Little Help", [
        "The kite was stuck in the tallest branch. Pip could not reach it.",
        "Turtle stood still. Bunny climbed up. Pip climbed up too.",
        "Pip stretched and stretched. \u201cGot it!\u201d",
        "Down they came, safe and sound, with the red kite."]),
    ("Up, Up, Together", [
        "\u201cLet\u2019s fly it together!\u201d said Pip. Everyone held the string.",
        "The wind blew soft and kind. The kite danced and danced.",
        "Owl flew beside the kite as the sun turned gold.",
        "Pip smiled. Good friends make every day bright. The end."]),
]

FIRST_STORY_PAGE = 5
TALK = 21
KEY = 24
BACK = 25
TOTAL = 25


def runhead_text(pg, kind, part=None):
    if pg % 2 == 0:
        return TITLE
    return part if part else TITLE


def page(pg, cls, inner, head=None, folio=True, extra=""):
    side = "recto" if pg % 2 == 1 else "verso"
    h = f'<div class="runhead">{html.escape(head)}</div>' if head else ""
    f = f'<div class="folio">{pg}</div>' if folio else ""
    return f'<section class="page {side} {cls}" id="p{pg}" {extra}>{h}{inner}{f}</section>'


def fills_css():
    out = []
    for n in art.PALETTE:
        out.append(f".fill-{n} {{ fill: var(--c-art-{n}); }} .stroke-{n} {{ stroke: var(--c-art-{n}); }}")
    return "\n".join(out)


def cover_front(bleed=False):
    return (f'<div class="cover front"><div class="bgx"></div><div class="art">{art.cover_art()}</div>'
            f'<h1>{TITLE}</h1><div class="byline"><span>by {AUTHOR}</span></div></div>')


DESC = [
    "Pip the little fox found a big red kite, and then the wind took it away.",
    "Where did it go? Bunny, Turtle and Owl each know a little bit, and together they know enough.",
    "A gentle story about asking for help, saying thank you and sharing a good day. One picture and a few words on every page, made for reading aloud.",
    "At the end, a few tips, questions and a little game to enjoy together.",
]


def back_panel():
    paras = "".join(f"<p>{html.escape(p)}</p>" for p in DESC)
    return (f'<div class="cover back"><div class="bgx"></div><div class="card"><h2>{TITLE}</h2>{paras}</div>'
            f'<div class="author">{AUTHOR}</div></div>')


def story_pages():
    sc = art.scenes()
    out = []
    pg = FIRST_STORY_PAGE
    for pi, (ptitle, sents) in enumerate(PARTS):
        for si, s in enumerate(sents):
            tab = f'<div class="tab">Part {pi+1}: {html.escape(ptitle)}</div>' if si == 0 else ""
            inner = f'<figure class="frame">{sc[pg]}{tab}</figure><p class="story">{s}</p>'
            out.append(page(pg, "pg-story", inner, head=runhead_text(pg, "s", f"Part {pi+1}: {ptitle}")))
            pg += 1
    return out


def contents_page():
    rows = ""
    start = FIRST_STORY_PAGE
    for i, (t, _) in enumerate(PARTS):
        rows += f'<li><span class="n">{i+1}</span><span>{html.escape(t)}</span><span class="dots"></span><span class="pg">{start + 4*i}</span></li>'
    rows += '<li class="sep"></li>'
    rows += f'<li><span>Let\u2019s talk and play</span><span class="dots"></span><span class="pg">{TALK}</span></li>'
    rows += f'<li><span>Answer key</span><span class="dots"></span><span class="pg">{KEY}</span></li>'
    return page(4, "toc", f'<h2>Contents</h2><ol>{rows}</ol>', folio=False)


def extras_pages():
    P = []
    P.append(page(21, "extra", f"""
<h2>Let\u2019s talk and play</h2><p class="lead">For the grown-up and the child to share after the story.</p>
<div class="sec"><h3>Tips for reading together</h3><ul class="tips">
<li><span class="badge sm">1</span><span>Read slowly, and let your child say \u201cwhoosh\u201d each time the wind blows.</span></li>
<li><span class="badge sm">2</span><span>Stop on each picture and ask, \u201cWhat can you see?\u201d before you read the words.</span></li>
<li><span class="badge sm">3</span><span>Read it again tomorrow. Children love to hear a favourite story twice.</span></li></ul></div>
<div class="sec"><h3>Worksheet: Make a kite</h3><div class="worksheet"><div class="wk">{art.worksheet_kite()}</div>
<div><ol><li>Colour the kite with your favourite colours.</li><li>Draw three bows on the tail. <span class="blanks"><i></i><i></i><i></i></span></li>
<li>How many friends helped Pip? Write the number: <span class="blanks"><i></i></span></li></ol></div></div></div>""", head="Let\u2019s talk and play"))
    mcq = [
        ("What did Pip find under the big tree?", ["a red kite", "a blue ball", "a yellow hat"]),
        ("Who saw the kite fly toward the pond?", ["Owl", "Bunny", "Turtle"]),
        ("Where was the kite stuck?", ["in the pond", "on the hill", "in the tallest branch"]),
        ("Who stood at the bottom of the tower?", ["Turtle", "Bunny", "Pip"]),
        ("How does the story end?", ["Pip is sad", "Friends fly the kite together", "The kite is lost"]),
    ]
    q = ""
    for i, (t, o) in enumerate(mcq):
        opts = "".join(f'<span class="opt"><b>{"ABC"[k]}</b>{html.escape(x)}</span>' for k, x in enumerate(o))
        q += f'<div class="q"><span class="badge sm">{i+1}</span><div><div class="text">{html.escape(t)}</div><div class="opts">{opts}</div></div></div>'
    P.append(page(22, "extra", f'<div class="sec top"><h3>Pick the answer</h3><p class="lead">A grown-up reads each question and the three answers. Point to one.</p>{q}</div>', head=TITLE))
    qna = ["How did Pip\u2019s friends help him?", "How do you think Pip felt when the kite flew away?", "Who helps you when you feel stuck?"]
    qq = "".join(f'<div class="q"><span class="badge sm">{i+1}</span><div><div class="text">{t}</div><div class="lines"><i></i><i></i></div></div></div>' for i, t in enumerate(qna))
    P.append(page(23, "extra", f'<div class="sec top"><h3>Let\u2019s talk about it</h3><p class="lead">Talk about each question together. A grown-up can write down what the child says.</p>{qq}</div>', head="Let\u2019s talk and play"))
    P.append(page(24, "extra key", f"""<h2>Answer key</h2>
<div class="grp"><h3 class="keyh">Let\u2019s talk and play</h3>
<dl><dt>Pick the answer</dt><dd>1. A &nbsp; 2. B &nbsp; 3. C &nbsp; 4. A &nbsp; 5. B</dd>
<dt>1. How did Pip\u2019s friends help him?</dt><dd>Owl showed where the kite was. Turtle, Bunny and Pip stood one on top of the other, and Pip reached the kite.</dd>
<dt>2. How do you think Pip felt when the kite flew away?</dt><dd>Sad and surprised. Later he felt happy, because his friends helped him.</dd>
<dt>3. Who helps you when you feel stuck?</dt><dd>Any kind answer is right, for example a parent, a teacher, a brother, a sister or a friend.</dd></dl></div>""", head=TITLE))
    return P


def front_pages(print_mode=False):
    P = []
    if print_mode:
        P.append(page(1, "title-page center", f'<h1>{TITLE}</h1><div class="sub">{SUB}</div><div class="by">{AUTHOR}</div>', folio=False))
    else:
        P.append(f'<section class="page recto" id="p1">{cover_front()}</section>')
    P.append(page(2, "title-page center", f'<div class="vig">{art.vignette()}</div><h1>{TITLE}</h1><div class="sub">{SUB}</div><div class="by">{AUTHOR}</div>', folio=False))
    P.append(page(3, "copyright", f'<p class="holder">\u00a9 {YEAR} {AUTHOR}</p><p><i>{TITLE}</i></p><p>All rights reserved. No part of this book may be copied or shared without the written permission of the author.</p>', folio=False))
    P.append(contents_page())
    return P


def doc(pages, title, extra_css=""):
    root = ROOT.replace("%COLORS%", "\n".join(f"  --c-{k}: {v};" for k, v in COLORS.items()))
    css = (root + CSS.replace("%FILLS%", fills_css()) + extra_css)
    return f'<!DOCTYPE html>\n<html lang="en"><head><meta charset="utf-8"><title>{html.escape(title)}</title><style>{css}</style></head><body>\n' + "\n".join(pages) + "\n</body></html>\n"


def build():
    body = story_pages() + extras_pages()
    screen = front_pages(False) + body + [f'<section class="page verso" id="p25">{back_panel()}</section>']
    assert len(screen) == TOTAL, len(screen)
    open(OUT + "sample-screen.html", "w").write(doc(screen, TITLE + " - screen PDF"))
    interior = front_pages(True) + body + ['<section class="page verso blank" id="p25"></section>']
    open(OUT + "sample-print-interior.html", "w").write(doc(interior, TITLE + " - print interior"))
    wrap = (f'<div class="wrap"><div class="spine"></div><div class="panel backp">{back_panel()}</div><div class="panel frontp">{cover_front()}</div></div>')
    open(OUT + "sample-wrap-cover.html", "w").write(doc([wrap], TITLE + " - wrap cover", "@page { size: var(--wrap-w) var(--wrap-h); } "))
    guides = (f'<div class="wrap"><div class="spine"></div><div class="panel backp">{back_panel()}</div><div class="panel frontp">{cover_front()}</div>'
              '<div class="guide trim"></div><div class="guide sp-l"></div><div class="guide sp-r"></div><div class="guide barcode">barcode area (clear)</div>'
              '<div class="guide-note">dashed blue = trim line; outside it = 0.125 in bleed; spine between the two vertical lines</div></div>')
    open(OUT + "sample-wrap-cover-guides.html", "w").write(doc([guides], TITLE + " - wrap cover with guides", "@page { size: var(--wrap-w) var(--wrap-h); } "))


COLORS["kite-blue-g"] = "#2A6FB5"
build()
