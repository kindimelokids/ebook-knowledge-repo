// Medians per doc from results/timings.csv (every stamp, or one: node summarise.mjs <stamp>), and the per-figure cost.
import { readFileSync } from 'node:fs';
const here = new URL('.', import.meta.url).pathname;
const only = process.argv[2];
const rows = readFileSync(here + 'results/timings.csv', 'utf8').trim().split('\n').slice(1).map((l) => l.split(','))
  .filter((r) => !only || r[0] === only);
const by = {};
for (const r of rows) (by[r[2]] ??= []).push({ s: Number(r[4]), load: Number(r[6]), bytes: Number(r[5]) });
const med = (a) => { const s = [...a].sort((x, y) => x - y); const m = s.length >> 1; return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2; };
const M = {};
console.log('doc | runs | median s | min s | max s | load1 range | PDF bytes');
for (const [d, v] of Object.entries(by)) {
  M[d] = med(v.map((x) => x.s));
  console.log(`${d} | ${v.length} | ${M[d].toFixed(3)} | ${Math.min(...v.map((x) => x.s)).toFixed(3)} | ${Math.max(...v.map((x) => x.s)).toFixed(3)} | ${Math.min(...v.map((x) => x.load))}-${Math.max(...v.map((x) => x.load))} | ${v.at(-1).bytes}`);
}
const per = (d) => (((M[d] - M['book-none']) / 69) * 1000).toFixed(1);
console.log(`per figure in the 69-figure book, (median(book-X) - median(book-none)) / 69: native ${per('book-native')} ms, svg ${per('book-svg')} ms`);
for (const n of ['concave-mirror', 'series-parallel', 'solenoid'])
  console.log(`${n}: one-figure document minus empty document, median: native ${((M[n + '-native'] - M['empty-native']) * 1000).toFixed(0)} ms, svg ${((M[n + '-svg'] - M['empty-native']) * 1000).toFixed(0)} ms`);
