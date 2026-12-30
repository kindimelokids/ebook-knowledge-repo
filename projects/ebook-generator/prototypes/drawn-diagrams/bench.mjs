// Times Typst compiles of the samples and the 69-figure books, and the JS geometry, then checks colour in each PDF.
// Usage: TYPST=<path to typst 0.15.1> [FONT_DIR=<folder with Kohinoor.ttc>] [REPEATS=5] node bench.mjs
// Appends to results/timings.csv and results/geometry.csv; rewrites results/colour.csv. No network, no AI.
import { spawnSync } from 'node:child_process';
import { appendFileSync, existsSync, mkdirSync, readFileSync, writeFileSync, statSync } from 'node:fs';
import { loadavg } from 'node:os';
import { draw } from './diagrams.mjs';

const here = new URL('.', import.meta.url).pathname;
const TYPST = process.env.TYPST;
if (!TYPST) { console.error('set TYPST to the typst 0.15.1 binary'); process.exit(2); }
const version = spawnSync(TYPST, ['--version']).stdout.toString().trim();
const R = Number(process.env.REPEATS ?? 5);
const fontArgs = ['--ignore-system-fonts', ...(process.env.FONT_DIR ? ['--font-path', process.env.FONT_DIR] : [])];
const stamp = new Date().toISOString();

const docs = ['empty-native', 'concave-mirror-native', 'concave-mirror-svg', 'series-parallel-native', 'series-parallel-svg',
  'solenoid-native', 'solenoid-svg', 'book-none', 'book-native', 'book-svg'];
const tcsv = here + 'results/timings.csv';
if (!existsSync(tcsv)) writeFileSync(tcsv, 'stamp,typst,doc,run,seconds,pdf_bytes,load1\n');
for (let run = 1; run <= R; run++) for (const d of docs) { // interleaved, so load drift hits every doc alike
  const t0 = process.hrtime.bigint();
  const r = spawnSync(TYPST, ['compile', '--root', here, ...fontArgs, `${here}out/${d}.typ`, `${here}out/${d}.pdf`]);
  const s = Number(process.hrtime.bigint() - t0) / 1e9;
  if (r.status !== 0) { console.error(d, r.stderr.toString()); process.exit(1); }
  appendFileSync(tcsv, [stamp, JSON.stringify(version), d, run, s.toFixed(3), statSync(`${here}out/${d}.pdf`).size, loadavg()[0].toFixed(2)].join(',') + '\n');
}

// Geometry in JS: the time draw() takes per sample (median of 20).
const gcsv = here + 'results/geometry.csv';
if (!existsSync(gcsv)) writeFileSync(gcsv, 'stamp,sample,median_ms,items,load1\n');
for (const n of ['concave-mirror', 'series-parallel', 'solenoid']) {
  const data = JSON.parse(readFileSync(`${here}data/${n}.json`, 'utf8'));
  const ts = [];
  let items = 0;
  for (let i = 0; i < 20; i++) { const t0 = process.hrtime.bigint(); items = draw(data).drawing.items.length; ts.push(Number(process.hrtime.bigint() - t0) / 1e6); }
  ts.sort((a, b) => a - b);
  appendFileSync(gcsv, [stamp, n, ((ts[9] + ts[10]) / 2).toFixed(3), items, loadavg()[0].toFixed(2)].join(',') + '\n');
}

// Colour and fonts in each PDF (the last run's files).
const c = spawnSync('python3', ['-I', `${here}check-pdf.py`, ...docs.map((d) => `${here}out/${d}.pdf`)]);
writeFileSync(here + 'results/colour.csv', c.stdout.toString());
console.log(c.stdout.toString());

// Previews for the README (PNG, 150 ppi) from the same documents.
mkdirSync(here + 'results/png', { recursive: true });
for (const d of ['concave-mirror-native', 'series-parallel-native', 'solenoid-native', 'object-at-focus-native',
  'object-inside-focus-native', 'object-at-infinity-native', 'hindi-labels-native', 'hindi-labels-svg']) {
  const r = spawnSync(TYPST, ['compile', '--root', here, ...fontArgs, '--ppi', '150', `${here}out/${d}.typ`, `${here}results/png/${d}.png`]);
  if (r.status !== 0) { console.error(d, r.stderr.toString()); process.exit(1); }
}
