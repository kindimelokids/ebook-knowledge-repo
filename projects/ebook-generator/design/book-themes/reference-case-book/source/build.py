import html, re, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from data import *

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

# ------------------------------------------------------------------ tokens
T = {
 # colour
 "c-navy": "#14284B", "c-navy-2": "#25427A", "c-ink": "#1B1F27", "c-muted": "#566070",
 "c-rule": "#C5CEDD", "c-tint": "#E7EDF7", "c-paper": "#FFFFFF", "c-on-navy": "#FFFFFF",
 "c-on-navy-soft": "#C9D5EA", "c-dose": "#A84300", "c-alert": "#A8201A", "c-alert-tint": "#FBEBE9",
 "c-accent": "#F0A03C",
 # fonts
 "f-display": 'Georgia, "Times New Roman", serif',
 "f-body": '"Avenir Next", "Helvetica Neue", Arial, sans-serif',
 # type scale
 "t-cover": "38pt", "t-title": "30pt", "t-h1": "22pt", "t-h2": "17pt", "t-h3": "8.5pt",
 "t-body": "10.5pt", "t-lead": "11.5pt", "t-small": "8pt",
 "lh-body": "1.4", "lh-tight": "1.15", "ls-caps": "0.12em",
 # spacing
 "s-1": "3pt", "s-2": "6pt", "s-3": "9pt", "s-4": "14pt", "s-5": "22pt", "s-6": "36pt", "s-7": "64pt",
 # page and margins
 "page-w": "8.27in", "page-h": "11.69in",
 "m-top": "0.85in", "m-bottom": "0.8in", "m-side": "0.8in",
 "rh-top": "0.42in", "pn-bottom": "0.38in",
 # rules, radius
 "rule-1": "0.75pt", "rule-2": "2pt", "rule-3": "5pt", "r-1": "3pt", "r-2": "6pt",
 # image frames
 "frame-cover-w": "6.67in", "frame-cover-h": "6.0in",
 "frame-case-h": "2.0in", "band-h": "0.72in", "label-w": "1.4in",
 # print
 "measure": "5.4in", "case-rows": "1.15fr .8fr 1fr 1.3fr 1.1fr .7fr 1fr", "p-black": "#000000", "p-rh-top": "0.6in", "p-pn-bottom": "0.6in", "bleed": "0.125in", "page-box-h": "841.92pt", "spine-per-page": "0.002347in", "barcode-w": "2in", "barcode-h": "1.2in",
}
PAGE_W, PAGE_H = 8.27, 11.69
BLEED = 0.125
SPINE_PER_PAGE = 0.002347

