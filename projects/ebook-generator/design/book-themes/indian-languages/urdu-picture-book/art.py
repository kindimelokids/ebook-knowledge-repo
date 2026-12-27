"""Placeholder SVG art for the picture-book sample. One style: flat fills, no outlines, round shapes,
dot eyes, pink cheeks. Colours only through classes that read the theme's colour tokens."""

PALETTE = ["sky", "sky-eve", "sky-night", "cloud", "sun", "moon", "star", "hill", "hill-dark", "trunk", "leaf", "leaf-light",
           "fox", "fox-dark", "cream", "bunny", "bunny-dark", "pink", "owl", "owl-light", "beak", "turtle", "shell",
           "shell-light", "kite", "kite-dark", "kite-yellow", "kite-blue", "water", "water-light", "eye", "string",
           "flower-a", "flower-b", "white", "paper-line"]


def f(n):
    return f'class="fill-{n}"'


def tri(pts, n, w=10):
    d = "M" + " L".join(f"{x},{y}" for x, y in pts) + " Z"
    return f'<path d="{d}" class="fill-{n} stroke-{n}" stroke-width="{w}" stroke-linejoin="round"/>'


def ell(cx, cy, rx, ry, n, rot=0, extra=""):
    t = f' transform="rotate({rot} {cx} {cy})"' if rot else ""
    return f'<ellipse cx="{cx}" cy="{cy}" rx="{rx}" ry="{ry}" {f(n)}{t} {extra}/>'


def circ(cx, cy, r, n, extra=""):
    return f'<circle cx="{cx}" cy="{cy}" r="{r}" {f(n)} {extra}/>'


def line(d, n, w=6, extra=""):
    return f'<path d="{d}" fill="none" class="stroke-{n}" stroke-width="{w}" stroke-linecap="round" stroke-linejoin="round" {extra}/>'


def place(x, y, s=1.0, flip=False, rot=0, inner=""):
    sx = -s if flip else s
    r = f" rotate({rot})" if rot else ""
    return f'<g transform="translate({x} {y}) scale({sx} {s}){r}">{inner}</g>'


# ---------------- scenery ----------------
def sun(x, y, r=42):
    return circ(x, y, r * 1.6, "sun", 'opacity="0.28"') + circ(x, y, r, "sun")


def moon(x, y):
    return circ(x, y, 40, "moon") + circ(x + 18, y - 8, 34, "sky-night")


def cloud(x, y, s=1.0):
    g = (ell(0, 0, 60, 22, "cloud") + circ(-22, -16, 24, "cloud") + circ(12, -26, 30, "cloud") + circ(38, -8, 20, "cloud"))
    return place(x, y, s, inner=g)


def stars(pts):
    out = ""
    for x, y, r in pts:
        out += f'<path d="M{x},{y-r} L{x+r*.3},{y-r*.3} L{x+r},{y} L{x+r*.3},{y+r*.3} L{x},{y+r} L{x-r*.3},{y+r*.3} L{x-r},{y} L{x-r*.3},{y-r*.3} Z" {f("star")}/>'
    return out


def wind(x, y, s=1.0, n=3):
    g = ""
    for i in range(n):
        yy = i * 22
        g += line(f"M0,{yy} C40,{yy-14} 80,{yy+14} 120,{yy} S{170+i*10},{yy-8} {190+i*10},{yy-2}", "white", 5, 'opacity="0.9"')
    return place(x, y, s, inner=g)


def hills(front=360, back=310, dark=False):
    c1 = "hill-dark" if dark else "hill"
    return (f'<path d="M-20,{back} C120,{back-70} 280,{back-40} 420,{back-10} S650,{back-60} 740,{back-20} L740,480 L-20,480 Z" {f(c1)} opacity="0.75"/>'
            f'<path d="M-20,{front} C150,{front-50} 330,{front-20} 470,{front-5} S660,{front-35} 740,{front-10} L740,480 L-20,480 Z" {f("hill-dark" if not dark else "hill")}/>')


def hill_only(y=380, n="hill"):
    return f'<path d="M-20,{y} C140,{y-40} 330,{y-30} 470,{y-6} S660,{y-30} 740,{y-8} L740,480 L-20,480 Z" {f(n)}/>'


