#!/usr/bin/env python3
"""Builds the three sample HTML files of the course / workbook theme.
Sample text and placeholder art are the designer's own. Output: sample-screen.html,
sample-interior.html, sample-wrap-cover.html, sample-wrap-cover-guides.html (CSS inlined)."""
import os, html, sys

HERE = os.path.dirname(os.path.abspath(__file__))
CSS = open(os.path.join(HERE, "theme.css")).read()

TITLE = "Organise Your Home in Small Steps"
SUB = "A practical course with exercises"
AUTHOR = "Maya Fernandes"
YEAR = "2026"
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

# ---------- sample content (designer's own text) ----------
CHAPTERS = [
 {
  "title": "Start with a Plan",
  "lead": "Decide where you will begin, and how little time you need to make a real start.",
  "secs": [
   ("Why small steps work",
    ["A big clear-out depends on one long day of energy, and most weeks do not have one. A task of ten minutes fits into an ordinary day, so you can do it again tomorrow.",
     "After a week you have seven small wins, and the room already looks different. That change is what keeps you going."],
    "Key point", "Finish a small area completely before you start another.",
    "A planner page with one short task for each day."),
   ("Choose one zone",
    ["A zone is a small area with clear edges: one drawer, one shelf, one corner of a table. Pick a zone you see every day, so the result gives you a lift each time you pass it.",
     "Write the zone down. A named zone is much harder to drift away from than a vague plan to tidy up."],
    "Tip", "Take a quick photo of the zone before you start. It is useful to look at later.",
    "A floor plan with one zone marked in yellow."),
   ("Gather your tools",
    ["You need very little: three boxes or bags, a marker for labels, a cloth for wiping the shelf, and a timer. Put them in one place before you begin, so you do not stop halfway to look for them.",
     "Keep the tools together in a basket. It becomes your starter kit for every zone that follows, and it saves the minutes that usually go on setting up."],
    "Key point", "A ready kit removes the excuse to start tomorrow.", None),
  ],
  "summary": "Start small, name one zone, and keep your tools in one basket. A clear plan for ten minutes beats a vague plan for a whole weekend.",
  "tips": ["Pick the same time each day, such as after breakfast, so the habit attaches to something you already do.",
           "Choose a zone you can finish in one week.",
           "Tell one person your plan. Saying it aloud makes it real."],
  "ws": {"title": "My first zone", "intro": "Fill this in before you touch a single item.",
         "fields": [("The zone I will start with", 1), ("Why I chose it", 1), ("Tools I still need to find", 1)],
         "table": ("Day", "The ten-minute task", ["Mon", "Tue", "Wed", "Thu", "Fri"])},
  "mcq": [("How long should each daily task take?", ["Two hours", "About ten minutes", "A whole weekend", "One minute"], 1),
          ("What is a zone?", ["A whole house", "A small area with clear edges", "A type of box", "A weekly goal"], 1),
          ("Why take a photo before you start?", ["To post it online", "To compare with the result later", "It is required", "To count items"], 1),
          ("Where should your tools be kept?", ["In different rooms", "Together in one basket", "In the car", "Nowhere in particular"], 1),
          ("What should you finish before starting another area?", ["The first small area", "Every room", "The garage", "Nothing"], 0)],
  "qna": [("Why do small steps work better than a big clear-out?", "A small task fits into a normal day and can be repeated, so progress adds up. A big clear-out needs one long day of energy that rarely arrives."),
          ("What makes a good first zone?", "A small area with clear edges that you see every day, such as one drawer or one shelf, and that you can finish within a week."),
          ("What goes in your starter kit?", "Three boxes or bags, a marker, a cloth and a timer, all kept together in one basket.")],
  "check": ["I can name my first zone.", "I can explain why ten minutes is enough.", "I have gathered my starter kit.", "I know what I will do on each day this week."],
 },
 {
  "title": "Sort Without Stress",
  "lead": "Make quick decisions about each item, and keep the ones that are hard to decide on hold.",
  "secs": [
   ("The four boxes",
    ["Label four boxes: Keep, Donate, Recycle and Unsure. Take everything out of your zone and put each item into exactly one box. Aim for less than ten seconds per item.",
     "The Unsure box is the secret. It lets you move on without arguing with yourself, and you can come back to it later."],
    "Key point", "Every item goes into a box. Nothing goes back on the shelf yet.",
    "Four labelled boxes ready for sorting."),
   ("Items with memories",
    ["Some things are hard to sort because of the story behind them. Give memories a limit, such as one box for the whole house. When the box is full, a new keepsake means choosing one to let go.",
     "A photograph can hold the memory of a bulky item. You keep the story and free the space."],
    "Tip", "Ask: would I miss it if it were gone? If not, it can go.",
    "A single memory box with a photo frame and a keepsake."),
   ("The ten-minute rule",
    ["Set the timer for ten minutes and stop when it rings, even if you are in a good flow. Stopping on time teaches you that the task is small, and you will look forward to the next one.",
     "Take the Donate box to the door or the car the same day. Write a date on the Unsure box, and open it again in one month. Anything you have not missed can go."],
    "Key point", "Stop when the timer rings. The plan works because it is small.", None),
  ],
  "summary": "Use four boxes and a timer. Decide fast, park the doubts in the Unsure box, and move donations out of the house on the same day.",
  "tips": ["Wear something comfortable and put on music. It changes the mood of the job.",
           "Sort on a table or the floor, not inside the cupboard, so you see everything at once.",
           "If you pick up an item three times without deciding, put it in the Unsure box."],
  "ws": {"title": "My four boxes", "intro": "Use this page while you sort your first zone.",
         "fields": [("Three items I put in Keep", 1), ("Three items I put in Donate", 1), ("What I will do with the Unsure box, and when", 1)],
         "table": ("Box", "Number of items", ["Keep", "Donate", "Recycle", "Unsure"])},
  "mcq": [("How many boxes does the sorting method use?", ["Two", "Three", "Four", "Five"], 2),
          ("What is the Unsure box for?", ["Rubbish", "Items you cannot decide on yet", "Gifts", "Broken things"], 1),
          ("What should you do when the timer rings?", ["Keep going", "Stop", "Start a new zone", "Restart the timer"], 1),
          ("When should the Donate box leave the house?", ["The same day", "Next month", "Never", "At year end"], 0),
          ("How can a bulky keepsake be remembered?", ["Hide it", "Take a photograph of it", "Buy another", "Forget it"], 1)],
  "qna": [("Why aim for less than ten seconds per item?", "Quick decisions stop you arguing with yourself. If an item takes longer, it belongs in the Unsure box."),
          ("How do you limit keepsakes?", "Give them one box. When the box is full, adding a new keepsake means letting one go."),
          ("What happens to the Unsure box?", "Write a date on it and open it again after one month. Anything you have not missed can go.")],
  "check": ["I can sort an item in about ten seconds.", "I know what the Unsure box is for.", "I have a limit for keepsakes.", "I took my donations out on the same day."],
 },
 {
  "title": "Give Everything a Home",
  "lead": "Decide where each item lives, so putting it back takes seconds.",
  "secs": [
   ("Store things where you use them",
    ["Walk through a normal day and notice where you reach for each item. Keys, chargers and post belong near the door. Pans belong beside the cooker. The closer a home is to the place of use, the more likely the item returns to it.",
     "Rarely used things, such as party supplies, can move to high or far places."],
    "Key point", "The home of an item is where you use it, not where there is spare space.",
    "Shelves with labelled baskets by the place of use."),
   ("Containers and labels",
    ["Measure the space before you buy any container. Many people buy boxes first and find that they do not fit. Use what you already have, such as shoe boxes and jars, and buy only for the gaps that remain.",
     "A short label on the front tells everyone in the house where things go."],
    "Tip", "Label the shelf as well as the box, so the home is clear even when the box is out.",
    "A drawer with dividers, each section holding one kind of item."),
   ("Make it easy to put back",
    ["Aim for one movement: open and drop. Lids that need two hands, deep stacks and crowded shelves make you leave things out. Put the items you use most at eye level and the heavy ones low.",
     "Leave a little space in each home. A full shelf has no room for the next thing, and a tidy home will not stay tidy for long without it."],
    "Key point", "If putting it back takes more than a few seconds, change the home, not the person.", None),
  ],
  "summary": "Give every item one home close to where you use it. Measure first, label clearly, and make putting things back a single easy movement.",
  "tips": ["Use a basket by the door for items that belong in other rooms. Empty it once a day.",
           "Group like with like: all batteries together, all cables together.",
           "Leave about one fifth of each shelf empty."],
  "ws": {"title": "Homes for my items", "intro": "Choose five items that are often out of place.",
         "fields": [("Where I use these items", 1), ("Containers I already have at home", 1), ("What I still need to buy, if anything", 1)],
         "table": ("Item", "Its new home", ["1.", "2.", "3.", "4.", "5."])},
  "mcq": [("Where should an everyday item live?", ["Where there is spare space", "Close to where you use it", "In the loft", "In a box"], 1),
          ("What should you do before buying containers?", ["Measure the space", "Choose a colour", "Ask a friend", "Wait a year"], 0),
          ("Where do the items you use most go?", ["At eye level", "On the floor", "At the back", "In a box"], 0),
          ("Why leave some space in each home?", ["To save money", "There is room for the next item", "It looks empty", "For dust"], 1),
          ("What does a label tell people?", ["Where things go", "What things cost", "How old things are", "Nothing"], 0)],
  "qna": [("Why should homes be close to where things are used?", "The less effort it takes to put an item back, the more likely it is to be put back."),
          ("What is the risk of buying containers first?", "They may not fit the space, so money and room are wasted. Measure first and use what you already have."),
          ("What does one movement mean?", "Putting an item back by opening and dropping, without moving other things or using two hands.")],
  "check": ["I can say where each of my five items lives.", "I measure before I buy containers.", "I labelled at least one shelf or box.", "I left space in each home."],
 },
 {
  "title": "Keep It Going",
  "lead": "Build two tiny habits that protect your result, and know how to restart when life gets busy.",
  "secs": [
   ("The daily reset",
    ["Spend five minutes each evening returning things to their homes. Start in the room you use most, and put everything that is out of place into a basket as you walk round.",
     "Do it at the same time each day, right after a regular event such as dinner. A reset that has a trigger happens without much thought."],
    "Key point", "Five minutes every day beats two hours once a month.",
    "A ten-minute timer, here set to five."),
   ("The weekly check-in",
    ["Once a week take fifteen minutes to look at one zone. Open the Unsure box if its date has come, empty the basket by the door, and ask whether one thing can go.",
     "Try one in, one out. When something new arrives, something of the same kind leaves. It keeps the total steady with almost no effort."],
    "Tip", "Put the check-in in your calendar, with the day and time.",
    "A calendar with the weekly check-in marked."),
   ("When life gets busy",
    ["Some weeks the plan will slip, and that is normal. Do not try to catch up on everything. Return to the smallest step, a single zone for ten minutes, and rebuild from there.",
     "Celebrate what stays tidy. Look at your first photo from time to time and notice how far you have come. That is the best motivation to continue."],
    "Key point", "Slipping is not failing. Restart with one zone.", None),
  ],
  "summary": "A five-minute reset each day and a fifteen-minute check each week keep your home in order. When life gets busy, restart with one zone.",
  "tips": ["Link the reset to something you do anyway, such as the evening news or washing up.",
           "Use one in, one out for clothes, books and kitchen items.",
           "Keep your before photo where you can see it."],
  "ws": {"title": "My upkeep plan", "intro": "Make your two habits specific.",
         "fields": [("My daily reset: when and where", 1), ("My weekly check-in: which day and time", 1), ("What I will do if I miss a week", 1)],
         "table": ("Week", "Zone I will check", ["1", "2", "3", "4"])},
  "mcq": [("How long should the daily reset take?", ["About five minutes", "Two hours", "One minute", "All evening"], 0),
          ("What does one in, one out mean?", ["A new item replaces an old one", "Buy more things", "Keep everything", "Move house"], 0),
          ("When should the weekly check-in happen?", ["Whenever you feel like it", "On a set day and time", "Once a year", "Never"], 1),
          ("How do you restart after a busy week?", ["Catch up on everything", "Start again with one zone", "Give up", "Wait a month"], 1),
          ("What helps a habit stick?", ["A trigger such as dinner", "A very long list", "Luck", "A new box"], 0)],
  "qna": [("Why attach the reset to a regular event?", "The event acts as a reminder, so the habit happens without much thought or willpower."),
          ("What do you do at a weekly check-in?", "Look at one zone for fifteen minutes: open the Unsure box if it is due, empty the door basket, and see whether one thing can go."),
          ("What should you do when the plan slips?", "Do not try to catch up. Go back to the smallest step, one zone for ten minutes, and build again.")],
  "check": ["I know when my daily reset happens.", "I have my weekly check-in in the calendar.", "I can use one in, one out.", "I know how to restart after a busy week."],
 },
]
DESC = ["A cluttered home does not need a free weekend or a big clear-out. It needs a plan you can start today and finish in small pieces.",
        "This course takes you through four short chapters: making a plan, sorting without stress, giving every item a home, and keeping the result.",
        "Each chapter ends with tips, a worksheet, quiz questions, short-answer questions and a self check, so you can see what you have learned.",
        "All you need is a pen, a few boxes and ten minutes."]