CSS = """
*{box-sizing:border-box}
html,body{margin:0;padding:0}
body{font-family:var(--f-body);font-size:var(--t-body);line-height:var(--lh-body);color:var(--c-ink);-webkit-print-color-adjust:exact;print-color-adjust:exact;background:var(--c-paper)}
.page{width:var(--page-w);height:var(--page-h);position:relative;overflow:hidden;padding:var(--m-top) var(--m-side) var(--m-bottom);display:flex;flex-direction:column;background:var(--c-paper);break-after:page}
.page:last-child{break-after:auto}
h1,h2,h3,p,ol,ul{margin:0;padding:0}
ul,ol{list-style:none}
.rh{position:absolute;top:var(--rh-top);left:var(--m-side);right:var(--m-side);display:flex;justify-content:space-between;font-size:var(--t-small);color:var(--c-muted);border-bottom:var(--rule-1) solid var(--c-rule);padding-bottom:var(--s-1)}
.pn{position:absolute;bottom:var(--pn-bottom);left:0;right:0;text-align:center;font-size:var(--t-small);color:var(--c-muted)}
.caps{font-size:var(--t-h3);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700}
/* covers */
.cover{background:var(--c-navy);color:var(--c-on-navy)}
.page.cover{height:var(--page-box-h)}
.cover .caps{color:var(--c-accent)}
.cover-front{align-items:flex-start}
.cover-title{font-family:var(--f-display);font-size:var(--t-cover);line-height:var(--lh-tight);font-weight:700;margin-top:var(--s-4)}
.cover-sub{font-size:var(--t-lead);color:var(--c-on-navy-soft);margin-top:var(--s-3);max-width:var(--measure)}
.cover-rule{width:var(--s-7);height:var(--rule-3);background:var(--c-accent);margin-top:var(--s-5)}
.cover-art{width:var(--frame-cover-w);height:var(--frame-cover-h);margin-top:var(--s-5);border-radius:var(--r-2);overflow:hidden;flex:none}
.cover-art svg{display:block;width:100%;height:100%}
.cover-author{margin-top:auto;font-size:var(--t-lead);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700}
.back-title{font-family:var(--f-display);font-size:var(--t-h1);font-weight:700;line-height:var(--lh-tight);margin-top:var(--s-3)}
.back-desc{margin-top:var(--s-5);display:flex;flex-direction:column;gap:var(--s-3);font-size:var(--t-lead);line-height:var(--lh-body);color:var(--c-on-navy-soft);max-width:var(--measure)}
.back-author{margin-top:auto;font-size:var(--t-lead);font-weight:700;letter-spacing:var(--ls-caps);text-transform:uppercase}
.barcode-zone{position:absolute;right:var(--m-side);bottom:var(--m-bottom);width:var(--barcode-w);height:var(--barcode-h)}
/* front matter */
.tp{justify-content:center}
.tp-title{font-family:var(--f-display);font-size:var(--t-title);line-height:var(--lh-tight);font-weight:700;color:var(--c-navy)}
.tp-sub{font-size:var(--t-lead);color:var(--c-muted);margin-top:var(--s-3);max-width:var(--measure)}
.tp-rule{width:var(--s-7);height:var(--rule-3);background:var(--c-accent);margin:var(--s-5) 0}
.tp-author{font-size:var(--t-lead);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700;color:var(--c-navy)}
.cr{justify-content:flex-end;font-size:var(--t-small);color:var(--c-muted);gap:var(--s-2)}
.cr .t{color:var(--c-ink);font-weight:700}
.h-page{font-family:var(--f-display);font-size:var(--t-h1);color:var(--c-navy);font-weight:700;line-height:var(--lh-tight);padding-bottom:var(--s-3);border-bottom:var(--rule-2) solid var(--c-navy);margin-bottom:var(--s-4)}
.disc{display:flex;flex-direction:column;flex:1}
.disc p{margin-bottom:var(--s-3);font-size:var(--t-lead);line-height:var(--lh-body)}
.disc .sample{margin-top:auto;border:var(--rule-1) dashed var(--c-muted);padding:var(--s-3);font-size:var(--t-small);color:var(--c-muted);border-radius:var(--r-1)}
.toc-ch{display:flex;align-items:baseline;gap:var(--s-2);margin-top:var(--s-4);font-weight:700;color:var(--c-navy);font-size:var(--t-lead)}
.toc-case{display:flex;align-items:baseline;gap:var(--s-2);margin-left:var(--s-5);margin-top:var(--s-1);font-size:var(--t-body)}
.toc-ch .lead,.toc-case .lead{flex:1;border-bottom:var(--rule-1) dotted var(--c-muted);transform:translateY(calc(-1 * var(--s-1)))}
/* band */
.band{height:var(--band-h);flex:none;display:flex;flex-direction:column;justify-content:center;padding:0 var(--s-4);border-radius:var(--r-1);background:var(--c-tint);color:var(--c-navy)}
.band .small{font-size:var(--t-h3);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700}
.band.first{background:var(--c-navy);color:var(--c-on-navy)}
.band.first .small{color:var(--c-accent)}
.band .big{font-family:var(--f-display);font-size:var(--t-h1);font-weight:700;line-height:var(--lh-tight)}
/* case page */
.case-head{margin-top:var(--s-3);margin-bottom:var(--s-2)}
.case-no{color:var(--c-dose);font-size:var(--t-h3);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700}
.case-title{font-family:var(--f-display);font-size:var(--t-h2);color:var(--c-navy);font-weight:700;line-height:var(--lh-tight)}
.photo{height:var(--frame-case-h);flex:none;border-radius:var(--r-2);overflow:hidden}
.photo svg{display:block;width:100%;height:100%}
.parts{flex:1;min-height:0;margin-top:var(--s-3);display:grid;grid-template-rows:var(--case-rows)}
.part{display:grid;grid-template-columns:var(--label-w) 1fr;border-top:var(--rule-1) solid var(--c-rule);padding:var(--s-2) 0;min-height:0;overflow:hidden}
.part .lab{font-size:var(--t-h3);letter-spacing:var(--ls-caps);text-transform:uppercase;font-weight:700;color:var(--c-navy)}
.part li{position:relative;padding-left:var(--s-3)}
.part li::before{content:"";position:absolute;left:0;top:var(--s-2);width:var(--s-1);height:var(--s-1);background:var(--c-navy-2);border-radius:var(--s-1)}
.part ol{counter-reset:n}
.part ol li{counter-increment:n;padding-left:var(--s-4)}
.part ol li::before{content:counter(n);top:0;width:auto;height:auto;background:none;color:var(--c-navy-2);font-weight:700}
.dose{color:var(--c-dose);font-weight:700}
.note{color:var(--c-muted)}
.part.cx{background:var(--c-alert-tint);border-top-color:var(--c-alert);border-top-width:var(--rule-2);padding-left:var(--s-2);padding-right:var(--s-2);border-radius:var(--r-1)}
.part.cx .lab{color:var(--c-alert)}
.part.cx li::before{background:var(--c-alert)}
/* extras */
.h3x{font-family:var(--f-display);font-size:var(--t-h2);color:var(--c-navy);font-weight:700;margin:var(--s-4) 0 var(--s-2);padding-left:var(--s-3);border-left:var(--rule-3) solid var(--c-accent);line-height:var(--lh-tight)}
.tips{display:grid;grid-template-columns:1fr 1fr 1fr;gap:var(--s-3)}
.tip{background:var(--c-tint);border-left:var(--rule-3) solid var(--c-navy-2);border-radius:var(--r-1);padding:var(--s-3)}
.tip b{display:block;color:var(--c-navy);margin-bottom:var(--s-1)}
.ws-intro{color:var(--c-muted);margin-bottom:var(--s-2)}
table.ws{width:100%;border-collapse:collapse}
table.ws th{background:var(--c-navy);color:var(--c-on-navy);text-align:left;font-size:var(--t-h3);letter-spacing:var(--ls-caps);text-transform:uppercase;padding:var(--s-2) var(--s-2)}
table.ws td{border-bottom:var(--rule-1) solid var(--c-rule);padding:var(--s-3) var(--s-2);height:var(--s-5)}
table.ws td.ex{color:var(--c-muted);font-style:italic}
.q{margin-bottom:var(--s-3);break-inside:avoid}
.q .qt{font-weight:700;color:var(--c-navy)}
.opts{display:grid;grid-template-columns:1fr 1fr;gap:var(--s-1) var(--s-4);margin-top:var(--s-1);padding-left:var(--s-4)}
.lines{margin-top:var(--s-1);padding-left:var(--s-4)}
.lines i{display:block;height:var(--s-4);border-bottom:var(--rule-1) solid var(--c-rule)}
.chk{display:flex;gap:var(--s-3);align-items:center;margin-bottom:var(--s-2)}
.chk .box{width:var(--s-4);height:var(--s-4);border:var(--rule-2) solid var(--c-navy);border-radius:var(--r-1);flex:none}
/* answer key */
.ak h3{font-family:var(--f-display);font-size:var(--t-lead);color:var(--c-navy);margin:var(--s-4) 0 var(--s-1);border-bottom:var(--rule-1) solid var(--c-rule);padding-bottom:var(--s-1)}
.ak .mc{display:flex;gap:var(--s-4);font-weight:700;margin-bottom:var(--s-1)}
.ak .mc span b{color:var(--c-dose)}
.ak p{margin-bottom:var(--s-1)}
.ak p b{color:var(--c-navy)}
/* wrap cover */
.wrap{display:flex;background:var(--c-navy);padding:var(--bleed);width:calc(2 * var(--page-w) + var(--spine-w) + 2 * var(--bleed));height:calc(var(--page-h) + 2 * var(--bleed));overflow:hidden;break-after:auto}
.panel{width:var(--page-w);height:var(--page-h);position:relative;padding:var(--m-top) var(--m-side) var(--m-bottom);display:flex;flex-direction:column;flex:none}
.spine{width:var(--spine-w);height:var(--page-h);flex:none;background:var(--c-navy)}
"""

