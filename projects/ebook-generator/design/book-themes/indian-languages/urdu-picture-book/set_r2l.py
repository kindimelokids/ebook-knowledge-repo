#!/usr/bin/env python3
"""Marks a PDF as a right-to-left book: catalog /ViewerPreferences /Direction /R2L and /PageLayout /TwoPageRight.
Chrome's PDF output has no way to set either, so this appends a PDF incremental update: a new copy of the catalog
object, a new xref section for that one object and a trailer whose /Prev points at the old xref. The original bytes
are not touched, so no other offset changes. Standard library only. Run: python3 set_r2l.py file.pdf [file.pdf ...]
(run after Chrome, once per file; a file that already says /R2L is left alone)."""
import re, sys


def patch(path):
    d = open(path, "rb").read()
    if b"/Direction /R2L" in d:
        print(path, "already R2L"); return
    sx = int(re.search(rb"startxref\s+(\d+)\s+%%EOF\s*$", d).group(1))
    tr = d[d.index(b"trailer", sx):]
    root = int(re.search(rb"/Root\s+(\d+)\s+0\s+R", tr).group(1))
    size = int(re.search(rb"/Size\s+(\d+)", tr).group(1))
    m = re.search(rb"(?m)^%d 0 obj\n(.*?)\nendobj" % root, d, re.S)
    body = m.group(1)
    assert body.startswith(b"<<") and body.rstrip().endswith(b">>") and b"/Type /Catalog" in body
    if b"/ViewerPreferences" in body:
        body = re.sub(rb"(/ViewerPreferences\s*<<)", rb"\1\n/Direction /R2L", body, count=1)
    else:
        body = body.rstrip()[:-2] + b"/ViewerPreferences <</Direction /R2L>>\n>>"
    body = body.rstrip()[:-2] + b"/PageLayout /TwoPageRight\n>>"
    if not d.endswith(b"\n"):
        d += b"\n"
    off = len(d)
    out = d + b"%d 0 obj\n" % root + body + b"\nendobj\n"
    xoff = len(out)
    out += b"xref\n%d 1\n%010d 00000 n \n" % (root, off)
    out += b"trailer\n<</Size %d /Root %d 0 R /Prev %d>>\nstartxref\n%d\n%%%%EOF\n" % (size, root, sx, xoff)
    open(path, "wb").write(out)
    print(path, "catalog", root, "rewritten at", off)


for p in sys.argv[1:]:
    patch(p)