# ---------- page builders ----------
PAGES_PER_CH = 5
FIRST_CH_PAGE = 5

def head_for(n, label):
    if n % 2 == 1:  # recto: chapter or section label
        return label
    return TITLE

def page(n, inner, label="", plain=False, cls=""):
    side = "recto" if n % 2 == 1 else "verso"
    hd = "" if plain else f'<div class="head">{E(head_for(n, label))}</div><div class="folio">{n}</div>'
    return f'<section class="page {side} {cls}" data-page="{n}">{hd}{inner}</section>'

def callout(kind, text):
    cls = "callout key" if kind == "Key point" else "callout"
    return f'<div class="{cls}"><span class="lab">{E(kind)}</span>{E(text)}</div>'

def section(num, title, paras, ck, ct, cap, art):
    body = f'<h3><span class="num">{num}</span>{E(title)}</h3>' + "".join(f"<p>{E(p)}</p>" for p in paras)
    if cap:
        body += f'<figure><div class="frame fr-sec">{art}</div><figcaption class="cap">{E(cap)}</figcaption></figure>'
    return f'<div class="sec"><div class="m">{body}</div><div class="s">{callout(ck, ct)}</div></div>'

def chapter_pages(ci, ch, start):
    k = ci + 1
    out = []
    # p1 opener
    toc = "".join(f'<li><b>{k}.{i+1}</b>{E(s[0])}</li>' for i, s in enumerate(ch["secs"]))
    toc += '<li><b>&#8226;</b>Tips, worksheet, quiz, questions and self check</li>'
    op = (f'<div class="opener"><div class="opener-top"><div class="opener-num">{k}</div><div><div class="opener-kicker">Chapter {k}</div><h1>{E(ch["title"])}</h1></div></div>'
          f'<p class="lead">{E(ch["lead"])}</p><div class="frame fr-open">{art_open(k)}</div>'
          f'<ul class="inthis">{toc}</ul></div>')
    out.append(page(start, op, f"Chapter {k}: {ch['title']}"))
    lab = f"Chapter {k}: {ch['title']}"
    # p2 sections 1, 2 (each with an image)
    s = ch["secs"]
    p2 = "".join(section(f"{k}.{i+1}", *s[i], SEC_ART[(ci * 2 + i) % 8]()) for i in range(2))
    out.append(page(start + 1, p2, lab))
    # p3 section 3 (no image place filled), summary, tips
    p3 = section(f"{k}.3", *s[2], "")
    p3 += f'<div class="sec"><div class="m"><div class="summary"><span class="lab">Summary</span><p>{E(ch["summary"])}</p></div></div></div>'
    tips = "".join(f"<li>{E(t)}</li>" for t in ch["tips"])
    p3 += f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>Tips</h2><ol class="tips">{tips}</ol></div><div class="s"><div class="callout"><span class="lab">How to use these</span>Pick one tip and try it this week. Come back to the others next week.</div></div></div>'
    out.append(page(start + 2, p3, lab))
    # p4 worksheet + MCQs
    w = ch["ws"]
    flds = "".join(f'<div class="field"><label>{E(l)}</label><div class="write h{h}w"></div></div>' for l, h in w["fields"])
    th1, th2, rows = w["table"]
    trs = "".join(f'<tr><td>{E(r)}</td><td class="wr"></td></tr>' for r in rows)
    tbl = f'<table><tr><th style="width:var(--s7)">{E(th1)}</th><th>{E(th2)}</th></tr>{trs}</table>'
    ws = (f'<div class="sec"><div class="m"><h2>Worksheet: {E(w["title"])}</h2>{flds}{tbl}</div>'
          f'<div class="s"><div class="callout"><span class="lab">Worksheet</span>{E(w["intro"])} Write straight onto the page, or copy it into a notebook.</div></div></div>')
    mq = ""
    for qi, (q, opts, ans) in enumerate(ch["mcq"]):
        o = "".join(f'<div><b>{"ABCD"[i]}.</b>{E(t)}</div>' for i, t in enumerate(opts))
        mq += f'<div class="mcq"><div class="q"><span class="n">{qi+1}.</span><span>{E(q)}</span></div><div class="opts">{o}</div></div>'
    mc = f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>Quiz: choose one answer</h2>{mq}</div><div class="s"><div class="callout"><span class="lab">Answers</span>Check your answers in the answer key at the back of the book.</div></div></div>'
    out.append(page(start + 3, ws + mc, lab))
    # p5 QnA + checklist
    qn = ""
    for qi, (q, a) in enumerate(ch["qna"]):
        qn += f'<div class="qna"><div class="q">{qi+1}. {E(q)}</div><div class="write h3w"></div></div>'
    qs = f'<div class="sec"><div class="m"><h2>Questions and answers</h2>{qn}</div><div class="s"><div class="callout"><span class="lab">Your own words</span>Write two or three sentences for each. A model answer is in the answer key.</div></div></div>'
    rows = "".join(f'<tr><td class="st">{E(t)}</td><td class="bx"><span class="box"></span></td><td class="bx"><span class="box"></span></td><td class="bx"><span class="box"></span></td></tr>' for t in ch["check"])
    cl = (f'<div class="sec" style="margin-bottom:0"><div class="m"><h2>How much did you learn?</h2><table class="check"><tr><th style="text-align:left">I can ...</th><th>Yes</th><th>Partly</th><th>Not yet</th></tr>{rows}</table></div>'
          f'<div class="s"><div class="callout key"><span class="lab">Next step</span>Any &ldquo;Not yet&rdquo;? Read that section again before you move on.</div></div></div>')
    out.append(page(start + 4, qs + cl, lab))
    return out