def root_css(extra=""):
    lines = [f"  --{k}:{v};" for k, v in T.items()]
    return ":root{\n" + "\n".join(lines) + "\n" + extra + "}\n"

def esc(s): return html.escape(s, quote=False)

# ------------------------------------------------------------------ SVG art
def svg(w, h, body):
    return f'<svg viewBox="0 0 {w} {h}" preserveAspectRatio="xMidYMid slice" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Placeholder art">{body}</svg>'

def glyph(kind, cx, cy, s, fill, stroke):
    f = ''
    if kind == "lungs":
        return (f'<ellipse cx="{cx-s*0.55}" cy="{cy}" rx="{s*0.5}" ry="{s*0.8}" {f}/>'
                f'<ellipse cx="{cx+s*0.55}" cy="{cy}" rx="{s*0.5}" ry="{s*0.8}" {f}/>'
                f'<rect x="{cx-s*0.06}" y="{cy-s*1.0}" width="{s*0.12}" height="{s*0.9}" {f}/>')
    if kind == "nose":
        return (f'<path d="M{cx} {cy-s} L{cx+s*0.5} {cy+s*0.5} Q{cx+s*0.2} {cy+s*0.9} {cx} {cy+s*0.6} Q{cx-s*0.2} {cy+s*0.9} {cx-s*0.5} {cy+s*0.5} Z" {f}/>')
    if kind == "heart":
        return (f'<path d="M{cx} {cy+s*0.9} C{cx-s*1.6} {cy-s*0.2} {cx-s*0.7} {cy-s*1.1} {cx} {cy-s*0.3} C{cx+s*0.7} {cy-s*1.1} {cx+s*1.6} {cy-s*0.2} {cx} {cy+s*0.9} Z" {f}/>')
    if kind == "drop":
        return (f'<path d="M{cx} {cy-s} C{cx+s*0.2} {cy-s*0.4} {cx+s*0.8} {cy+s*0.1} {cx+s*0.8} {cy+s*0.45} A{s*0.8} {s*0.8} 0 0 1 {cx-s*0.8} {cy+s*0.45} C{cx-s*0.8} {cy+s*0.1} {cx-s*0.2} {cy-s*0.4} {cx} {cy-s} Z" {f}/>')
    if kind == "thyroid":
        return (f'<ellipse cx="{cx-s*0.5}" cy="{cy}" rx="{s*0.4}" ry="{s*0.75}" {f}/><ellipse cx="{cx+s*0.5}" cy="{cy}" rx="{s*0.4}" ry="{s*0.75}" {f}/>'
                f'<rect x="{cx-s*0.2}" y="{cy-s*0.1}" width="{s*0.4}" height="{s*0.2}" {f}/>')
    if kind == "mosquito":
        return (f'<ellipse cx="{cx}" cy="{cy}" rx="{s*0.25}" ry="{s*0.6}" {f}/><ellipse cx="{cx-s*0.6}" cy="{cy-s*0.4}" rx="{s*0.5}" ry="{s*0.18}" {f}/>'
                f'<ellipse cx="{cx+s*0.6}" cy="{cy-s*0.4}" rx="{s*0.5}" ry="{s*0.18}" {f}/><rect x="{cx-s*0.03}" y="{cy-s*1.2}" width="{s*0.06}" height="{s*0.6}" {f}/>')
    if kind == "kidney":
        return (f'<path d="M{cx-s*0.2} {cy-s*0.9} C{cx-s*1.2} {cy-s*0.8} {cx-s*1.2} {cy+s*0.8} {cx-s*0.2} {cy+s*0.9} C{cx+s*0.2} {cy+s*0.5} {cx-s*0.1} {cy-s*0.5} {cx-s*0.2} {cy-s*0.9} Z" {f}/>'
                f'<path d="M{cx+s*0.2} {cy-s*0.9} C{cx+s*1.2} {cy-s*0.8} {cx+s*1.2} {cy+s*0.8} {cx+s*0.2} {cy+s*0.9} C{cx-s*0.2} {cy+s*0.5} {cx+s*0.1} {cy-s*0.5} {cx+s*0.2} {cy-s*0.9} Z" {f}/>')
    return ""

