"""Placeholder art of the course / workbook theme, copied from ../../course-workbook/build.py (lines 8-131), minus the English sample text constants.
The art has no words; it is the same in Hindi as in English."""
import os, html, sys


E = html.escape

# ---------- placeholder art (SVG, drawn from the theme's art colours) ----------
def R(x, y, w, h, c, rx=0):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" class="{c}"/>'
def C(x, y, r, c):
    return f'<circle cx="{x}" cy="{y}" r="{r}" class="{c}"/>'
def P(d, c):
    return f'<path d="{d}" class="{c}"/>'
def svg(vb, body, label, bg="bgt"):
    w, h = vb
    return (f'<svg viewBox="0 0 {w} {h}" preserveAspectRatio="xMidYMid slice" role="img" aria-label="Placeholder art: {E(label)}">'
            f'{R(0,0,w,h,bg)}{body}</svg>')

def art_planner():
    b = R(30, 12, 180, 76, "wh", 4) + R(30, 12, 180, 14, "a1", 4)
    for i in range(7):
        x = 40 + i * 24
        b += R(x, 36, 18, 22, "a7", 2)
        if i < 5: b += P(f"M{x+4} {47} l4 4 l7 -9", "a1").replace('class="a1"', 'class="k1" stroke-width="2.5"')
    b += R(40, 66, 100, 5, "a7", 2) + R(40, 76, 70, 5, "a7", 2)
    b += R(176, 60, 10, 38, "a3", 2) + P("M176 60 l5 -10 l5 10z", "a4")
    return svg((240, 100), b, "a weekly planner page with ticks")

def art_floorplan():
    b = R(30, 10, 180, 80, "wh", 3)
    b += R(36, 16, 70, 36, "a7") + R(110, 16, 94, 36, "a7") + R(36, 56, 50, 28, "a7") + R(90, 56, 114, 28, "a3")
    b += R(100, 62, 40, 10, "a4", 2) + R(146, 62, 50, 14, "a1", 2)
    b += C(60, 34, 8, "a2") + R(130, 26, 40, 16, "a2", 2)
    return svg((240, 100), b, "a floor plan with one room highlighted")

def art_boxes():
    b = ""
    cols = ["a1", "a2", "a3", "a4"]
    for i, c in enumerate(cols):
        x = 22 + i * 50
        b += R(x, 36, 42, 40, c, 3) + R(x + 6, 46, 30, 6, "wh", 2) + R(x - 2, 30, 46, 10, "a6", 2)
    b += R(10, 80, 220, 6, "a7", 2)
    return svg((240, 100), b, "four boxes in four colours")

def art_memory():
    b = R(60, 46, 90, 40, "a4", 3) + R(56, 38, 98, 12, "a6", 2)
    b += R(150, 20, 40, 52, "a3", 3) + R(156, 26, 28, 40, "wh", 2) + C(170, 40, 7, "a2") + P("M158 66 q12 -18 24 0z", "a2")
    b += P("M105 32 c-8 -12 -24 -2 -12 12 l12 12 l12 -12 c12 -14 -4 -24 -12 -12z", "a1")
    return svg((240, 100), b, "a memory box with a photo frame and a heart")

def art_shelf():
    b = R(30, 20, 180, 6, "a6") + R(30, 56, 180, 6, "a6") + R(30, 90, 180, 6, "a6")
    for i, c in enumerate(["a1", "a2", "a3", "a4", "a1"]):
        b += R(38 + i * 34, 30, 28, 26, c, 3) + R(44 + i * 34, 38, 16, 5, "wh", 1)
    for i, c in enumerate(["a4", "a1", "a2", "a3"]):
        b += R(46 + i * 40, 66, 32, 24, c, 3) + R(52 + i * 40, 73, 20, 5, "wh", 1)
    return svg((240, 100), b, "shelves with labelled baskets")

def art_drawer():
    b = R(36, 18, 168, 70, "a6", 4) + R(42, 24, 156, 58, "a5", 3)
    b += R(42, 24, 4, 58, "a1") + R(80, 24, 4, 58, "a1") + R(130, 24, 4, 58, "a1")
    for x, c in [(50, "a2"), (90, "a3"), (140, "a4")]:
        b += R(x, 34, 26, 36, c, 2)
    b += R(104, 12, 32, 6, "a2", 3)
    return svg((240, 100), b, "a drawer with dividers")

