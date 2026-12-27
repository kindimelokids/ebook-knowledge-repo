#!/usr/bin/env python3
"""Hindi sample of the course / workbook theme (card p3-12). Writes sample-screen.html.
Text is the designer's own Hindi translation of the English sample's front matter and chapter 1.
Run: python3 build.py (here). Needs theme-base.css, hindi.css, hi_art.py beside it."""
import os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from hi_art import *   # E, art_* functions, SEC_ART, art_open, art_cover

CSS = open(os.path.join(HERE, "theme-base.css")).read() + open(os.path.join(HERE, "hindi.css")).read()

TITLE = "घर को सजाएँ, छोटे-छोटे क़दमों में"
SUB = "अभ्यासों के साथ एक व्यावहारिक पाठ्यक्रम"
AUTHOR = "माया फ़र्नांडिस"
YEAR = "2026"
CH = "अध्याय"

# chapter 1 in full; chapters 2 to 4 appear only as titles in the contents page
CH1 = {
 "title": "योजना से शुरुआत करें",
 "lead": "तय करें कि आप कहाँ से शुरू करेंगे, और असली शुरुआत के लिए आपको कितने कम समय की ज़रूरत है।",
 "secs": [
  ("छोटे क़दम क्यों काम करते हैं",
   ["बड़ी सफ़ाई के लिए एक लंबे दिन की ऊर्जा चाहिए, और ज़्यादातर हफ़्तों में ऐसा दिन नहीं होता। दस मिनट का काम सामान्य दिन में आसानी से समा जाता है, इसलिए आप उसे कल फिर कर सकते हैं।",
    "एक हफ़्ते बाद आपके पास सात छोटी जीतें होती हैं, और कमरा पहले से अलग दिखने लगता है। यही बदलाव आपको आगे बढ़ाता रहता है।"],
   "मुख्य बात", "एक छोटी जगह को पूरी तरह निपटाइए, फिर दूसरी शुरू कीजिए।",
   "हर दिन के लिए एक छोटे काम वाला योजना-पृष्ठ।"),
  ("एक क्षेत्र चुनें",
   ["क्षेत्र यानी साफ़ किनारों वाली एक छोटी जगह: एक दराज़, अलमारी का एक खाना या मेज़ का एक कोना। ऐसा क्षेत्र चुनें जो आपको रोज़ दिखता हो, ताकि हर बार वहाँ से गुज़रते हुए नतीजा आपको अच्छा लगे।",
    "क्षेत्र का नाम लिख लें। लिखा हुआ क्षेत्र, \u201cकभी समेट लूँगा\u201d जैसी धुँधली योजना की तुलना में कहीं ज़्यादा टिकता है।"],
   "सुझाव", "शुरू करने से पहले उस जगह की एक झटपट फ़ोटो ले लें। बाद में देखने के काम आएगी।",
   "एक क्षेत्र को पीले रंग से दिखाता हुआ नक़्शा।"),
  ("अपना सामान जुटाएँ",
   ["ज़्यादा कुछ नहीं चाहिए: तीन डिब्बे या थैले, नाम लिखने के लिए मार्कर, अलमारी पोंछने का कपड़ा और एक टाइमर। इन्हें शुरू करने से पहले एक ही जगह रख लें, ताकि बीच में ढूँढ़ने न उठना पड़े।",
    "सामान को एक टोकरी में साथ रखें। यही आपकी शुरुआती किट बन जाएगी, और आगे हर क्षेत्र में तैयारी के वे मिनट बचेंगे जो अक्सर इंतज़ाम में निकल जाते हैं।"],
   "मुख्य बात", "तैयार किट, काम को कल पर टालने का बहाना ख़त्म कर देती है।", None),
 ],
 "summary": "छोटे से शुरू करें, एक क्षेत्र का नाम तय करें, और अपना सामान एक टोकरी में रखें। दस मिनट की साफ़ योजना, पूरे सप्ताहांत की धुँधली योजना से बेहतर है।",
 "tips": ["हर दिन एक ही समय चुनें, जैसे नाश्ते के बाद, ताकि यह आदत किसी पुरानी आदत से जुड़ जाए।",
          "ऐसा क्षेत्र चुनें जिसे आप एक हफ़्ते में निपटा सकें।",
          "अपनी योजना किसी एक व्यक्ति को बताएँ। ज़ुबान पर आने से वह पक्की हो जाती है।"],
 "ws": {"title": "मेरा पहला क्षेत्र", "intro": "किसी भी चीज़ को छूने से पहले इसे भरें।",
        "fields": [("जिस क्षेत्र से मैं शुरू करूँगा/करूँगी", 1), ("मैंने इसे क्यों चुना", 1), ("जो सामान मुझे अभी ढूँढ़ना है", 1)],
        "table": ("दिन", "दस मिनट का काम", ["सोम", "मंगल", "बुध", "गुरु", "शुक्र"])},
 "mcq": [("हर दिन का काम कितनी देर का होना चाहिए?", ["दो घंटे", "लगभग दस मिनट", "पूरा सप्ताहांत", "एक मिनट"]),
         ("\u201cक्षेत्र\u201d क्या है?", ["पूरा घर", "साफ़ किनारों वाली एक छोटी जगह", "डिब्बे का एक प्रकार", "साप्ताहिक लक्ष्य"]),
         ("शुरू करने से पहले फ़ोटो क्यों लें?", ["इंटरनेट पर डालने के लिए", "बाद में नतीजे से तुलना करने के लिए", "यह ज़रूरी नियम है", "सामान गिनने के लिए"]),
         ("सामान कहाँ रखना चाहिए?", ["अलग-अलग कमरों में", "एक टोकरी में साथ-साथ", "गाड़ी में", "कहीं भी"]),
         ("दूसरा क्षेत्र शुरू करने से पहले क्या पूरा करना चाहिए?", ["पहला छोटा क्षेत्र", "हर कमरा", "गैराज", "कुछ नहीं"])],
 "qna": ["छोटे क़दम बड़ी सफ़ाई से बेहतर क्यों काम करते हैं?", "पहला क्षेत्र कैसा होना चाहिए?", "शुरुआती किट में क्या-क्या होता है?"],
 "check": ["मैं अपने पहले क्षेत्र का नाम बता सकता/सकती हूँ।", "मैं समझा सकता/सकती हूँ कि दस मिनट काफ़ी क्यों हैं।",
           "मैंने अपनी शुरुआती किट जुटा ली है।", "मुझे पता है कि इस हफ़्ते हर दिन मैं क्या करूँगा/करूँगी।"],
}
OTHER = [("बिना तनाव के छाँटें", ["चार डिब्बे", "यादों वाली चीज़ें", "दस मिनट का नियम"]),
         ("हर चीज़ को उसका घर दें", ["सामान वहाँ रखें जहाँ काम आए", "डिब्बे और लेबल", "वापस रखना आसान बनाएँ"]),
         ("व्यवस्था बनाए रखें", ["रोज़ की पाँच मिनट की सफ़ाई", "साप्ताहिक जाँच", "जब ज़िंदगी व्यस्त हो जाए"])]