def case_art(kind):
    w, h = 620, 200
    body = (f'<rect width="{w}" height="{h}" style="fill:var(--c-tint)"/>'
            f'<circle cx="80" cy="170" r="150" style="fill:var(--c-rule);opacity:.55"/>'
            f'<circle cx="560" cy="20" r="110" style="fill:var(--c-rule);opacity:.55"/>'
            f'<g style="fill:var(--c-navy-2)">{glyph(kind, 310, 100, 58, "currentColor", "")}</g>'
            f'<text x="16" y="188" style="font-family:var(--f-body);font-size:var(--t-small);fill:var(--c-muted);letter-spacing:var(--ls-caps)">PLACEHOLDER PHOTO</text>')
    # glyph fill via group style: replace currentColor
    body = body.replace('fill="currentColor"', '')
    return svg(w, h, body)

def cover_art():
    w, h = 667, 600
    pulse = "M0 330 L180 330 L215 330 L240 250 L275 400 L305 190 L335 330 L400 330 L620 330"
    body = (f'<rect width="{w}" height="{h}" style="fill:var(--c-navy-2)"/>'
            f'<circle cx="470" cy="120" r="170" style="fill:var(--c-navy);opacity:.6"/>'
            f'<circle cx="90" cy="440" r="140" style="fill:var(--c-navy);opacity:.6"/>'
            f'<g style="fill:var(--c-on-navy);opacity:.92">{glyph("heart", 310, 195, 82, "", "")}</g>'
            f'<path d="{pulse}" style="fill:none;stroke:var(--c-accent);stroke-width:8;stroke-linecap:round;stroke-linejoin:round"/>'
            f'<text x="16" y="494" style="font-family:var(--f-body);font-size:var(--t-small);fill:var(--c-on-navy-soft);letter-spacing:var(--ls-caps)">PLACEHOLDER COVER IMAGE</text>')
    return svg(w, h, body)