def key_page(n):
    cols = ""
    for ci, ch in enumerate(CHAPTERS):
        mk = "".join(f'<span>{i+1}. {"ABCD"[a]}</span>' for i, (_, _, a) in enumerate(ch["mcq"]))
        qa = "".join(f'<p><b>{i+1}.</b> {E(a)}</p>' for i, (_, a) in enumerate(ch["qna"]))
        cols += f'<div class="ch"><h3>Chapter {ci+1}: {E(ch["title"])}</h3><div class="mk">{mk}</div>{qa}</div>'
    inner = f'<h2>Answer key</h2><p class="note" style="margin-bottom:var(--s4)">Quiz answers are letters. The questions and answers section shows a model answer; your own words may differ.</p><div class="key2">{cols}</div>'
    return page(n, inner, "Answer key")

def cover_html(cls="cover"):
    return (f'<div class="{cls}"><div class="bar"></div><div class="ctitle">{E(TITLE)}</div><div class="csub">{E(SUB)}</div>'
            f'<div class="frame fr-cover">{art_cover()}</div><div class="cauthor">{E(AUTHOR)}</div></div>')

def back_html(inwrap=False):
    ps = "".join(f"<p>{E(p)}</p>" for p in DESC)
    return (f'<div class="back"><div class="btitle">{E(TITLE)}</div><div class="bar"></div><div class="bcopy" style="max-width:var(--col-main)">{ps}</div>'
            f'<div class="bauthor">{E(AUTHOR)}</div></div>')