def art_clock():
    b = C(120, 50, 40, "wh") + C(120, 50, 40, "a1").replace('class="a1"', 'class="k1" stroke-width="6"')
    b += P("M120 50 L120 24", "a1").replace('class="a1"', 'class="k6" stroke-width="4"')
    b += P("M120 50 L140 62", "a1").replace('class="a1"', 'class="k4" stroke-width="4"')
    b += C(120, 50, 4, "a6") + R(112, 4, 16, 8, "a6", 2)
    b += R(40, 40, 40, 10, "a7", 3) + R(44, 58, 30, 10, "a7", 3) + R(166, 40, 40, 10, "a7", 3) + R(170, 58, 30, 10, "a7", 3)
    return svg((240, 100), b, "a ten-minute timer")

def art_calendar():
    b = R(46, 10, 148, 82, "wh", 4) + R(46, 10, 148, 16, "a1", 4)
    for r in range(3):
        for c in range(7):
            col = "a3" if (r, c) in [(0, 6), (1, 6), (2, 6)] else "a7"
            b += R(54 + c * 19, 32 + r * 19, 15, 15, col, 2)
    b += P("M148 50 l4 4 l8 -9", "a1").replace('class="a1"', 'class="k1" stroke-width="2.5"')
    return svg((240, 100), b, "a month calendar with weekly check-ins marked")

def art_open(kind):
    w, h = 300, 180
    b = ""
    if kind == 1:   # clipboard and pencil
        b += R(90, 14, 120, 152, "a6", 6) + R(98, 26, 104, 134, "wh", 3) + R(128, 8, 44, 20, "a3", 4)
        for i in range(4):
            b += R(108, 44 + i * 28, 14, 14, "a2", 3) + R(130, 48 + i * 28, 62, 6, "a7", 2)
        b += R(224, 40, 12, 110, "a3", 2) + P("M224 150 l6 18 l6 -18z", "a4")
        b += C(60, 130, 26, "a2") + C(250, 150, 18, "a4")
    elif kind == 2:  # four boxes
        for i, c in enumerate(["a1", "a2", "a3", "a4"]):
            x = 22 + i * 70
            b += R(x, 70, 62, 64, c, 4) + R(x + 10, 88, 42, 10, "wh", 3) + R(x - 3, 60, 68, 16, "a6", 3)
        b += R(10, 138, 280, 8, "a7", 3) 
    elif kind == 3:  # shelving with plant
        b += R(30, 30, 240, 8, "a6") + R(30, 94, 240, 8, "a6") + R(30, 156, 240, 8, "a6")
        for i, c in enumerate(["a1", "a2", "a3", "a4", "a1", "a2"]):
            b += R(40 + i * 38, 46, 32, 48, c, 4) + R(46 + i * 38, 60, 20, 8, "wh", 2)
        for i, c in enumerate(["a4", "a1", "a3", "a2"]):
            b += R(54 + i * 54, 110, 44, 46, c, 4) + R(62 + i * 54, 124, 28, 8, "wh", 2)
    else:            # calendar and sun
        b += R(50, 20, 200, 140, "wh", 6) + R(50, 20, 200, 26, "a1", 6)
        for r in range(4):
            for c in range(7):
                col = "a3" if c == 6 else "a7"
                b += R(60 + c * 27, 56 + r * 25, 21, 19, col, 3)
        b += C(262, 150, 22, "a3") + C(40, 150, 14, "a4")
    return svg((w, h), b, ["", "a clipboard with a checklist", "four sorting boxes", "shelves with baskets", "a calendar for the week"][kind])

def art_cover():
    w, h = 320, 240
    b = R(0, 190, w, 50, "a7") + R(50, 70, 220, 130, "wh", 4)
    b += P("M40 76 L160 14 L280 76z", "a4") + R(130, 130, 60, 70, "a6", 3) + R(142, 140, 36, 60, "a2", 2)
    b += R(64, 92, 46, 36, "a7", 3) + R(210, 92, 46, 36, "a7", 3)
    b += R(20, 150, 56, 50, "a3", 4) + R(84, 168, 40, 32, "a2", 4) + R(236, 156, 56, 44, "a1", 4) + R(26, 158, 44, 8, "wh", 2)
    b += C(40, 40, 18, "a3") + C(285, 40, 10, "a4")
    return svg((w, h), b, "a tidy house with sorted boxes", bg="bgt")

SEC_ART = [art_planner, art_floorplan, art_boxes, art_memory, art_shelf, art_drawer, art_clock, art_calendar]