def tree(x, y, s=1.0, tall=False):
    h = 150 if not tall else 280
    g = (f'<rect x="-16" y="-{h}" width="32" height="{h}" rx="14" {f("trunk")}/>'
         + ell(0, -h - 10, 78, 62, "leaf") + circ(-52, -h + 8, 46, "leaf") + circ(52, -h + 8, 46, "leaf")
         + circ(-20, -h - 34, 38, "leaf-light") + circ(34, -h - 20, 28, "leaf-light"))
    if tall:
        g = (f'<rect x="-20" y="-{h}" width="40" height="{h}" rx="16" {f("trunk")}/>'
             + f'<path d="M0,-{h*0.55} L74,-{h*0.72}" fill="none" class="stroke-trunk" stroke-width="14" stroke-linecap="round"/>'
             + ell(0, -h - 14, 96, 70, "leaf") + circ(-66, -h + 8, 52, "leaf") + circ(66, -h + 8, 52, "leaf")
             + circ(-26, -h - 44, 44, "leaf-light") + circ(40, -h - 24, 32, "leaf-light"))
    return place(x, y, s, inner=g)


def bush(x, y, s=1.0):
    return place(x, y, s, inner=circ(-26, -18, 26, "leaf") + circ(8, -26, 32, "leaf") + circ(40, -14, 24, "leaf-light"))


def flowers(pts):
    out = ""
    for i, (x, y) in enumerate(pts):
        n = "flower-a" if i % 2 == 0 else "flower-b"
        out += line(f"M{x},{y} L{x},{y+16}", "leaf", 4)
        for k in range(5):
            import math
            a = k * 72 * math.pi / 180
            out += circ(round(x + 7 * math.cos(a), 1), round(y + 7 * math.sin(a), 1), 5.5, n)
        out += circ(x, y, 4, "sun")
    return out


def pond(x, y, rx=150, ry=44):
    return (ell(x, y, rx, ry, "water") + ell(x - rx * .25, y - ry * .2, rx * .45, ry * .3, "water-light", 0, 'opacity="0.7"')
            + ell(x + rx * .45, y + ry * .25, 22, 8, "leaf") + ell(x - rx * .6, y + ry * .35, 18, 7, "leaf"))


def butterfly(x, y, s=1.0, rot=0):
    g = ell(-9, -4, 10, 7, "flower-b", -20) + ell(9, -4, 10, 7, "flower-b", 20) + ell(-7, 6, 7, 5, "flower-a") + ell(7, 6, 7, 5, "flower-a") + ell(0, 0, 2.5, 8, "eye")
    return place(x, y, s, rot=rot, inner=g)


# ---------------- characters (feet at 0,0; facing right) ----------------
def face(mood, cx, cy, spread=28, big=False):
    ex1, ex2 = cx - spread / 2, cx + spread / 2
    r = 6 if mood == "surprised" else 4.6
    if mood == "sleepy":
        eyes = line(f"M{ex1-5},{cy} Q{ex1},{cy+6} {ex1+5},{cy}", "eye", 2.6) + line(f"M{ex2-5},{cy} Q{ex2},{cy+6} {ex2+5},{cy}", "eye", 2.6)
    else:
        eyes = circ(ex1, cy, r, "eye") + circ(ex2, cy, r, "eye") + circ(ex1 + 1.6, cy - 1.8, 1.7, "white") + circ(ex2 + 1.6, cy - 1.8, 1.7, "white")
    my = cy + 22
    if mood == "sad":
        mouth = line(f"M{cx-7},{my+4} Q{cx},{my-4} {cx+7},{my+4}", "eye", 2.6)
        eyes += f'<path d="M{ex2+8},{cy+6} q4,8 0,12 q-4,-4 0,-12 Z" {f("water-light")}/>'
    elif mood == "surprised":
        mouth = ell(cx, my + 1, 5, 6.5, "eye")
    else:
        mouth = line(f"M{cx-8},{my-2} Q{cx},{my+8} {cx+8},{my-2}", "eye", 2.6)
    return eyes + mouth


