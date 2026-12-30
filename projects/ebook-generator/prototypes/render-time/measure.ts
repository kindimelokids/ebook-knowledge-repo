// p4-render-time-remeasured: times the app's Course render, whole and in its parts, on a read-only copy of ebook-app.
//
//   DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= \
//   node measure.ts APP TYPST FONTS OUT CASE...
//
// APP: a checkout of ebook-app (7c6cd1d) with node_modules; TYPST: the pinned 0.15.1 binary (its sha256 is checked here);
// FONTS: a folder holding the course theme's four font files; OUT: where runs.csv and the work folders go.
// CASE: CHAPTERS:pics|nopics:RUNS[:keep]. A run times, in order: compose, writing the work folder as the adapter writes it,
// `typst compile`, `typst eval` (the overflow query), reading the page count and the marks, the free checks, and then the
// whole port, `render.createRender(...)(content, 'screen', ...)`, once more on its own. The load average is read before and
// after each. `keep` leaves the work folder of the last run for the cause experiments (ablate.sh).
//
// The book is the one test/render.test.ts:1283 `longCourse` builds: the schema's English Course sample, its four chapters in
// turn, each with a title of its own. `pics` gives every picture place (cover, each opener, each section figure) a picture of
// its own: a JPEG at the frame's 300 ppi size, with noise so it is about as large as a photo. `nopics` gives none, as the
// test does: each place is drawn as an empty frame.
import { spawnSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import { appendFileSync, copyFileSync, existsSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { loadavg } from 'node:os';
import { join } from 'node:path';
import { performance } from 'node:perf_hooks';
import { pathToFileURL } from 'node:url';

const [APP, TYPST, FONTS, OUT, ...CASES] = process.argv.slice(2);
if (!CASES.length) throw new Error('usage: node measure.ts APP TYPST FONTS OUT CHAPTERS:pics|nopics:RUNS[:keep]...');
for (const key of ['DEEPSEEK_API_KEY', 'AI_API_KEY', 'ANTHROPIC_API_KEY', 'OPENAI_API_KEY']) {
  if (process.env[key]) throw new Error(`${key} must be empty: this run makes no AI call.`);
}
const PINNED = 'a6fb5786e71f6f95d8323b326353770734c1e4624e7c108783ea578723916b46';
const sha = createHash('sha256').update(readFileSync(TYPST)).digest('hex');
if (sha !== PINNED) throw new Error(`${TYPST} is not the pinned Typst 0.15.1: sha256 ${sha}`);

const app = (path: string) => import(pathToFileURL(join(APP, path)).href);
const sharp = createRequire(join(APP, 'package.json'))('sharp');
const layout = await app('src/modules/layout/index.ts');
const render = await app('src/modules/render/index.ts');
const { pageCount } = await app('src/modules/render/pdf.ts');
const validator = await app('src/modules/validator/index.ts');
const schema = JSON.parse(readFileSync(join(APP, 'src/modules/book-model/book-schema.json'), 'utf8'));
const LIBRARY = join(APP, 'src/modules/render/adapters/typst/book.typ');

type Json = Record<string, any>;

/** test/render.test.ts `longCourse(chapters)`, with each picture place given an asset id of its own. */
function longCourse(chapters: number): Json {
  const content = structuredClone(schema.examples[0].versions[0].content);
  const source = content.body.chapters;
  content.body.chapters = Array.from({ length: chapters }, (_, i) => {
    const c = structuredClone(source[i % source.length]);
    c.title = `${c.title} ${i + 1}`;
    c.openerImage = { ...c.openerImage, asset: `opener-${i + 1}` };
    c.sections.forEach((s: Json, j: number) => s.figure && (s.figure.image = { ...s.figure.image, asset: `figure-${i + 1}-${j + 1}` }));
    return c;
  });
  return content;
}

/** A JPEG of `w` x `h` with noise, seeded by `seed`, about as large as a photo. */
async function picture(w: number, h: number, seed: number): Promise<Uint8Array> {
  const raw = Buffer.alloc(w * h * 3);
  let s = seed >>> 0;
  for (let i = 0; i < raw.length; i += 3) {
    s = (s * 1664525 + 1013904223) >>> 0;
    const n = (s >>> 24) & 63;
    raw[i] = 90 + n + ((i / 3) % w) / (w / 60);
    raw[i + 1] = 140 + n;
    raw[i + 2] = 160 + (n >> 1);
  }
  return new Uint8Array(await sharp(raw, { raw: { width: w, height: h, channels: 3 } }).jpeg({ quality: 85 }).toBuffer());
}

async function picturesFor(content: Json): Promise<Map<string, Uint8Array>> {
  const size = Object.fromEntries(layout.imagePlaces('course', 'screen').map((p: Json) => [p.placeRef, p]));
  const cache = new Map<string, Uint8Array>();
  const one = async (kind: string, seed: number) => {
    const { widthPx, heightPx } = size[kind];
    return picture(widthPx, heightPx, seed);
  };
  const out = new Map<string, Uint8Array>();
  out.set(content.cover.image.asset, await one('cover', 1));
  for (const [i, c] of content.body.chapters.entries()) {
    out.set(c.openerImage.asset, await one('chapter-opener', 100 + i));
    for (const [j, s] of c.sections.entries()) if (s.figure) out.set(s.figure.image.asset, await one('section-figure', 1000 + i * 10 + j));
  }
  cache.clear();
  return out;
}

/** Every image element of the input, in book order (the adapter's `imagesOf`). */
function imagesOf(node: unknown, found: Json[] = []): Json[] {
  if (Array.isArray(node)) node.forEach((item) => imagesOf(item, found));
  else if (node !== null && typeof node === 'object') {
    if ('placeRef' in node && 'bytes' in node) found.push(node as Json);
    else Object.values(node).forEach((value) => imagesOf(value, found));
  }
  return found;
}

/** Writes the work folder exactly as the adapter's `makePdf` does (app 7c6cd1d, adapters/typst/index.ts:139-157). */
function writeWork(dir: string, input: Json): void {
  rmSync(dir, { recursive: true, force: true });
  mkdirSync(join(dir, 'pictures'), { recursive: true });
  const files = new Map<Json, string>();
  for (const [i, image] of imagesOf(input.parts).entries()) {
    if (image.bytes === null) continue;
    const head = Buffer.from(image.bytes.subarray(0, 3));
    const file = `pictures/${i + 1}.${head[0] === 0xff && head[1] === 0xd8 ? 'jpg' : 'png'}`;
    writeFileSync(join(dir, file), image.bytes);
    files.set(image, file);
  }
  const data = JSON.stringify(input, function (this: unknown, key, value) {
    return key === 'bytes' ? undefined : value !== null && typeof value === 'object' && files.has(value) ? { ...value, file: files.get(value) } : value;
  });
  writeFileSync(join(dir, 'input.json'), data);
  copyFileSync(LIBRARY, join(dir, 'book.typ'));
  const { code, dir: direction } = input.language;
  writeFileSync(
    join(dir, 'main.typ'),
    [
      `#set text(lang: ${JSON.stringify(code)})`,
      `#set page(binding: ${direction === 'rtl' ? 'right' : 'left'})`,
      '#import "book.typ": book, title-of',
      '#let input = json("input.json")',
      '#set document(title: title-of(input), date: none)',
      '#book(input)',
      '',
    ].join('\n'),
  );
}

/** One Typst run under /usr/bin/time -l: wall, user and sys seconds, max RSS bytes, and its stdout and stderr. */
export function timed(args: string[], cwd: string) {
  const r = spawnSync('/usr/bin/time', ['-l', TYPST, ...args], { cwd, encoding: 'utf8', maxBuffer: 1 << 28 });
  if (r.status !== 0) throw new Error(`typst ${args[0]} failed: ${r.stderr}`);
  const line = /([\d.]+) real\s+([\d.]+) user\s+([\d.]+) sys/.exec(r.stderr)!;
  const rss = Number(/(\d+)\s+maximum resident set size/.exec(r.stderr)![1]);
  const warnings = r.stderr.split('\n').filter((l) => /warning/.test(l));
  return { real: Number(line[1]), user: Number(line[2]), sys: Number(line[3]), rss, stdout: r.stdout, warnings };
}

const fonts = ['--root', '.', '--ignore-system-fonts', '--font-path', FONTS];
const load = () => loadavg().map((l) => l.toFixed(2)).join(' ');
const csv = join(OUT, 'runs.csv');
mkdirSync(OUT, { recursive: true });
if (!existsSync(csv)) {
  writeFileSync(
    csv,
    'case,chapters,pictures,run,pages,contents_refs,input_json_bytes,pdf_bytes,load_before,compose_s,write_s,compile_real_s,compile_user_s,compile_sys_s,compile_rss_mb,eval_real_s,eval_user_s,eval_sys_s,eval_rss_mb,read_s,free_checks_s,parts_total_s,whole_render_s,load_after,warnings\n',
  );
}

const engine = await render.checkEngine({ binaryPath: TYPST, fontDir: FONTS });
const renderBook = render.createRender({ engine, inTx: () => false, record: async () => {} });

for (const spec of CASES) {
  const [chapterText, pics, runText, keep] = spec.split(':');
  const chapters = Number(chapterText);
  const content = longCourse(chapters);
  const pictures = pics === 'pics' ? await picturesFor(content) : new Map<string, Uint8Array>();
  for (let run = 1; run <= Number(runText); run++) {
    const work = join(OUT, `work-${chapters}-${pics}`);
    const loadBefore = load();
    let t = performance.now();
    const input = layout.compose(content, 'screen', pictures);
    const compose = (performance.now() - t) / 1000;
    t = performance.now();
    writeWork(work, input);
    const write = (performance.now() - t) / 1000;
    const compile = timed(['compile', ...fonts, 'main.typ', 'book.pdf'], work);
    const evaluated = timed(['eval', ...fonts, '--in', 'main.typ', 'query(<overflow>).map(m => m.value)'], work);
    t = performance.now();
    const bytes = new Uint8Array(readFileSync(join(work, 'book.pdf')));
    const pages = pageCount(bytes);
    const overflows = JSON.parse(evaluated.stdout);
    const read = (performance.now() - t) / 1000;
    t = performance.now();
    const report = await validator.freeChecks(content, { screen: pages }, overflows, { createdAt: '2026-12-30T10:00:00+05:30' });
    const checks = (performance.now() - t) / 1000;
    const contentsRefs = (readFileSync(join(work, 'input.json'), 'utf8').match(/"target":/g) ?? []).length;
    const inputBytes = readFileSync(join(work, 'input.json')).length;
    if (!keep || run < Number(runText)) rmSync(work, { recursive: true, force: true });
    t = performance.now();
    const whole = await renderBook(content, 'screen', { costRef: {}, pictures });
    const wholeS = (performance.now() - t) / 1000;
    if (whole.pages !== pages) throw new Error(`the port made ${whole.pages} pages, the parts ${pages}`);
    const parts = compose + write + compile.real + evaluated.real + read + checks;
    const warnings = [...new Set([...compile.warnings, ...evaluated.warnings])].join(' | ').replaceAll(',', ';');
    const row = [spec, chapters, pics, run, pages, contentsRefs, inputBytes, bytes.length, loadBefore, compose.toFixed(3), write.toFixed(3),
      compile.real, compile.user, compile.sys, (compile.rss / 1e6).toFixed(1), evaluated.real, evaluated.user, evaluated.sys,
      (evaluated.rss / 1e6).toFixed(1), read.toFixed(3), checks.toFixed(3), parts.toFixed(2), wholeS.toFixed(2), load(),
      `${report.passed ? 'checks-pass' : `checks-fail:${report.failures.map((f: Json) => f.check).join('/')}`} ${warnings}`];
    appendFileSync(csv, row.join(',') + '\n');
    console.log(row.join(','));
  }
}
