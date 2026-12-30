// p4-premium-attempt-time-measured: times a whole Premium attempt of a Course book, stage by stage, through `generation`'s attempt.
//
//   DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE= ANTHROPIC_API_KEY= OPENAI_API_KEY= \
//   node attempt-time.ts APP TYPST FONTS OUT CASE...   (OUT: a new folder: rows are appended to what is there)
//
// APP: a copy of ebook-app master (c036cb06, `git archive`) with node_modules; TYPST: the pinned 0.15.1 binary (its sha256 is
// checked here and by the app's `checkEngine`); FONTS: the folder holding the course theme's font files; OUT: where runs.csv
// and events.csv go.
// CASE: NAME[:BIAS[:FAILCHAPTER[:PAGES[:CHAPTERS[:RUNS[:CONCURRENCY]]]]]]
//   BIAS         the fake writer writes BIAS x the words it is asked for (default 1); it drives how many fit renders the attempt needs.
//   FAILCHAPTER  the fake judge fails this chapter (from 0) on its first call, so one check round runs (default none, "-").
//   PAGES, CHAPTERS  the order: pages ordered (default 300) and the outline's chapters (default 45, Premium's cap K).
//   RUNS         how many times to run the case (default 1).
//   CONCURRENCY  `generation`'s concurrency, the parts written and pictures made at once (default "-": none passed, the app's own
//                default; an app before p6-f03-10-attempt-makes-book.m3-parallel-writes ignores it and goes one at a time).
//
// Per-call delays (p6-f03-10-attempt-makes-book.m3-parallel-writes), in ms, each 0 by default: FAKE_OUTLINE_MS, FAKE_WRITE_MS (each
// text call but the outline and the judge's: a first write, a rewrite, and the writer's own retries), FAKE_JUDGE_MS (each judge call
// of a chapter), FAKE_PICTURE_MS (each picture, on top of the placeholder's drawing). The fake adapter waits that long before it
// answers, so the stages' wall times show how the calls overlap. With any delay or a concurrency, rows go to parallel-runs.csv and
// parallel-events.csv (the columns of attempt-runs.csv, then the concurrency, the delays and each stage's wall time); without,
// to attempt-runs.csv and attempt-events.csv as before.
//
// What is real and what is fake. Real: `generation`'s attempt and queue handler (the one a worker runs), `writer` (its prompts,
// schema checks and retries), `ai-text`'s `createAiText` (schema check, metering rows), `images` (its database rows, blob store and
// metering) with its own placeholder adapter, `render` with the pinned Typst (compose, two Typst runs, page count), `validator`'s free
// checks, `createValidator`'s judge call, `library.addVersion` (the file kept), a real Postgres (the app's own test helper), the
// queue's step store. Fake, so no paid call: the text-AI adapter (its answers are made here, below; `fakeJudge` for the judge) and
// the image adapter (`images`' placeholder: it draws a photo-sized JPEG on this machine). Nothing waits for a provider: the fake
// adapters' own time is timed apart (`*_adapter_s`) from the app's code around them.
//
// Each stage is timed by wrapping the dependency `generation` is given (the same ones `src/worker/index.ts` passes), so the app's
// code is not changed. events.csv has one row per call: when it began (seconds from the attempt's start), how long it took, and
// the 1-minute load average at its start. runs.csv has one row per attempt, with `uptime` before and after.
import { spawnSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import { appendFileSync, existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { loadavg, tmpdir } from 'node:os';
import { join } from 'node:path';
import { performance } from 'node:perf_hooks';
import { pathToFileURL } from 'node:url';

const [APP, TYPST, FONTS, OUT, ...CASES] = process.argv.slice(2);
if (!CASES.length) throw new Error('usage: node attempt-time.ts APP TYPST FONTS OUT NAME[:BIAS[:FAILCHAPTER[:PAGES[:CHAPTERS[:RUNS[:CONCURRENCY]]]]]]...');
const msOf = (name: string): number => {
  const v = Number(process.env[name] ?? 0);
  if (!Number.isFinite(v) || v < 0) throw new Error(`${name} must be milliseconds, 0 or more`);
  return v;
};
const DELAYS = { outline: msOf('FAKE_OUTLINE_MS'), write: msOf('FAKE_WRITE_MS'), judge: msOf('FAKE_JUDGE_MS'), picture: msOf('FAKE_PICTURE_MS') };
const wait = (ms: number) => (ms > 0 ? new Promise((resolve) => setTimeout(resolve, ms)) : Promise.resolve());
for (const key of ['DEEPSEEK_API_KEY', 'AI_API_KEY', 'AI_LIVE', 'ANTHROPIC_API_KEY', 'OPENAI_API_KEY']) {
  if (process.env[key]) throw new Error(`${key} must be empty: this run makes no AI call.`);
}
const PINNED = 'a6fb5786e71f6f95d8323b326353770734c1e4624e7c108783ea578723916b46';
const sha = createHash('sha256').update(readFileSync(TYPST)).digest('hex');
if (sha !== PINNED) throw new Error(`${TYPST} is not the pinned Typst 0.15.1: sha256 ${sha}`);

const app = (path: string) => import(pathToFileURL(join(APP, path)).href);
const db = await app('src/modules/db/index.ts');
const blobs = await app('src/modules/blob-store/index.ts');
const library = await app('src/modules/library/index.ts');
const generation = await app('src/modules/generation/index.ts');
const imagesModule = await app('src/modules/images/index.ts');
const renderModule = await app('src/modules/render/index.ts');
const layout = await app('src/modules/layout/index.ts');
const aiText = await app('src/modules/ai-text/index.ts');
const validator = await app('src/modules/validator/index.ts');
const { createWriter } = await app('src/modules/writer/index.ts');
const { countWords } = await app('src/modules/writer/checks.ts');
const { setUpModules } = await app('src/instrumentation.ts');
const { startTestPg } = await app('test/helpers/pg.ts');
const { profileOf, sampleContent } = await app('test/helpers/course-book.ts');

type Json = Record<string, any>;

const uptime = (): string => spawnSync('uptime', { encoding: 'utf8' }).stdout.trim();
const load1 = (): string => loadavg()[0].toFixed(2);
const s3 = (ms: number): string => (ms / 1000).toFixed(3);

// ---- the fake text AI --------------------------------------------------------------------------------------------------------------

const sample = sampleContent('en') as Json;
const sampleChapter = sample.body.chapters[0] as Json;

/**
 * A chapter of `target` words (to within a word or two, when it can be): the schema's English sample chapter, its sections repeated
 * while the next whole one is nearer the target than stopping, then the first paragraph of one more cut to the words still missing.
 */
function chapterOf(title: string, target: number): Json {
  const chapter = structuredClone(sampleChapter);
  delete chapter.openerImage;
  chapter.title = title;
  const own: Json[] = chapter.sections.map((s: Json) => {
    const { figure, ...rest } = s;
    return rest;
  });
  chapter.sections = [];
  let words = countWords(chapter);
  for (let j = 0; ; j++) {
    const section = structuredClone(own[j % own.length]);
    if (j >= own.length) section.heading = `${section.heading} (${Math.floor(j / own.length) + 1})`;
    const w = countWords(section);
    if (chapter.sections.length >= 1 && Math.abs(words + w - target) >= Math.abs(words - target)) {
      // the words still missing, taken from the first paragraph of this section (a heading has words of its own)
      const missing = target - words - countWords(section.heading);
      if (missing >= 5) {
        const text = (section.paragraphs[0] as string).split(/\s+/).filter(Boolean);
        section.paragraphs = [text.slice(0, Math.min(missing, text.length)).join(' ')];
        section.callouts = [];
        chapter.sections.push(section);
      }
      break;
    }
    chapter.sections.push(section);
    words += w;
  }
  return chapter;
}

/** Chapter `i` of `n` is this far from the mean length: a fixed spread of -15% to +15%, so that every chapter does not change page together. */
const spread = (i: number, n: number): number => 1 + 0.3 * (((i * 7) % n) / Math.max(1, n - 1) - 0.5);

type Timer = { text: number; judge: number; image: number; textCalls: number; judgeCalls: number; imageCalls: number };

function fakeText(opts: { bias: number; failChapter: number | null; chapters: number }, timer: Timer) {
  const judge = aiText.fakeJudge({ fail: opts.failChapter === null ? [] : [{ chapter: opts.failChapter, call: 1 }] });
  const titles = Array.from({ length: opts.chapters }, (_, i) => `${sampleChapter.title} ${i + 1}`);
  const answer = (prompt: string, purpose: string): unknown => {
    if (purpose === 'outline') return { title: sample.cover.title, chapters: titles.map((title) => ({ title })) };
    const chapter = /^Write chapter (\d+), titled/m.exec(prompt);
    if (!chapter) return structuredClone(sample.backCover);
    const target = Number(/Write about (\d+) words/.exec(prompt)![1]);
    const i = Number(chapter[1]) - 1;
    return chapterOf(titles[i], Math.max(1, Math.round(target * opts.bias * spread(i, opts.chapters))));
  };
  return async (request: Json) => {
    const t0 = performance.now();
    try {
      await wait(request.purpose === 'judge' ? DELAYS.judge : request.purpose === 'outline' ? DELAYS.outline : DELAYS.write);
      if (request.purpose === 'judge') {
        const r = await judge(request);
        timer.judge += performance.now() - t0;
        timer.judgeCalls++;
        return r;
      }
      const value = answer(request.prompt, request.purpose);
      const raw = JSON.stringify(value);
      timer.text += performance.now() - t0;
      timer.textCalls++;
      return { raw, usage: { input: { cacheHit: 0, cacheMiss: request.prompt.length }, output: 1, reasoning: 0, model: 'fake' } };
    } catch (e) {
      timer.text += performance.now() - t0;
      throw e;
    }
  };
}

// ---- one attempt -------------------------------------------------------------------------------------------------------------------

const header = [
  'case', 'run', 'bias', 'fail_chapter', 'pages_ordered', 'chapters', 'pictures', 'started_utc', 'uptime_before', 'uptime_after',
  'total_s', 'outline_s', 'chapters_first_write_s', 'back_cover_s', 'pictures_s', 'renders', 'render_s', 'render_pages', 'render_sum_s',
  'rewrite_calls', 'rewrite_s', 'free_checks_calls', 'free_checks_s', 'judge_calls', 'judge_s', 'save_and_other_s',
  'text_adapter_s', 'text_adapter_calls', 'judge_adapter_s', 'judge_adapter_calls', 'image_adapter_s', 'image_adapter_calls', 'outcome',
].join(',');
const parallel = Object.values(DELAYS).some((ms) => ms > 0) || CASES.some((c) => !['', '-'].includes(c.split(':')[6] ?? ''));
const parallelHeader = [header, 'concurrency', 'delay_outline_ms', 'delay_write_ms', 'delay_judge_ms', 'delay_picture_ms', 'first_writes_wall_s', 'pictures_wall_s', 'rewrites_wall_s', 'judge_wall_s'].join(',');
const runsCsv = join(OUT, parallel ? 'parallel-runs.csv' : 'attempt-runs.csv');
const eventsCsv = join(OUT, parallel ? 'parallel-events.csv' : 'attempt-events.csv');
mkdirSync(OUT, { recursive: true });
if (!existsSync(runsCsv)) writeFileSync(runsCsv, (parallel ? parallelHeader : header) + '\n');
if (!existsSync(eventsCsv)) writeFileSync(eventsCsv, 'case,run,seq,kind,detail,start_s,dur_s,load1\n');

const q = (v: unknown): string => `"${String(v).replaceAll('"', '""')}"`;

async function once(name: string, run: number, o: { bias: number; failChapter: number | null; pages: number; chapters: number; concurrency: number | null }) {
  const testPg = await startTestPg();
  db.connect(testPg.url);
  const blobDir = mkdtempSync(join(tmpdir(), 'p4-30-blobs-'));
  blobs.connect(blobs.localFolder(blobDir));
  await setUpModules((module: string) => app(`src/modules/${module}`));

  const timer: Timer = { text: 0, judge: 0, image: 0, textCalls: 0, judgeCalls: 0, imageCalls: 0 };
  const events: { kind: string; detail: string; start: number; dur: number; load: string }[] = [];
  let t0 = performance.now();
  const timed = async <T>(kind: string, detail: string, call: () => Promise<T>, after?: (r: T) => string): Promise<T> => {
    const start = performance.now();
    const load = load1();
    let result: T | undefined;
    try {
      result = await call();
      return result;
    } finally {
      events.push({ kind, detail: after && result !== undefined ? after(result) : detail, start: start - t0, dur: performance.now() - start, load });
    }
  };

  const settings = {
    usdToInr: 1,
    routeFor: () => ({ provider: 'local', model: 'local', baseUrl: 'http://localhost.invalid', thinking: false, schemaMode: 'json', price: null, apiKey: 'local-stand-in-key' }),
  };
  const ai = aiText.createAiText({ settings, adapter: fakeText({ bias: o.bias, failChapter: o.failChapter, chapters: o.chapters }, timer) });
  const writer = createWriter({ ai });
  const place = imagesModule.fakeAdapter();
  imagesModule.connect({
    adapter: {
      model: place.model,
      make: async (input: Json) => {
        const start = performance.now();
        try {
          await wait(DELAYS.picture);
          return await place.make(input);
        } finally {
          timer.image += performance.now() - start;
          timer.imageCalls++;
        }
      },
    },
    costMinorPerImage: 0,
  });
  const engine = await renderModule.checkEngine({ binaryPath: TYPST, fontDir: FONTS });
  const renderBook = renderModule.createRender({ engine, inTx: db.inTx });
  const judgeValidator = validator.createValidator({ ai });

  const queues = new Map<string, { handler: (p: Json) => Promise<void> }>();
  const enqueued: Json[] = [];
  const jobs = {
    defineQueue: async (n: string, _o: string, handler: (p: Json) => Promise<void>) => void queues.set(n, { handler }),
    enqueue: async (_n: string, payload: Json) => void enqueued.push(payload),
  };
  const gen = await generation.createGeneration({
    ...(o.concurrency === null ? {} : { concurrency: o.concurrency }),
    now: Date.now,
    jobs,
    writer: {
      outline: (spec: Json) => timed('outline', '', () => writer.outline(spec)),
      writePart: (spec: Json, ref: Json, feedback: Json) =>
        timed(ref.kind === 'back-cover' ? 'back-cover' : 'write', ref.kind === 'back-cover' ? 'back-cover' : `chapter:${ref.chapter}:target=${feedback?.targetWords ?? ''}`, () => writer.writePart(spec, ref, feedback), (w: Json) => `${ref.kind === 'back-cover' ? 'back-cover' : `chapter:${ref.chapter}`}:target=${feedback?.targetWords ?? ''}:words=${w.words}`),
    },
    images: {
      styleGuide: imagesModule.styleGuide,
      make: (guide: Json, request: Json, costRef: Json) => timed('picture', request.placeRef, () => imagesModule.make(guide, request, costRef)),
    },
    layout: { imagePlaces: layout.imagePlaces },
    render: (content: Json, format: string, request: Json) =>
      timed('render', '', () => renderBook(content, format, request), (r: Json) => `pages=${r.pages};overflows=${r.overflows.length}`),
    validator: { judge: (...args: unknown[]) => timed('judge', '', () => judgeValidator.judge(...args)) },
    freeChecks: (...args: Parameters<typeof validator.freeChecks>) =>
      timed('free-checks', '', () => validator.freeChecks(...args), (r: Json) => `passed=${r.passed};failures=${r.failures.length}`),
  });

  const profile = { ...profileOf('en'), pagesOrdered: o.pages, tier: 'premium' };
  const spec = { owner: 'orders', ownerRef: `order-${name}-${run}`, userId: 'user-1', profile, imageCount: 1 + o.chapters, chapterCap: o.chapters, presetId: null, author: 'Asha Rao' };
  const bookId = await library.createBook(spec.userId, profile);
  const now = Date.now();
  const jobId = await gen.start({ ...spec, bookId }, { maxAttempts: 4, lateAt: new Date(now + 30 * 60_000), endAt: new Date(now + 24 * 3_600_000) });
  const entry = enqueued.find((e) => e.jobId === jobId)!;

  const upBefore = uptime();
  const started = new Date().toISOString();
  t0 = performance.now();
  await queues.get('generation.attempts')!.handler(structuredClone(entry));
  const total = performance.now() - t0;
  const upAfter = uptime();
  const status = await gen.status(jobId);

  // ---- the row
  const of = (kind: string) => events.filter((e) => e.kind === kind);
  const sum = (list: { dur: number }[]) => list.reduce((a, e) => a + e.dur, 0);
  const firstRender = events.find((e) => e.kind === 'render')?.start ?? Infinity;
  const writes = of('write');
  const first = writes.filter((e) => e.start < firstRender);
  const later = writes.filter((e) => e.start >= firstRender);
  const renders = of('render');
  const pagesOf = renders.map((r) => /pages=(\d+)/.exec(r.detail)?.[1] ?? '?');
  const accounted = sum(of('outline')) + sum(writes) + sum(of('back-cover')) + sum(of('picture')) + sum(renders) + sum(of('free-checks')) + sum(of('judge'));
  const outcome = status?.state === 'succeeded' ? 'succeeded' : `${status?.state}: ${JSON.stringify(status?.failure ?? '')}`;
  const row = [
    name, run, o.bias, o.failChapter ?? '-', o.pages, o.chapters, enqueuedPictures(status), started, q(upBefore), q(upAfter),
    s3(total), s3(sum(of('outline'))), s3(sum(first)), s3(sum(of('back-cover'))), s3(sum(of('picture'))), renders.length,
    renders.map((r) => s3(r.dur)).join(';'), pagesOf.join(';'), s3(sum(renders)),
    later.length, s3(sum(later)), of('free-checks').length, s3(sum(of('free-checks'))), of('judge').length, s3(sum(of('judge'))), s3(total - accounted),
    s3(timer.text), timer.textCalls, s3(timer.judge), timer.judgeCalls, s3(timer.image), timer.imageCalls, q(outcome),
  ];
  if (parallel) {
    // A stage's wall time: from its first call's start to its last call's end, between two renders, added over the gaps between renders
    const starts = renders.map((r) => r.start);
    const gapOf = (e: { start: number }) => starts.filter((t) => t <= e.start).length;
    const wall = (list: { start: number; dur: number }[]) => {
      const gaps = new Map<number, { from: number; to: number }>();
      for (const e of list) {
        const g = gaps.get(gapOf(e)) ?? { from: Infinity, to: -Infinity };
        gaps.set(gapOf(e), { from: Math.min(g.from, e.start), to: Math.max(g.to, e.start + e.dur) });
      }
      return [...gaps.values()].reduce((a, g) => a + g.to - g.from, 0);
    };
    const firstParts = [...first, ...of('back-cover').filter((e) => e.start < firstRender)];
    const laterParts = [...later, ...of('back-cover').filter((e) => e.start >= firstRender)];
    row.push(o.concurrency ?? '-', DELAYS.outline, DELAYS.write, DELAYS.judge, DELAYS.picture, s3(wall(firstParts)), s3(wall(of('picture'))), s3(wall(laterParts)), s3(wall(of('judge'))));
  }
  appendFileSync(runsCsv, row.join(',') + '\n');
  appendFileSync(
    eventsCsv,
    events
      .sort((a, b) => a.start - b.start)
      .map((e, i) => [name, run, i + 1, e.kind, q(e.detail), s3(e.start), s3(e.dur), e.load].join(','))
      .join('\n') + '\n',
  );
  console.log(`${name} run ${run}: total ${s3(total)} s, ${renders.length} renders (${pagesOf.join(',')} pages), ${outcome}; ${upAfter}`);

  imagesModule.close();
  blobs.close();
  await db.close();
  await testPg.stop();
  rmSync(blobDir, { recursive: true, force: true });
}

const enqueuedPictures = (status: Json | null): string => String(status?.images?.total ?? '?');

for (const spec of CASES) {
  const [name, bias = '1', fail = '-', pages = '300', chapters = '45', runs = '1', concurrency = '-'] = spec.split(':');
  for (let run = 1; run <= Number(runs); run++) {
    const at = concurrency === '-' || concurrency === '' ? null : Number(concurrency);
    await once(name, run, { bias: Number(bias), failChapter: fail === '-' ? null : Number(fail), pages: Number(pages), chapters: Number(chapters), concurrency: at });
  }
}