def fox(mood="happy", arms="down", tail=True):
    g = ""
    if tail:
        g += ell(-52, -42, 44, 20, "fox", 32) + circ(-87, -65, 14, "cream")
    g += ell(0, -40, 38, 42, "fox") + ell(6, -36, 22, 30, "cream")
    g += ell(-14, -5, 17, 9, "fox-dark") + ell(20, -5, 17, 9, "fox-dark")
    # arms
    if arms == "down":
        g += line("M-30,-62 L-34,-30", "fox-dark", 13) + line("M38,-62 L42,-30", "fox-dark", 13)
    elif arms == "up":
        g += line("M-30,-66 L-52,-118", "fox-dark", 13) + line("M38,-66 L60,-118", "fox-dark", 13)
    elif arms == "hold":
        g += line("M-26,-60 L28,-48", "fox-dark", 13) + line("M38,-62 L40,-44", "fox-dark", 13)
    elif arms == "reach":
        g += line("M-30,-64 L-40,-36", "fox-dark", 13) + line("M38,-66 L70,-132", "fox-dark", 13)
    elif arms == "out":
        g += line("M-30,-62 L-54,-72", "fox-dark", 13) + line("M38,-62 L64,-76", "fox-dark", 13)
    g += circ(8, -104, 35, "fox")
    g += tri([(-16, -122), (-14, -166), (8, -134)], "fox", 10) + tri([(24, -134), (46, -164), (46, -116)], "fox", 10)
    g += tri([(-12, -130), (-12, -152), (0, -137)], "pink", 4) + tri([(30, -138), (40, -152), (41, -128)], "pink", 4)
    g += ell(8, -88, 25, 17, "cream")
    g += face(mood, 8, -108)
    g += ell(8, -96, 7, 5, "eye")
    g += circ(-12, -92, 5, "pink", 'opacity="0.7"') + circ(28, -92, 5, "pink", 'opacity="0.7"')
    return g


def bunny(mood="happy", arm="down"):
    g = ell(-26, -20, 12, 12, "cream")
    g += ell(0, -36, 31, 37, "bunny") + ell(2, -30, 18, 26, "cream")
    g += ell(-12, -5, 15, 8, "bunny-dark") + ell(16, -5, 15, 8, "bunny-dark")
    if arm == "down":
        g += line("M-26,-52 L-30,-24", "bunny-dark", 11) + line("M30,-52 L34,-24", "bunny-dark", 11)
    elif arm == "point":
        g += line("M-26,-52 L-30,-24", "bunny-dark", 11) + line("M30,-56 L62,-70", "bunny-dark", 11)
    elif arm == "up":
        g += line("M-26,-56 L-42,-92", "bunny-dark", 11) + line("M30,-56 L46,-92", "bunny-dark", 11)
    elif arm == "hold":
        g += line("M-24,-50 L24,-48", "bunny-dark", 11) + line("M30,-52 L32,-40", "bunny-dark", 11)
    g += ell(-12, -132, 10, 32, "bunny", -8) + ell(16, -134, 10, 32, "bunny", 10)
    g += ell(-12, -132, 5, 24, "pink", -8) + ell(16, -134, 5, 24, "pink", 10)
    g += circ(2, -86, 29, "bunny")
    g += face(mood, 2, -96, 24)
    g += ell(2, -84, 6, 4.5, "pink")
    g += circ(-14, -82, 5, "pink", 'opacity="0.7"') + circ(18, -82, 5, "pink", 'opacity="0.7"')
    return g


def owl(mood="happy", wings="closed"):
    g = ""
    if wings == "open":
        g += ell(-52, -62, 44, 16, "owl", -28) + ell(52, -62, 44, 16, "owl", 28)
    else:
        g += ell(-34, -48, 14, 30, "owl", 6) + ell(34, -48, 14, 30, "owl", -6)
    g += ell(0, -48, 34, 46, "owl") + ell(0, -38, 22, 32, "owl-light")
    for i in range(3):
        g += line(f"M-12,{-50+i*14} q6,6 12,0 q6,6 12,0", "owl", 3)
    g += tri([(-26, -88), (-32, -116), (-6, -98)], "owl", 8) + tri([(26, -88), (32, -116), (6, -98)], "owl", 8)
    g += circ(-15, -76, 17, "cream") + circ(15, -76, 17, "cream")
    if mood == "sleepy":
        g += line("M-23,-76 q8,7 16,0", "eye", 2.8) + line("M7,-76 q8,7 16,0", "eye", 2.8)
    else:
        g += circ(-15, -76, 8, "eye") + circ(15, -76, 8, "eye") + circ(-12.5, -79, 2.4, "white") + circ(17.5, -79, 2.4, "white")
    g += tri([(-6, -66), (6, -66), (0, -54)], "beak", 4)
    g += ell(-12, -2, 11, 5, "beak") + ell(12, -2, 11, 5, "beak")
    return g