FIRST_CH_PAGE = 5
PAGES_PER_CH = 5

def page(n, inner, label="", plain=False, cls=""):
    side = "recto" if n % 2 == 1 else "verso"
    hd = "" if plain else f'<div class="head">{E(label if n % 2 == 1 else TITLE)}</div><div class="folio">{n}</div>'
    return f'<section class="page {side} {cls}" data-page="{n}">{hd}{inner}</section>'

def callout(kind, text):
    cls = "callout key" if kind == "मुख्य बात" else "callout"
    return f'<div class="{cls}"><span class="lab">{E(kind)}</span>{E(text)}</div>'

def section(num, title, paras, ck, ct, cap, art):
    body = f'<h3><span class="num">{num}</span>{E(title)}</h3>' + "".join(f"<p>{E(p)}</p>" for p in paras)
    if cap:
        body += f'<figure><div class="frame fr-sec">{art}</div><figcaption class="cap">{E(cap)}</figcaption></figure>'
    return f'<div class="sec"><div class="m">{body}</div><div class="s">{callout(ck, ct)}</div></div>'

def chapter_pages(ch, start):
    k = 1
    out = []
    lab = f"{CH} {k}: {ch['title']}"
    toc = "".join(f'<li><b>{k}.{i+1}</b>{E(s[0])}</li>' for i, s in enumerate(ch["secs"]))
    toc += '<li><b>&#8226;</b>सुझाव, कार्यपत्रक, प्रश्नोत्तरी, प्रश्न और उत्तर, स्व-जाँच</li>'
    op = (f'<div class="opener"><div class="opener-top"><div class="opener-num">{k}</div><div><div class="opener-kicker">{CH} {k}</div><h1>{E(ch["title"])}</h1></div></div>'
          f'<p class="lead">{E(ch["lead"])}</p><div class="frame fr-open">{art_open(k)}</div><ul class="inthis">{toc}</ul></div>')
    out.append(page(start, op, lab))
    s = ch["secs"]
    out.append(page(start + 1, "".join(section(f"{k}.{i+1}", *s[i], SEC_ART[i]()) for i in range(2)), lab))
    p3 = section(f"{k}.3", *s[2], "")
    p3 += f'<div class="sec"><div class="m"><div class="summary"><span class="lab">सारांश</span><p>{E(ch["summary"])}</p></div></div></div>'
    tips = "".join(f"<li>{E(t)}</li>" for t in ch["tips"])
    p3 += (f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>सुझाव</h2><ol class="tips">{tips}</ol></div><div class="s"><div class="callout">'
           f'<span class="lab">इनका उपयोग कैसे करें</span>इस हफ़्ते कोई एक सुझाव आज़माएँ। बाक़ी अगले हफ़्ते के लिए रखें।</div></div></div>')
    out.append(page(start + 2, p3, lab))
    w = ch["ws"]
    flds = "".join(f'<div class="field"><label>{E(l)}</label><div class="write h{h}w"></div></div>' for l, h in w["fields"])
    th1, th2, rows = w["table"]
    trs = "".join(f'<tr><td>{E(r)}</td><td class="wr"></td></tr>' for r in rows)
    tbl = f'<table><tr><th style="width:var(--s7)">{E(th1)}</th><th>{E(th2)}</th></tr>{trs}</table>'
    ws = (f'<div class="sec"><div class="m"><h2>कार्यपत्रक: {E(w["title"])}</h2>{flds}{tbl}</div>'
          f'<div class="s"><div class="callout"><span class="lab">कार्यपत्रक</span>{E(w["intro"])} सीधे पन्ने पर लिखें, या इसे अपनी कॉपी में उतार लें।</div></div></div>')
    mq = ""
    for qi, (q, opts) in enumerate(ch["mcq"]):
        o = "".join(f'<div><b>{"कखगघ"[i]}.</b>{E(t)}</div>' for i, t in enumerate(opts))
        mq += f'<div class="mcq"><div class="q"><span class="n">{qi+1}.</span><span>{E(q)}</span></div><div class="opts">{o}</div></div>'
    mc = (f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>प्रश्नोत्तरी: एक सही उत्तर चुनें</h2>{mq}</div><div class="s"><div class="callout">'
          f'<span class="lab">उत्तर</span>अपने उत्तर पुस्तक के अंत में दी गई उत्तर-कुंजी में जाँचें।</div></div></div>')
    out.append(page(start + 3, ws + mc, lab))
    qn = "".join(f'<div class="qna"><div class="q">{i+1}. {E(q)}</div><div class="write h3w"></div></div>' for i, q in enumerate(ch["qna"]))
    qs = (f'<div class="sec"><div class="m"><h2>प्रश्न और उत्तर</h2>{qn}</div><div class="s"><div class="callout"><span class="lab">अपने शब्दों में</span>'
          f'हर प्रश्न के लिए दो-तीन वाक्य लिखें। आदर्श उत्तर उत्तर-कुंजी में है।</div></div></div>')
    rows = "".join(f'<tr><td class="st">{E(t)}</td><td class="bx"><span class="box"></span></td><td class="bx"><span class="box"></span></td><td class="bx"><span class="box"></span></td></tr>' for t in ch["check"])
    cl = (f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>आपने कितना सीखा?</h2><table class="check"><tr><th style="text-align:left">मैं ...</th><th>हाँ</th><th>कुछ हद तक</th><th>अभी नहीं</th></tr>{rows}</table></div>'
          f'<div class="s"><div class="callout key"><span class="lab">अगला क़दम</span>कहीं \u201cअभी नहीं\u201d है? आगे बढ़ने से पहले वह भाग फिर पढ़ें।</div></div></div>')
    out.append(page(start + 4, qs + cl, lab))
    return out

