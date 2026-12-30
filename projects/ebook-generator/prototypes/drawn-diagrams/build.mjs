// Writes out/: per sample the facts, the drawing, an SVG, and two Typst documents (native shapes; SVG embedded),
// plus three books of 69 figures (the reviewed reference book's count): native, SVG, and none (text only).
import { readFileSync, writeFileSync, mkdirSync, readdirSync } from 'node:fs';
import { draw } from './diagrams.mjs';
import { toSvg } from './emit-svg.mjs';

const here = new URL('.', import.meta.url).pathname;
const out = here + 'out/';
mkdirSync(out + 'svg', { recursive: true });
export const PRINT = { ink: 'cmyk(0%, 0%, 0%, 100%)', accent: 'cmyk(100%, 45%, 0%, 10%)', muted: 'cmyk(0%, 0%, 0%, 55%)' };
export const SCREEN_HEX = { ink: '#1a1a1a', accent: '#1f5fa8', muted: '#8a8a8a' };
const typDict = (pal) => `(${Object.entries(pal).map(([k, v]) => `${k}: ${v}`).join(', ')})`;
const FONTS = '("New Computer Modern", "Kohinoor Devanagari")';
const head = (page) => `#import "../draw.typ": draw\n#set page(${page})\n#let pal = ${typDict(PRINT)}\n#set text(font: ${FONTS}, lang: "en", fill: pal.ink)\n`;

const summary = {};
for (const f of readdirSync(here + 'data').filter((n) => n.endsWith('.json')).sort()) {
  const name = f.replace(/\.json$/, '');
  const data = JSON.parse(readFileSync(here + 'data/' + f, 'utf8'));
  const r = draw(data);
  summary[name] = r.error ? { error: r.error, fallback: r.fallback } : { facts: r.facts, items: r.drawing.items.length };
  writeFileSync(out + name + '.facts.json', JSON.stringify(r.error ? r : r.facts, null, 2) + '\n');
  if (r.error) continue;
  writeFileSync(out + name + '.drawing.json', JSON.stringify(r.drawing));
  writeFileSync(out + 'svg/' + name + '.svg', toSvg(r.drawing, SCREEN_HEX));
  const page = 'width: auto, height: auto, margin: 4mm';
  writeFileSync(out + name + '-native.typ', head(page) + `#draw(json("${name}.drawing.json"), pal)\n`);
  writeFileSync(out + name + '-svg.typ', head(page) + `#image("svg/${name}.svg", width: ${r.drawing.width}mm)\n`);
}
writeFileSync(here + 'results/facts.json', JSON.stringify(summary, null, 2) + '\n');

// The 69-figure book: the three kinds in turn, parameters varied so no two drawings are equal.
const us = [5, 6, 8, 12, 15, 20, 25, 30, 35, 40, 45, 50];
const book = [];
for (let i = 0; i < 69; i++) {
  const k = i % 3, j = Math.floor(i / 3);
  const d = k === 0 ? { kind: 'mirror-rays', params: { mirror: j % 4 === 3 ? 'convex' : 'concave', focalLengthCm: 10 + (j % 3) * 5, objectDistanceCm: us[j % us.length], objectHeightCm: 2 + (j % 2) } }
    : k === 1 ? { kind: 'circuit-series-parallel', params: { cellVolts: 3 + j, series: [{ label: 'R1', ohms: 1 + (j % 4) }], parallel: Array.from({ length: 2 + (j % 3) }, (_, n) => ({ label: `R${n + 2}`, ohms: 2 + n + (j % 5) })) } }
    : { kind: 'field-lines-solenoid', params: { turns: 6 + (j % 7), lengthToRadius: 3 + (j % 4), currentSeenFromRightEnd: j % 2 ? 'clockwise' : 'anticlockwise' } };
  const r = draw(d);
  if (r.error) throw new Error(`book figure ${i}: ${r.error}`);
  book.push(r.drawing);
  writeFileSync(out + `svg/b${i}.svg`, toSvg(r.drawing, SCREEN_HEX));
}
writeFileSync(out + 'book-drawings.json', JSON.stringify(book));
// Memory a kept drawing takes, as JSON bytes (the bound for a per-job keep, ADR 0014): per sample and over the book.
const bytes = (d) => Buffer.byteLength(JSON.stringify(d));
const rowsB = ['drawing,items,json_bytes'];
for (const f of readdirSync(out).filter((n) => n.endsWith('.drawing.json')).sort()) {
  const d = JSON.parse(readFileSync(out + f, 'utf8'));
  rowsB.push([f.replace('.drawing.json', ''), d.items.length, bytes(d)].join(','));
}
const bb = book.map(bytes);
rowsB.push(['book-69-max', Math.max(...book.map((d) => d.items.length)), Math.max(...bb)].join(','));
rowsB.push(['book-69-total', book.reduce((a, d) => a + d.items.length, 0), bb.reduce((a, x) => a + x, 0)].join(','));
writeFileSync(here + 'results/drawing-bytes.csv', rowsB.join('\n') + '\n');
const bookPage = 'width: 170mm, height: 240mm, margin: 18mm';
const para = '#lorem(160)\n\n';
const body = (fig) => Array.from({ length: 69 }, (_, i) => para + fig(i)).join('\n') + '\n';
writeFileSync(out + 'book-native.typ', head(bookPage) + '#let ds = json("book-drawings.json")\n' + body((i) => `#figure(draw(ds.at(${i}), pal), caption: [Figure ${i + 1}])\n`));
writeFileSync(out + 'book-svg.typ', head(bookPage) + body((i) => `#figure(image("svg/b${i}.svg", width: ${book[i].width}mm), caption: [Figure ${i + 1}])\n`));
writeFileSync(out + 'book-none.typ', head(bookPage) + body(() => ''));
writeFileSync(out + 'empty-native.typ', head('width: auto, height: auto, margin: 4mm') + '#box(width: 120mm, height: 64mm)\n');
console.log(JSON.stringify(Object.fromEntries(Object.entries(summary).map(([k, v]) => [k, v.error ? 'fallback: ' + v.error : `${v.items} items`]))));