# ------------------------------------------------------------------ page parts
def cover_front():
    return (f'<div class="caps">A case book</div><div class="cover-title">{esc(TITLE)}</div>'
            f'<div class="cover-sub">{esc(SUBTITLE)}</div><div class="cover-rule"></div>'
            f'<div class="cover-art">{cover_art()}</div><div class="cover-author">{esc(AUTHOR)}</div>')

def cover_back():
    paras = "".join(f"<p>{esc(p)}</p>" for p in BACK)
    return (f'<div class="caps">About this book</div><div class="back-title">{esc(TITLE)}</div>'
            f'<div class="back-desc">{paras}</div><div class="back-author">{esc(AUTHOR)}</div>'
            f'<div class="barcode-zone"></div>')

def title_page(num=False):
    return (f'<div class="tp-title">{esc(TITLE)}</div><div class="tp-sub">{esc(SUBTITLE)}</div>'
            f'<div class="tp-rule"></div><div class="tp-author">{esc(AUTHOR)}</div>')

def copyright_page():
    return (f'<div class="t">{esc(TITLE)}</div><div>{esc(SUBTITLE)}</div>'
            f'<div>&copy; {YEAR} {esc(AUTHOR)}. All rights reserved.</div>')

DISC = [
 "This book is written to help you learn about common medical conditions. It is general information. It is not medical advice, and it does not replace the care of a doctor or other qualified health professional who knows you and your health.",
 "Doses, tests and treatments change between places and over time, and each person is different. Check every dose against a current, trusted source before you act on it. Never delay or stop treatment because of something you read here.",
 "If you think you or someone else has a medical emergency, call your local emergency number or go to the nearest hospital at once.",
 "The author and the publisher accept no responsibility for loss or harm that follows from using this book in place of professional advice.",
]
def disclaimer_page():
    ps = "".join(f"<p>{esc(p)}</p>" for p in DISC)
    return (f'<div class="h-page">Medical disclaimer</div><div class="disc">{ps}'
            f'<div class="sample"><b>Sample wording.</b> This text was written by the theme designer to show the page. '
            f'The wording a real book carries is the admin&rsquo;s own, as set for the medical kind and in force when the book was ordered (feature-04 AC12, AC26).</div></div>')

