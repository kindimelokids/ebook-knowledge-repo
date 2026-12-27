#!/usr/bin/env python3
"""Minimal PDF text extractor for the page-fit prototype (stdlib only).

Reads each page's content stream from a Chrome-generated PDF:
- decodes /ActualText marked-content spans (they hold Devanagari/Urdu clusters);
- decodes plain glyph runs through each font's /ToUnicode CMap;
- returns the text of every page in page-tree order.

Written for p4-03 because PDFKit returns empty text for the Hindi and Urdu
samples (p3-12 §Known limit).  CLI: python3 pdftext.py FILE.pdf  -> JSON on stdout.
"""
import json
import re
import sys
import zlib


def _parse_objs(data):
    objs = {}
    for m in re.finditer(rb'(\d+)\s+0\s+obj\b', data):
        num = int(m.group(1))
        start = m.end()
        end = data.find(b'endobj', start)
        if end == -1:
            continue
        objs[num] = data[start:end]
    return objs


def _page_order(objs):
    out = []

    def visit(n):
        b = objs.get(n, b'')
        if re.search(rb'/Type\s*/Pages\b', b):
            m = re.search(rb'/Kids\s*\[(.*?)\]', b, re.S)
            if m:
                for kid in re.findall(rb'(\d+)\s+0\s+R', m.group(1)):
                    visit(int(kid))
        else:
            out.append(n)

    for n, b in objs.items():
        if re.search(rb'/Type\s*/Pages\b', b) and b'/Parent' not in b:
            visit(n)
            break
    return out


def _stream_bytes(objs, num):
    b = objs.get(num, b'')
    m = re.search(rb'stream\r?\n(.*?)\r?\nendstream', b, re.S)
    if not m:
        return b''
    s = m.group(1)
    if b'/FlateDecode' in b:
        try:
            return zlib.decompress(s)
        except Exception:
            return b''
    return s


def _unescape_pdf(s):
    out = bytearray()
    i = 0
    mp = {ord('n'): 10, ord('r'): 13, ord('t'): 9, ord('b'): 8, ord('f'): 12,
          ord('('): 40, ord(')'): 41, ord('\\'): 92}
    while i < len(s):
        c = s[i]
        if c == 0x5c and i + 1 < len(s):
            nx = s[i + 1]
            if nx in mp:
                out.append(mp[nx])
                i += 2
                continue
            if 48 <= nx <= 55:
                j = i + 1
                o = ''
                while j < len(s) and len(o) < 3 and 48 <= s[j] <= 55:
                    o += chr(s[j])
                    j += 1
                out.append(int(o, 8))
                i = j
                continue
            if nx in (10, 13):
                i += 2
                if nx == 13 and i < len(s) and s[i] == 10:
                    i += 1
                continue
        out.append(c)
        i += 1
    return bytes(out)


def _decode_pdf_string(raw):
    if raw.startswith(b'\xfe\xff'):
        return raw[2:].decode('utf-16-be', errors='replace')
    try:
        return raw.decode('utf-8')
    except Exception:
        return raw.decode('latin1', errors='replace')


