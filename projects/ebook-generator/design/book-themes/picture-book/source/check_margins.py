#!/usr/bin/env python3
"""Regression check for the margin bands (card p3-11...f1-page-number-clear-of-text).
Usage: python3 check_margins.py [--old] [html ...]    (default: sample-screen.html and sample-print-interior.html)
For every interior page (1..24, covers excepted) it measures, in Chrome's layout: the text block (every box on the page except the running head and
the page number), the running head box and the page-number box, and fails (exit 1) when
  - the page number or running head is closer than 0.5 in to the trim,
  - the page number overlaps or touches the text block (or any box), or the running head does; or either box lies inside
    the text block's declared margin (so no content can ever reach it),
  - any box leaves the text block's margins (top, bottom, inner, outer).
--old appends the round-1 values (text block 0.6 in top and bottom, head and number in the 0.5 in edge) so the check can
be seen to fail on them."""
import os, sys, json, subprocess, tempfile, re
HERE = os.path.dirname(os.path.abspath(__file__)); D = os.path.dirname(HERE)
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
OLD_CSS = ":root{--m-top:0.6in;--m-bottom:0.6in;--band-h:0.19in;--band-gap:0in}.frame{margin-top:var(--sp-4)}"
JS = r'''<script>(function(){const IN=96,out=[];
for(const sec of document.querySelectorAll("section.page")){const n=+sec.id.slice(1);if(n>24||sec.querySelector(".cover"))continue;
const P=sec.getBoundingClientRect(),cs=getComputedStyle(sec);
const pad={t:parseFloat(cs.paddingTop)/IN,b:parseFloat(cs.paddingBottom)/IN,l:parseFloat(cs.paddingLeft)/IN,r:parseFloat(cs.paddingRight)/IN};
const H=P.height/IN,W=P.width/IN;let top=1e9,bot=0,left=1e9,right=0;
for(const e of sec.querySelectorAll("*")){if(e.closest(".runhead,.folio,svg"))continue;const r=e.getBoundingClientRect();if(!r.width||!r.height)continue;
 top=Math.min(top,(r.top-P.top)/IN);bot=Math.max(bot,(r.bottom-P.top)/IN);left=Math.min(left,(r.left-P.left)/IN);right=Math.max(right,(r.right-P.left)/IN);}
const fe=sec.querySelector(".folio"),he=sec.querySelector(".runhead");const f=fe?fe.getBoundingClientRect():null,h=he?he.getBoundingClientRect():null;
out.push({p:n,textTop:top,textBottom:bot,textLeft:left,textRight:right,padT:pad.t,padB:pad.b,padL:pad.l,padR:pad.r,
 numTop:f?(f.top-P.top)/IN:null,numFromBottom:f?H-(f.bottom-P.top)/IN:null,headFromTop:h?(h.top-P.top)/IN:null,headBottom:h?(h.bottom-P.top)/IN:null,H:H,W:W});}
document.title="RES"+JSON.stringify(out);})();</script>'''
def run(path, old):
    s = open(path).read()
    if old: s = s.replace("</style>", OLD_CSS + "</style>")
    tmp = tempfile.NamedTemporaryFile("w", suffix=".html", delete=False); tmp.write(s.replace("</body>", JS + "</body>")); tmp.close()
    o = subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--dump-dom", "file://" + tmp.name], capture_output=True, text=True).stdout
    os.unlink(tmp.name)
    return json.loads(re.search(r"<title>RES(.*?)</title>", o, re.S).group(1))
def main():
    a = sys.argv[1:]; old = "--old" in a; files = [x for x in a if x != "--old"] or [D + "/sample-screen.html", D + "/sample-print-interior.html"]
    eps = 0.002; bad = []
    for f in files:
        rows = run(f, old)
        for r in rows:
            e = []; hasn = r["numTop"] is not None
            if hasn:
                if r["numFromBottom"] < 0.5 - eps: e.append(f"page number {r['numFromBottom']:.3f} in from the bottom trim (< 0.5)")
                if r["headFromTop"] < 0.5 - eps: e.append(f"running head {r['headFromTop']:.3f} in from the top trim (< 0.5)")
                if r["numTop"] < r["textBottom"] - eps: e.append(f"page number box starts at {r['numTop']:.3f} in, inside the text block that ends at {r['textBottom']:.3f} in")
                if r["headBottom"] > r["textTop"] + eps: e.append(f"running head box ends at {r['headBottom']:.3f} in, inside the text block that starts at {r['textTop']:.3f} in")
                if r["numTop"] < r["H"] - r["padB"] - eps: e.append(f"page number box starts at {r['numTop']:.3f} in, inside the bottom margin band of the text block (ends {r['H']-r['padB']:.3f} in)")
                if r["headBottom"] > r["padT"] + eps: e.append(f"running head box ends at {r['headBottom']:.3f} in, inside the top margin band of the text block (starts {r['padT']:.3f} in)")
            if r["textBottom"] > r["H"] - r["padB"] + eps: e.append(f"text block ends at {r['textBottom']:.3f} in, past its bottom margin {r['H']-r['padB']:.3f} in")
            if r["textTop"] < r["padT"] - eps: e.append(f"text block starts at {r['textTop']:.3f} in, above its top margin {r['padT']:.3f} in")
            if r["textLeft"] < r["padL"] - eps or r["textRight"] > r["W"] - r["padR"] + eps: e.append("text block leaves its side margins")
            print(f"{os.path.basename(f)} p{r['p']:>2}: text {r['textTop']:.3f}-{r['textBottom']:.3f} in | " + (f"head {r['headFromTop']:.3f}-{r['headBottom']:.3f} | number {r['numTop']:.3f}-{r['H']-r['numFromBottom']:.3f} | " if hasn else "no head or number | ") + ("FAIL" if e else "ok"))
            bad += [f"{os.path.basename(f)} p{r['p']}: {x}" for x in e]
    print("\n".join(bad)); print(("FAILED: %d problems" % len(bad)) if bad else "PASSED")
    sys.exit(1 if bad else 0)
main()