def head(chapter_label):
    return f'<div class="rh"><span>{esc(TITLE)}</span><span>{esc(chapter_label)}</span></div>'

def pn(n): return f'<div class="pn">{n}</div>'

def band(ci, first):
    c = CH[ci]
    if first:
        return f'<div class="band first"><div class="small">Chapter {ci+1}</div><div class="big">{esc(c["title"])}</div></div>'
    return f'<div class="band"><div class="small">Chapter {ci+1} &middot; {esc(c["title"])}</div></div>'

def case_page(ci, k, num, casenum):
    c = CH[ci]["cases"][k]
    li = lambda xs: "<ul>" + "".join(f"<li>{esc(x)}</li>" for x in xs) + "</ul>"
    treat = "<ol>" + "".join(f'<li>{esc(a)} <span class="dose">{esc(b)}</span> <span class="note">&middot; {esc(d)}</span></li>' for a, b, d in c["treat"]) + "</ol>"
    rows = [li(c["comp"]), f"<p>{esc(c['diag'])}</p>", li(c["inv"]), treat, li(c["adv"]), f"<p>{esc(c['fu'])}</p>", li(c["cx"])]
    parts = ""
    for i, (h, r) in enumerate(zip(HEADS, rows)):
        cls = "part cx" if i == 6 else "part"
        parts += f'<div class="{cls}"><div class="lab">{h}</div><div>{r}</div></div>'
    return (head(CH[ci]["title"]) + band(ci, k == 0) +
            f'<div class="case-head"><div class="case-no">Case {casenum}</div><div class="case-title">{esc(c["title"])}</div></div>'
            f'<div class="photo">{case_art(c["glyph"])}</div><div class="parts">{parts}</div>' + pn(num))

LET = "ABCD"
def mcq_html(ci):
    out = ""
    for n, (q, right, wrong, pos, _) in enumerate(CH[ci]["mcq"], 1):
        opts = list(wrong); opts.insert(pos, right)
        o = "".join(f"<div>{LET[i]}. {esc(x)}</div>" for i, x in enumerate(opts))
        out += f'<div class="q"><div class="qt">{n}. {esc(q)}</div><div class="opts">{o}</div></div>'
    return out