def _parse_tounicode(stream):
    txt = stream.decode('latin1', errors='ignore')
    width = 1
    m = re.search(r'begincodespacerange\s*<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>', txt)
    if m:
        width = max(1, len(m.group(1)) // 2)
    cmap = {}
    for m in re.finditer(r'beginbfchar(.*?)endbfchar', txt, re.S):
        for src, dst in re.findall(r'<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>', m.group(1)):
            try:
                u = bytes.fromhex(dst).decode('utf-16-be', errors='replace')
            except Exception:
                u = ''
            cmap[int(src, 16)] = u
    for m in re.finditer(r'beginbfrange(.*?)endbfrange', txt, re.S):
        block = m.group(1)
        for lo, hi, dst in re.findall(
                r'<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>', block):
            lo_i, hi_i = int(lo, 16), int(hi, 16)
            base = int(dst, 16)
            dlen = max(1, len(dst) // 2)
            for i in range(lo_i, hi_i + 1):
                val = base + (i - lo_i)
                try:
                    u = val.to_bytes(dlen, 'big').decode('utf-16-be', errors='replace')
                except Exception:
                    u = ''
                cmap[i] = u
        for lo, hi, arr in re.findall(
                r'<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*\[(.*?)\]', block, re.S):
            lo_i, hi_i = int(lo, 16), int(hi, 16)
            vals = re.findall(r'<([0-9A-Fa-f]+)>', arr)
            for idx, i in enumerate(range(lo_i, hi_i + 1)):
                if idx < len(vals):
                    try:
                        u = bytes.fromhex(vals[idx]).decode('utf-16-be', errors='replace')
                    except Exception:
                        u = ''
                    cmap[i] = u
    return cmap, width


def _get_fonts(objs, page_body):
    fonts = {}
    m = re.search(rb'/Font\s*<<(.*?)>>', page_body, re.S)
    if m:
        for name, num in re.findall(rb'/(\w+)\s+(\d+)\s+0\s+R', m.group(1)):
            fn = name.decode()
            fb = objs.get(int(num), b'')
            mt = re.search(rb'/ToUnicode\s+(\d+)\s+0\s+R', fb)
            if mt:
                cmap, width = _parse_tounicode(_stream_bytes(objs, int(mt.group(1))))
                fonts[fn] = (cmap, width)
            else:
                fonts[fn] = ({}, 1)
    return fonts


def _tokenize(content):
    i, n, toks = 0, len(content), []
    while i < n:
        c = content[i:i + 1]
        if c in b' \t\r\n\0':
            i += 1
            continue
        if c == b'%':
            j = content.find(b'\n', i)
            i = n if j < 0 else j + 1
            continue
        if c == b'(':
            j, depth, buf = i + 1, 1, bytearray()
            while j < n and depth > 0:
                ch = content[j]
                if ch == 0x5c:
                    buf.append(ch)
                    if j + 1 < n:
                        buf.append(content[j + 1])
                        j += 2
                    continue
                if ch == 0x28:
                    depth += 1
                elif ch == 0x29:
                    depth -= 1
                    if depth == 0:
                        j += 1
                        break
                buf.append(ch)
                j += 1
            toks.append(('str', bytes(buf)))
            i = j
            continue
        if c == b'<':
            if content[i:i + 2] == b'<<':
                toks.append(('op', '<<'))
                i += 2
                continue
            j = content.find(b'>', i)
            if j < 0:
                break
            toks.append(('hex', content[i + 1:j]))
            i = j + 1
            continue
        if c == b'>' and content[i:i + 2] == b'>>':
            toks.append(('op', '>>'))
            i += 2
            continue
        if c in b'[]':
            toks.append(('op', c.decode()))
            i += 1
            continue
        if c in b'{}/':
            j = i + 1
            while j < n and content[j:j + 1] not in b' \t\r\n\0/<>[]()%':
                j += 1
            toks.append(('name' if c == b'/' else 'op', content[i:j].decode('latin1')))
            i = j
            continue
        j = i
        while j < n and content[j:j + 1] not in b' \t\r\n\0/<>[]()%':
            j += 1
        word = content[i:j].decode('latin1')
        i = j
        if re.fullmatch(r'[-+]?(?:\d+\.?\d*|\.\d+)', word):
            toks.append(('num', word))
        else:
            toks.append(('op', word))
    return toks


def _decode_hex(texthex, font):
    cmap, width = font
    b = bytes.fromhex(re.sub(r'\s+', '', texthex))
    out = []
    for i in range(0, len(b), width):
        code = int.from_bytes(b[i:i + width], 'big')
        out.append(cmap.get(code, ''))
    return ''.join(out)


def _extract_page(content, fonts):
    toks = _tokenize(content)
    out = []
    mc_stack = []
    font = ({}, 1)
    pending = []
    i = 0
    while i < len(toks):
        typ, val = toks[i]
        if typ == 'name' and val == '/ActualText':
            if i + 1 < len(toks):
                t2, v2 = toks[i + 1]
                if t2 == 'hex':
                    try:
                        s = _decode_pdf_string(bytes.fromhex(re.sub(rb'\s+', b'', v2).decode()))
                    except Exception:
                        s = ''
                elif t2 == 'str':
                    s = _decode_pdf_string(_unescape_pdf(v2))
                else:
                    s = ''
                pending.append(s)
                i += 2
                continue
        if typ == 'op':
            op = val
            if op == 'Tf':
                for t, v in reversed(toks[max(0, i - 4):i]):
                    if t == 'name':
                        font = fonts.get(v[1:], ({}, 1))
                        break
            elif op == 'BDC':
                act = pending[0] if pending else None
                if act is not None:
                    out.append(act)
                    mc_stack.append(True)
                else:
                    mc_stack.append(False)
                pending = []
            elif op == 'EMC':
                if mc_stack:
                    mc_stack.pop()
            elif op == 'BT':
                out.append('\n')
            elif op == 'Tj':
                suppress = any(mc_stack)
                if i >= 1 and not suppress:
                    t2, v2 = toks[i - 1]
                    if t2 == 'hex':
                        out.append(_decode_hex(v2.decode(), font))
                    elif t2 == 'str':
                        out.append(_decode_pdf_string(_unescape_pdf(v2)))
            elif op == 'TJ':
                suppress = any(mc_stack)
                if i >= 1 and toks[i - 1] == ('op', ']'):
                    k, parts = i - 2, []
                    while k >= 0 and toks[k] != ('op', '['):
                        t2, v2 = toks[k]
                        if t2 in ('hex', 'str'):
                            parts.append((t2, v2))
                        k -= 1
                    parts.reverse()
                    if not suppress:
                        for t2, v2 in parts:
                            if t2 == 'hex':
                                out.append(_decode_hex(v2.decode(), font))
                            elif t2 == 'str':
                                out.append(_decode_pdf_string(_unescape_pdf(v2)))
        i += 1
    return ''.join(out)


def extract_pages(path):
    data = open(path, 'rb').read()
    objs = _parse_objs(data)
    order = _page_order(objs)
    pages = []
    for n in order:
        b = objs.get(n, b'')
        refs = []
        mc = re.search(rb'/Contents\s+(\d+)\s+0\s+R', b)
        if mc:
            refs = [int(mc.group(1))]
        else:
            arr = re.search(rb'/Contents\s*\[(.*?)\]', b, re.S)
            if arr:
                refs = [int(x) for x in re.findall(rb'(\d+)\s+0\s+R', arr.group(1))]
        content = b''.join(_stream_bytes(objs, r) for r in refs)
        pages.append(_extract_page(content, _get_fonts(objs, b)))
    return pages


def count_words(text):
    """Word count over the PDF text layer: whitespace tokens with a letter or
    digit, joining a line-wrap hyphen with the word after it."""
    tokens = text.split()
    words = []
    i = 0
    while i < len(tokens):
        t = tokens[i]
        if (t.endswith('-') and len(t) > 1 and any(ch.isalnum() for ch in t)
                and i + 1 < len(tokens) and any(ch.isalnum() for ch in tokens[i + 1])):
            words.append(t + tokens[i + 1])
            i += 2
            continue
        if any(ch.isalnum() for ch in t):
            words.append(t)
        i += 1
    return len(words)


def main():
    if len(sys.argv) != 2:
        sys.exit('usage: pdftext.py FILE.pdf')
    pages = extract_pages(sys.argv[1])
    print(json.dumps({
        'page_count': len(pages),
        'pages': [{'page': i + 1, 'words': count_words(t), 'text': t}
                  for i, t in enumerate(pages)],
    }, ensure_ascii=False))


if __name__ == '__main__':
    main()