def title_page(n):
    inner = f'<div class="tp"><div class="bar"></div><h1>{E(TITLE)}</h1><div class="sub">{E(SUB)}</div><div class="au">{E(AUTHOR)}</div></div>'
    return page(n, inner, plain=True)

def copyright_page(n):
    inner = (f'<div class="cr"><p>&copy; {YEAR} {E(AUTHOR)}</p><p>{E(TITLE)}</p></div>')
    return page(n, inner, plain=True)

def toc_page(n):
    rows = ""
    for ci, ch in enumerate(CHAPTERS):
        st = FIRST_CH_PAGE + ci * PAGES_PER_CH
        rows += f'<div class="row ch"><span class="lbl">{ci+1}&nbsp;&nbsp;{E(ch["title"])}</span><span class="dots"></span><span>{st}</span></div>'
        for si, s in enumerate(ch["secs"]):
            pg = st + (1 if si < 2 else 2)
            rows += f'<div class="row se"><span class="lbl">{ci+1}.{si+1}&nbsp;&nbsp;{E(s[0])}</span><span class="dots"></span><span>{pg}</span></div>'
        rows += f'<div class="row ex"><span class="lbl">Tips, worksheet, quiz, questions, self check</span><span class="dots"></span><span>{st+2}</span></div>'
    keyp = FIRST_CH_PAGE + len(CHAPTERS) * PAGES_PER_CH
    rows += f'<div class="row pl"><span class="lbl">Answer key</span><span class="dots"></span><span>{keyp}</span></div>'
    return page(n, f'<div class="toc"><h2>Contents</h2>{rows}</div>', plain=True)