def turtle(mood="happy"):
    g = ell(-48, -8, 14, 9, "turtle") + ell(24, -8, 14, 9, "turtle") + ell(-8, -8, 14, 9, "turtle") + ell(54, -8, 14, 9, "turtle")
    g += tri([(-66, -18), (-80, -12), (-64, -8)], "turtle", 4)
    g += f'<path d="M-72,-16 C-72,-86 74,-86 74,-16 Z" {f("shell")}/>'
    g += ell(-34, -42, 15, 11, "shell-light") + ell(2, -52, 17, 12, "shell-light") + ell(40, -42, 15, 11, "shell-light") + ell(2, -26, 17, 9, "shell-light")
    g += ell(84, -34, 22, 18, "turtle") + line("M72,-26 L74,-18", "turtle", 12)
    g += circ(90, -40, 4.2, "eye") + circ(91.6, -41.6, 1.4, "white")
    g += (line("M88,-28 Q94,-22 100,-28", "eye", 2.4) if mood != "sad" else line("M88,-24 Q94,-30 100,-24", "eye", 2.4))
    g += circ(80, -30, 4, "pink", 'opacity="0.7"')
    return g


def kite(rot=0, s=1.0, tail=True, x=0, y=0):
    body = (f'<path d="M0,-58 L40,0 L0,0 Z" {f("kite")}/><path d="M0,-58 L-40,0 L0,0 Z" {f("kite-dark")}/>'
            f'<path d="M0,72 L40,0 L0,0 Z" {f("kite-dark")}/><path d="M0,72 L-40,0 L0,0 Z" {f("kite")}/>'
            + line("M0,-58 L0,72", "white", 3) + line("M-40,0 L40,0", "white", 3))
    if tail:
        body += line("M0,72 C-22,100 22,124 0,150 S-20,190 4,214", "string", 4)
        for i, (bx, by, n) in enumerate([(-7, 100, "kite-yellow"), (6, 136, "kite-blue"), (-4, 176, "kite-yellow")]):
            body += tri([(bx, by), (bx - 14, by - 9), (bx - 14, by + 9)], n, 3) + tri([(bx, by), (bx + 14, by - 9), (bx + 14, by + 9)], n, 3) + circ(bx, by, 3.6, n)
    g = f'<g transform="translate({x} {y}) rotate({rot}) scale({s})">{body}</g>'
    return g


def string(d):
    return line(d, "string", 3)


# ---------------- scene frame ----------------
def scene(inner, sky="sky", w=710, h=460):
    return (f'<svg viewBox="0 0 {w} {h}" preserveAspectRatio="xMidYMid slice" role="img" aria-hidden="true">'
            f'<rect width="{w}" height="{h}" {f(sky)}/>{inner}</svg>')


def base_day(sunpos=(110, 90), clouds=((330, 80, 1), (560, 130, 0.8)), front=380, back=330):
    s = sun(*sunpos) if sunpos else ""
    for c in clouds:
        s += cloud(*c)
    return s + hills(front, back)