def extras_pages(ci, num_a, num_b):
    c = CH[ci]
    lab = f'{c["title"]} &middot; extras'
    tips = "".join(f'<div class="tip"><b>{esc(a)}</b>{esc(b)}</div>' for a, b in c["tips"])
    w = c["worksheet"]
    th = "".join(f"<th>{esc(x)}</th>" for x in w["cols"])
    tr = "".join("<tr>" + "".join(f'<td class="ex">{esc(x)}</td>' for x in r) + "</tr>" for r in w["rows"])
    tr += ("<tr>" + "<td></td>" * len(w["cols"]) + "</tr>") * w["blanks"]
    a = (head(c["title"]) + f'<div class="band"><div class="small">Chapter {ci+1} &middot; Extras</div></div>'
         f'<div class="h3x">Tips</div><div class="tips">{tips}</div>'
         f'<div class="h3x">{esc(w["title"])}</div><div class="ws-intro">{esc(w["intro"])} The line in italics is an example.</div>'
         f'<table class="ws"><tr>{th}</tr>{tr}</table>' + pn(num_a))
    qna = "".join(f'<div class="q"><div class="qt">{n}. {esc(q)}</div><div class="lines"><i></i><i></i></div></div>' for n, (q, _) in enumerate(c["qna"], 1))
    chk = "".join(f'<div class="chk"><div class="box"></div><div>{esc(x)}</div></div>' for x in c["check"])
    b = (head(c["title"]) + f'<div class="band"><div class="small">Chapter {ci+1} &middot; Extras</div></div>'
         f'<div class="h3x">Multiple-choice questions</div>{mcq_html(ci)}'
         f'<div class="h3x">Questions and answers</div>{qna}'
         f'<div class="h3x">How much did you learn?</div>{chk}' + pn(num_b))
    return a, b

def answer_key(num):
    out = head("Answer key") + '<div class="band first"><div class="small">Answers to the extras</div><div class="big">Answer key</div></div><div class="ak">'
    for ci, c in enumerate(CH):
        mc = "".join(f'<span>{n} <b>{LET[pos]}</b></span>' for n, (_, _, _, pos, _) in enumerate(c["mcq"], 1))
        qa = "".join(f'<p><b>{n}.</b> {esc(a)}</p>' for n, (_, a) in enumerate(c["qna"], 1))
        out += f'<h3>Chapter {ci+1} &middot; {esc(c["title"])}</h3><div class="mc">{mc}</div>{qa}'
    return out + '</div>' + pn(num)

def contents(pages_map):
    out = '<div class="h-page">Contents</div>'
    for ci, c in enumerate(CH):
        out += f'<div class="toc-ch"><span>Chapter {ci+1} &middot; {esc(c["title"])}</span><span class="lead"></span><span>{pages_map[("ch", ci)]}</span></div>'
        for k, cs in enumerate(c["cases"]):
            out += f'<div class="toc-case"><span>{esc(cs["title"])}</span><span class="lead"></span><span>{pages_map[("case", ci, k)]}</span></div>'
    out += f'<div class="toc-ch"><span>Answer key</span><span class="lead"></span><span>{pages_map["ak"]}</span></div>'
    return out

# ------------------------------------------------------------------ assemble
def build_pages(interior=False):
    # page numbering: physical page number, page 1 = front cover
    pm = {}
    seq = []  # (kind)
    n = 5  # after cover, title, copyright, disclaimer, contents
    num = 6
    case_counter = 0
    plan = []
    for ci, c in enumerate(CH):
        for k, _ in enumerate(c["cases"]):
            if k == 0: pm[("ch", ci)] = num
            pm[("case", ci, k)] = num
            plan.append(("case", ci, k, num)); num += 1
        plan.append(("extras", ci, num, num + 1)); num += 2
    pm["ak"] = num; plan.append(("ak", num)); num += 1
    total = num  # back cover page number
    pages = []
    if interior:
        pages.append(("tp", title_page(), ""))
    else:
        pages.append(("cover cover-front", cover_front(), ""))
    pages.append(("tp", title_page(), ""))
    pages.append(("cr", copyright_page(), ""))
    pages.append(("", disclaimer_page(), ""))
    pages.append(("", contents(pm), ""))
    cn = 0
    for item in plan:
        if item[0] == "case":
            _, ci, k, nn = item; cn += 1
            pages.append(("", case_page(ci, k, nn, cn), ""))
        elif item[0] == "extras":
            _, ci, a, b = item
            pa, pb = extras_pages(ci, a, b)
            pages.append(("", pa, "")); pages.append(("", pb, ""))
        else:
            pages.append(("", answer_key(item[1]), ""))
    if interior:
        pages.append(("", "", ""))
    else:
        pages.append(("cover cover-back", cover_back(), ""))
    return pages, total