def book(variant):
    pg = []
    if variant == "screen":
        pg.append(f'<section class="page recto" data-page="1" style="padding:0">{cover_html()}</section>')
    else:
        pg.append(title_page(1))
    pg += [title_page(2), copyright_page(3), toc_page(4)]
    for ci, ch in enumerate(CHAPTERS):
        pg += chapter_pages(ci, ch, FIRST_CH_PAGE + ci * PAGES_PER_CH)
    keyn = FIRST_CH_PAGE + len(CHAPTERS) * PAGES_PER_CH
    pg.append(key_page(keyn))
    last = keyn + 1
    if variant == "screen":
        pg.append(f'<section class="page verso" data-page="{last}" style="padding:0">{back_html()}</section>')
    else:
        pg.append(f'<section class="page verso blank" data-page="{last}"></section>')
    return pg, last

def doc(title, body, extra_css="", body_cls=""):
    return (f'<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>{E(title)}</title><style>{CSS}{extra_css}</style></head>'
            f'<body class="{body_cls}">{body}</body></html>')

def wrap(pages, guides=False):
    spine = f"calc({pages} * var(--spine-per-page))"
    # spine text rule (feature-08 D1): title and author only at 80 pages or more
    spine_text = ""
    if pages >= 80:
        spine_text = f'<div class="spine"><span>{E(TITLE)} {E(AUTHOR)}</span></div>'
    else:
        spine_text = '<div class="spine"></div>'
    g = ""
    if guides:
        g = ('<div class="guides">'
             '<div class="gl" style="left:var(--bleed);top:var(--bleed);width:calc(var(--page-w)*2 + var(--spine));height:var(--page-h)"></div>'
             '<div class="gl" style="left:calc(var(--bleed) + var(--page-w));top:0;width:var(--spine);height:100%"></div>'
             '<div class="gl" style="left:calc(var(--bleed) + var(--page-w) - var(--barcode-inset) - var(--barcode-w));top:calc(var(--bleed) + var(--page-h) - var(--barcode-inset) - var(--barcode-h));width:var(--barcode-w);height:var(--barcode-h)"></div>'
             '<div class="gv" style="left:calc(var(--bleed) + var(--page-w) - var(--barcode-inset) - var(--barcode-w));top:calc(var(--bleed) + var(--page-h) - var(--barcode-inset) - var(--barcode-h) - var(--guide-label-gap))">Barcode area, kept clear</div>'
             '<div class="gv" style="left:calc(var(--bleed) + var(--guide-note-x));top:var(--guide-note-y)">Guides: dashed = trim, spine, barcode area (not printed)</div></div>')
    body = f'<div class="wrap" style="--spine:{spine}">{back_html()}{spine_text}{cover_html()}{g}</div>'
    return body

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else HERE
    pg, n = book("screen")
    open(os.path.join(out, "sample-screen.html"), "w").write(doc(TITLE + " (screen PDF)", "".join(pg)))
    pg2, n2 = book("interior")
    open(os.path.join(out, "sample-interior.html"), "w").write(doc(TITLE + " (print interior)", "".join(pg2)))
    spine_mm = n2 * 0.0572
    w_mm = 2 * 3.175 + 2 * 210 + spine_mm
    h_mm = 297 + 2 * 3.175
    sz = f"@page {{ size: {w_mm:.3f}mm {h_mm:.3f}mm; margin: 0; }}"
    open(os.path.join(out, "sample-wrap-cover.html"), "w").write(doc(TITLE + " (wrap cover)", wrap(n2), sz))
    open(os.path.join(out, "sample-wrap-cover-guides.html"), "w").write(doc(TITLE + " (wrap cover, guides)", wrap(n2, True), sz))
    print("pages", n, n2, "spine_mm", round(spine_mm, 3), "wrap", round(w_mm, 3), round(h_mm, 3))