def scenes():
    S = {}
    # 5: waking up under the big tree
    S[5] = scene(base_day((120, 90)) + tree(580, 400, 1.15) + bush(80, 392, 1.1)
                 + place(300, 420, 1.35, inner=fox("happy", "up")) + flowers([(180, 425), (430, 430), (480, 410)])
                 + butterfly(450, 220))
    # 6: finds the kite
    kx, ky = 300 + 40 * 1.45, 425 - 52 * 1.45
    S[6] = scene(base_day((590, 80), ((170, 70, 1), (400, 120, .8))) + tree(110, 400, 1.3) + flowers([(560, 420), (620, 400)])
                 + place(300, 425, 1.45, inner=fox("surprised", "hold")) + kite(14, 0.62, True, kx + 24, ky - 38))
    # 7: running up hill, kite rising
    S[7] = scene(sun(600, 90) + cloud(240, 80, 1) + cloud(470, 150, .8) + hill_only(330, "hill") + hill_only(400, "hill-dark")
                 + place(230, 395, 1.3, rot=-6, inner=fox("happy", "reach"))
                 + string("M312,262 C380,230 430,190 460,150") + kite(18, 0.72, True, 468, 112) + wind(40, 150, 1, 3) + wind(520, 280, .8, 2))
    # 8: whoosh, kite flies off
    S[8] = scene(sun(100, 80) + cloud(300, 150, .9) + cloud(580, 60, .7) + hills(385, 340)
                 + place(180, 420, 1.35, inner=fox("surprised", "up"))
                 + string("M590,140 C520,230 400,200 330,250 S260,300 235,288") + kite(24, 0.7, True, 596, 92)
                 + wind(230, 60, 1.1, 3) + wind(420, 110, 1, 3) + wind(40, 330, .7, 1))
    # 9: where did it go
    S[9] = scene(base_day((590, 90), ((160, 90, 1), (430, 60, .8))) + bush(120, 380, 1.2) + bush(610, 372, 1.3) + tree(660, 380, .8)
                 + place(350, 430, 1.55, inner=fox("sad", "out"))
                 + '<text x="190" y="190" class="qmark">?</text><text x="500" y="160" class="qmark">?</text><text x="560" y="250" class="qmark small">?</text>')
    # 10: bunny tells
    S[10] = scene(base_day((110, 90), ((330, 70, 1), (560, 120, .8)), 385, 335) + pond(630, 352, 80, 20) + tree(60, 380, .8)
                  + place(190, 425, 1.4, inner=fox("surprised", "down"))
                  + place(480, 425, 1.45, inner=bunny("happy", "point")) + flowers([(330, 430), (380, 418), (590, 430)]))
    # 11: at the pond
    S[11] = scene(base_day((590, 80), ((180, 80, 1), (420, 60, .8)), 375, 330) + pond(400, 380, 270, 62)
                  + place(130, 400, 1.2, inner=fox("happy", "down")) + place(235, 404, 1.1, inner=bunny("happy", "down"))
                  + place(430, 388, 1.5, inner=turtle("happy"))
                  + line("M560,350 L560,290", "leaf", 5) + line("M580,352 L584,300", "leaf", 5) + ell(560, 285, 6, 16, "trunk") + ell(584, 295, 6, 16, "trunk"))
    # 12: owl in the oak, kite up top
    S[12] = scene(base_day((110, 90), ((300, 70, 1), (190, 150, .7)), 395, 345) + tree(540, 410, 1.3, tall=True)
                  + place(612, 218, 0.9, flip=True, inner=owl("happy")) + kite(-14, 0.5, True, 520, 70)
                  + place(130, 430, 1.4, inner=fox("surprised", "down")) + place(260, 432, 1.25, inner=bunny("happy", "down")))
    # 13: kite is stuck, fox cannot reach
    S[13] = scene(base_day((110, 90), ((300, 60, 1), (180, 160, .7)), 400, 350) + tree(470, 415, 1.45, tall=True)
                  + kite(10, 0.52, True, 468, 62)
                  + place(220, 430, 1.5, inner=fox("sad", "reach")) + place(120, 432, 1.2, inner=bunny("sad", "down")))
    # 14: build a tower
    S[14] = scene(base_day((110, 90), ((300, 60, 1), (180, 150, .7)), 405, 360) + tree(600, 420, 1.3, tall=True) + kite(10, 0.46, True, 560, 56)
                  + place(396, 432, 1.15, inner=turtle("happy"))
                  + place(380, 332, .88, inner=bunny("happy", "down"))
                  + place(380, 232, .76, inner=fox("happy", "reach", False))
                  + place(520, 150, .55, flip=True, inner=owl("happy", "open")) + flowers([(120, 430), (200, 440)]))
    # 15: got it
    S[15] = scene(base_day((110, 90), ((300, 60, 1), (180, 150, .7)), 405, 360) + tree(600, 420, 1.3, tall=True)
                  + place(396, 432, 1.15, inner=turtle("happy"))
                  + place(380, 332, .88, inner=bunny("happy", "up"))
                  + place(380, 232, .76, inner=fox("happy", "reach", False))
                  + kite(10, 0.4, True, 497, 70) + stars([(470, 112, 14), (535, 98, 10), (440, 152, 9)]))
    # 16: safe on the ground, all together
    S[16] = scene(base_day((590, 90), ((170, 70, 1), (400, 110, .8)), 385, 340) + tree(660, 410, .9)
                  + place(120, 430, 1.1, inner=turtle("happy")) + place(290, 432, 1.35, inner=bunny("happy", "up"))
                  + place(470, 434, 1.5, inner=fox("happy", "hold")) + string("M530,372 C548,344 566,322 580,300") + kite(8, 0.5, True, 580, 300) + place(620, 140, .85, inner=owl("happy", "open"))
                  + flowers([(240, 436), (400, 440)]))
    # 17: all hold the string
    S[17] = scene(sun(100, 80) + cloud(540, 70, 1) + cloud(290, 170, .7) + hill_only(340, "hill") + hill_only(410, "hill-dark")
                  + place(160, 410, 1.0, inner=turtle("happy")) + place(310, 414, 1.1, inner=bunny("happy", "up"))
                  + place(470, 420, 1.3, inner=fox("happy", "reach", True))
                  + string("M540,288 C530,240 500,160 440,100") + kite(14, 0.62, True, 440, 72) + wind(580, 190, .7, 2))
    # 18: kite dances
    S[18] = scene(sun(600, 90) + cloud(160, 90, 1) + cloud(420, 40, .7) + hills(400, 360)
                  + wind(80, 150, 1.1, 3) + wind(440, 230, 1, 3) + wind(260, 300, .8, 2)
                  + string("M330,120 C340,200 360,260 352,342") + kite(-12, 0.95, True, 330, 90)
                  + place(300, 420, 1.0, inner=turtle("happy")) + place(430, 424, 1.1, inner=bunny("happy", "up"))
                  + place(560, 430, 1.3, inner=fox("happy", "up")) + butterfly(110, 330) + butterfly(640, 280, .9, 20))
    # 19: sunset, owl flies with the kite
    S[19] = scene(circ(355, 335, 84, "sun", 'opacity="0.28"') + circ(355, 335, 62, "sun") + cloud(130, 110, 1, ) + cloud(580, 90, .9)
                  + hill_only(350, "hill-dark") + hill_only(410, "leaf") + kite(10, 0.6, True, 220, 110)
                  + place(450, 150, .85, inner=owl("happy", "open"))
                  + place(180, 425, 1.0, inner=turtle("happy")) + place(540, 428, 1.15, inner=bunny("happy", "down"))
                  + place(360, 432, 1.35, inner=fox("happy", "up")), sky="sky-eve")
    # 20: night, sleepy friends
    S[20] = scene(moon(580, 90) + stars([(120, 70, 12), (260, 130, 9), (400, 60, 11), (470, 150, 8), (660, 200, 9), (60, 190, 8)])
                  + hill_only(360, "hill-dark") + hill_only(420, "leaf") + tree(80, 410, 1.1)
                  + place(180, 420, 1.0, inner=turtle("sleepy")) + place(560, 428, 1.2, inner=bunny("sleepy", "down"))
                  + place(360, 432, 1.4, inner=fox("sleepy", "down")) + place(270, 424, .8, flip=True, inner=owl("sleepy"))
                  + kite(-70, 0.5, True, 470, 360, ), sky="sky-night")
    return S


