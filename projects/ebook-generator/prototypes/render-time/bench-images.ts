// p4-render-time-remeasured: the pictures of p4-04's bench book (app ab859de prototypes/renderer-bench/images.py), made with
// sharp instead of the bench's Chrome canvas, so no browser is started. Same names and pixel sizes: cover 1890x1417, openers
// o001.. 2067x1240, section pictures s001.. 1394x661; noise so each JPEG is about as large as a photo.
//   node bench-images.ts APP OUT_DIR N_OPENERS N_SECTIONS
import { mkdirSync, writeFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { join } from 'node:path';

const [APP, OUT, openers, sections] = process.argv.slice(2);
const sharp = createRequire(join(APP, 'package.json'))('sharp');
mkdirSync(OUT, { recursive: true });

async function jpeg(w: number, h: number, seed: number): Promise<Buffer> {
  const raw = Buffer.alloc(w * h * 3);
  let s = seed >>> 0;
  for (let i = 0; i < raw.length; i += 3) {
    s = (s * 1664525 + 1013904223) >>> 0;
    const n = (s >>> 24) & 63;
    raw[i] = 90 + n + ((i / 3) % w) / (w / 60);
    raw[i + 1] = 140 + n;
    raw[i + 2] = 160 + (n >> 1);
  }
  return sharp(raw, { raw: { width: w, height: h, channels: 3 } }).jpeg({ quality: 85 }).toBuffer();
}

const jobs: [string, number, number, number][] = [['cover', 1890, 1417, 1]];
for (let i = 1; i <= Number(openers); i++) jobs.push([`o${String(i).padStart(3, '0')}`, 2067, 1240, 100 + i]);
for (let i = 1; i <= Number(sections); i++) jobs.push([`s${String(i).padStart(3, '0')}`, 1394, 661, 1000 + i]);
let bytes = 0;
for (const [id, w, h, seed] of jobs) {
  const b = await jpeg(w, h, seed);
  bytes += b.length;
  writeFileSync(join(OUT, `${id}.jpg`), b);
}
console.log(`${jobs.length} images, ${(bytes / 1e6).toFixed(1)} MB`);
