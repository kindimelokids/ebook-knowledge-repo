"""Counts colour operators (in text-like decoded streams only), colour spaces and embedded fonts in a PDF made by Typst. Standard library only.
Usage: python3 -I check-pdf.py <file.pdf>...   ->  one CSV row per file on stdout."""
import re, sys, zlib

def streams(data):
    for m in re.finditer(rb'stream\r?\n', data):
        start = m.end()
        end = data.find(b'endstream', start)
        raw = data[start:end]
        try:
            yield zlib.decompress(raw)
        except zlib.error:
            yield raw

OPS = [b'k', b'K', b'rg', b'RG', b'g', b'G', b'scn', b'SCN', b'sc', b'SC', b'cs', b'CS']
print('file,pages,cmyk_k_K,rgb_rg_RG,gray_g_G,sc_scn,named_cs_CS,DeviceCMYK,DeviceRGB,ICCBased,icc_rgb_N3,font_files,form_xobjects')
for path in sys.argv[1:]:
    data = open(path, 'rb').read()
    whole = data + b'\n'.join(streams(data))
    c = {op: 0 for op in OPS}
    for s in streams(data):
        if not s or sum(32 <= b < 127 or b in (9, 10, 13) for b in s) < 0.95 * len(s):
            continue  # binary (font program, image): not a content stream
        for tok in re.findall(rb'(?<![A-Za-z/])(k|K|rg|RG|g|G|scn|SCN|sc|SC|cs|CS)(?=[\s\]])', s):
            c[tok] += 1
    pages = len(re.findall(rb'/Type\s*/Page(?!s)', whole))
    row = [path.split('/')[-1], pages, c[b'k'] + c[b'K'], c[b'rg'] + c[b'RG'], c[b'g'] + c[b'G'],
           c[b'sc'] + c[b'SC'] + c[b'scn'] + c[b'SCN'], c[b'cs'] + c[b'CS'],
           len(re.findall(rb'/DeviceCMYK', whole)), len(re.findall(rb'/DeviceRGB', whole)),
           len(re.findall(rb'/ICCBased', whole)), len(re.findall(rb'/N\s*3\b', whole)), len(re.findall(rb'/FontFile[23]?', whole)),
           len(re.findall(rb'/Subtype\s*/Form', whole))]
    print(','.join(str(x) for x in row))