def cover_html():
    return (f'<div class="cover"><div class="bar"></div><div class="ctitle">{E(TITLE)}</div><div class="csub">{E(SUB)}</div>'
            f'<div class="frame fr-cover">{art_cover()}</div><div class="cauthor">{E(AUTHOR)}</div></div>')

def title_page(n):
    return page(n, f'<div class="tp"><div class="bar"></div><h1>{E(TITLE)}</h1><div class="sub">{E(SUB)}</div><div class="au">{E(AUTHOR)}</div></div>', plain=True)

def copyright_page(n):
    return page(n, f'<div class="cr"><p>&copy; {YEAR} {E(AUTHOR)}</p><p>{E(TITLE)}</p></div>', plain=True)

def toc_page(n):
    rows = ""
    allch = [(CH1["title"], [s[0] for s in CH1["secs"]])] + OTHER
    for ci, (t, secs) in enumerate(allch):
        st = FIRST_CH_PAGE + ci * PAGES_PER_CH
        rows += f'<div class="row ch"><span class="lbl">{ci+1}&nbsp;&nbsp;{E(t)}</span><span class="dots"></span><span>{st}</span></div>'
        for si, s in enumerate(secs):
            rows += f'<div class="row se"><span class="lbl">{ci+1}.{si+1}&nbsp;&nbsp;{E(s)}</span><span class="dots"></span><span>{st + (1 if si < 2 else 2)}</span></div>'
        rows += f'<div class="row ex"><span class="lbl">सुझाव, कार्यपत्रक, प्रश्नोत्तरी, प्रश्न, स्व-जाँच</span><span class="dots"></span><span>{st+2}</span></div>'
    rows += f'<div class="row pl"><span class="lbl">उत्तर-कुंजी</span><span class="dots"></span><span>{FIRST_CH_PAGE + 4*PAGES_PER_CH}</span></div>'
    return page(n, f'<div class="toc"><h2>विषय-सूची</h2>{rows}</div>', plain=True)

pg = [f'<section class="page recto" data-page="1" style="padding:0">{cover_html()}</section>', title_page(2), copyright_page(3), toc_page(4)]
pg += chapter_pages(CH1, FIRST_CH_PAGE)
doc = (f'<!DOCTYPE html><html lang="hi"><head><meta charset="utf-8"><title>{E(TITLE)} (screen PDF, Hindi excerpt)</title><style>{CSS}</style></head>'
       f'<body>{"".join(pg)}</body></html>')
open(os.path.join(HERE, "sample-screen.html"), "w").write(doc)
print("pages", len(pg))