def doc(title, css_extra, body, page_css, tail=""):
    return (f'<!doctype html><html lang="en"><head><meta charset="utf-8"><title>{esc(title)}</title>'
            f'<style>\n{root_css(css_extra)}{page_css}{CSS}{tail}</style></head><body>{body}</body></html>\n')

def write(name, s):
    with open(os.path.join(OUT, name), "w") as f: f.write(s)


PRINT_ROOT = """  --rh-top:var(--p-rh-top);
  --pn-bottom:var(--p-pn-bottom);
  --c-ink:var(--p-black);
  --c-muted:var(--p-black);
  --c-navy:var(--p-black);
  --c-navy-2:var(--p-black);
  --c-dose:var(--p-black);
  --c-alert:var(--p-black);
"""
# print: all text pure black; roles kept by non-colour cues (bold + underline for doses; box, heavy rule for complications; tinted bars)
PRINT_CSS = """
.band.first{background:var(--c-tint);color:var(--p-black);border-top:var(--rule-3) solid var(--p-black)}
.band.first .small{color:var(--p-black)}
table.ws th{background:var(--c-tint);color:var(--p-black);border-top:var(--rule-3) solid var(--p-black);border-bottom:var(--rule-2) solid var(--p-black)}
.dose{text-decoration:underline}
.part.cx{border-top-color:var(--p-black);border-left:var(--rule-3) solid var(--p-black)}
.ak .mc span b{text-decoration:underline}
"""

def main():
    pw, ph = T["page-w"], T["page-box-h"]
    pc = f"@page{{size:{pw} {ph};margin:0}}\n"
    for interior, name in ((False, "sample-a4.html"), (True, "print-interior.html")):
        pages, total = build_pages(interior)
        body = "".join(f'<section class="page {cls}">{inner}</section>' for cls, inner, _ in pages)
        write(name, doc(TITLE + (" (print interior)" if interior else " (screen)"), PRINT_ROOT if interior else "", body, pc, PRINT_CSS if interior else ""))
        print(name, len(pages), "pages")
    n = total  # interior pages = screen pages
    spine = n * SPINE_PER_PAGE
    ww = 2 * PAGE_W + spine + 2 * BLEED; hh = PAGE_H + 2 * BLEED
    # Chrome gives the PDF page the next 1/300 in step above this size (16.847 x 11.943 in). The wrap box itself keeps the exact size,
    # and the navy ground on html and body fills the rest of the page. Page size is set to that step so Chrome's clip is not smaller than the page.
    import math
    pw_ = (math.floor(ww * 300 + 1e-6) + 1) / 300; ph_ = (math.floor(hh * 300 + 1e-6) + 1) / 300
    wpc = f"@page{{size:{pw_:.6f}in {ph_:.6f}in;margin:0}}\n"
    body = (f'<section class="wrap"><div class="panel cover cover-back">{cover_back()}</div><div class="spine"></div>'
            f'<div class="panel cover cover-front">{cover_front()}</div></section>')
    write("wrap-cover.html", doc(TITLE + " (wrap cover)", f"  --page-count:{n};\n  --spine-w:calc(var(--page-count) * var(--spine-per-page));\n", body, wpc, "html,body{background:var(--c-navy)}\n.wrap{box-shadow:0 0 0 var(--bleed) var(--c-navy)}\n"))
    print("spine in", spine, "wrap", ww, hh)

main()