def cover_art():
    return scene(sun(110, 100) + cloud(120, 250, .8) + cloud(600, 250, .7) + hills(400, 350)
                 + string("M420,330 C480,280 520,200 560,150") + kite(18, 0.9, True, 570, 108)
                 + place(330, 440, 1.7, inner=fox("happy", "reach")) + bush(110, 410, 1.2) + flowers([(200, 440), (500, 440), (620, 420)])
                 + wind(60, 220, 1.0, 3), w=710, h=460)


def vignette():
    return (f'<svg viewBox="0 0 300 260" role="img" aria-hidden="true">' + kite(-10, 1.1, True, 150, 70) + '</svg>')


def small_fox_icon():
    return f'<svg viewBox="-100 -190 220 200" role="img" aria-hidden="true">{fox("happy", "down")}</svg>'


def worksheet_kite():
    body = ('<path d="M0,-58 L40,0 L0,72 L-40,0 Z" class="fill-white stroke-eye" stroke-width="3" stroke-dasharray="8 7" stroke-linejoin="round"/>'
            + line("M0,-58 L0,72", "eye", 2.5, 'stroke-dasharray="6 6"') + line("M-40,0 L40,0", "eye", 2.5, 'stroke-dasharray="6 6"')
            + line("M0,72 C-22,100 22,124 0,150 S-20,190 4,214", "eye", 3, 'stroke-dasharray="7 7"'))
    return f'<svg viewBox="-70 -70 140 300" role="img" aria-hidden="true">{body}</svg>'
