// node --test test.mjs   (no dependencies). Physics and fallbacks of the prototype, checked against textbook results.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { draw, numbersNotInFacts, UNITS } from './diagrams.mjs';

const load = (n) => JSON.parse(readFileSync(new URL(`data/${n}.json`, import.meta.url), 'utf8'));
const mirror = (u, f = 10, kind = 'concave') => draw({ kind: 'mirror-rays', params: { mirror: kind, focalLengthCm: f, objectDistanceCm: u, objectHeightCm: 2 } }).facts;

test('concave mirror: the six object positions give the textbook image table (NCERT Class 10, Table 9.1)', () => {
  // 1. at infinity: image at F, real, inverted, highly diminished (point-sized)
  assert.equal(mirror('infinity').position, 'at F');
  assert.deepEqual(mirror('infinity').nature, ['real', 'inverted', 'highly diminished']);
  assert.equal(mirror('infinity').imageDistanceCm, -10);
  // 2. beyond C (u = 30, f = 10): between F and C, real, inverted, diminished
  assert.equal(mirror(30).position, 'between F and C');
  assert.deepEqual(mirror(30).nature, ['real', 'inverted', 'diminished']);
  assert.equal(mirror(30).imageDistanceCm, -15); // 1/v = 1/f - 1/u = -1/10 + 1/30
  assert.equal(mirror(30).magnification, -0.5);
  // 3. at C: at C, same size
  assert.equal(mirror(20).position, 'at C');
  assert.deepEqual(mirror(20).nature, ['real', 'inverted', 'same size']);
  // 4. between C and F: beyond C, enlarged
  assert.equal(mirror(15).position, 'beyond C');
  assert.deepEqual(mirror(15).nature, ['real', 'inverted', 'enlarged']);
  // 5. at F: at infinity, real, inverted, highly enlarged
  const atF = mirror(10);
  assert.equal(atF.position, 'at infinity');
  assert.deepEqual(atF.nature, ['real', 'inverted', 'highly enlarged']);
  assert.equal(atF.imageDistanceCm, 'infinity');
  assert.equal(atF.magnification, 'infinity');
  assert.equal(atF.imageHeightCm, 'infinity');
  // 6. between P and F: behind the mirror, virtual, erect, enlarged
  assert.equal(mirror(6).position, 'behind the mirror');
  assert.deepEqual(mirror(6).nature, ['virtual', 'erect', 'enlarged']);
  assert.equal(mirror(6).imageDistanceCm, 15);
});

// The drawn rays: [incident, reflected] pairs are the 0.35 mm ink lines, in drawing order.
const rays = (drawing) => drawing.items.filter((i) => i.t === 'line' && i.w === 0.35 && i.paint === 'ink');
const pointOf = (drawing, label) => { const t = drawing.items.find((i) => i.t === 'text' && i.s === label); return [t.at[0], t.at[1] - 1.5]; };
const slope = (l) => (l.pts.at(-1)[1] - l.pts[0][1]) / (l.pts.at(-1)[0] - l.pts[0][0]);
const offLine = (l, q) => { // distance (mm) of q from the infinite line through l's ends
  const [a, b] = [l.pts[0], l.pts.at(-1)];
  return Math.abs((b[0] - a[0]) * (a[1] - q[1]) - (a[0] - q[0]) * (b[1] - a[1])) / Math.hypot(b[0] - a[0], b[1] - a[1]);
};
const drawMirror = (u) => draw({ kind: 'mirror-rays', params: { mirror: 'concave', focalLengthCm: 10, objectDistanceCm: u, objectHeightCm: 2 } }).drawing;

test('object at F, drawn: the reflected rays leave parallel and no image is drawn', () => {
  const d = drawMirror(10);
  const reflected = rays(d).filter((_, i) => i % 2 === 1);
  assert.ok(reflected.length >= 2);
  for (const l of reflected) assert.ok(Math.abs(slope(l) - slope(reflected[0])) < 0.01, `slopes ${slope(l)} vs ${slope(reflected[0])}`);
  assert.equal(d.items.some((i) => i.t === 'text' && i.s === 'A′'), false);
});

test('object at infinity, drawn: rays come in parallel to the axis and all reflect through F', () => {
  const d = drawMirror('infinity');
  const all = rays(d), incident = all.filter((_, i) => i % 2 === 0), reflected = all.filter((_, i) => i % 2 === 1);
  assert.ok(reflected.length >= 3);
  for (const l of incident) assert.ok(Math.abs(slope(l)) < 1e-9);
  const F = pointOf(d, 'F');
  for (const l of reflected) assert.ok(offLine(l, F) < 0.1, `reflected ray misses F by ${offLine(l, F)} mm`);
  assert.equal(d.items.some((i) => i.t === 'text' && i.s === 'A'), false); // no object drawn
});

test('convex mirror: always virtual, erect, diminished, behind the mirror', () => {
  for (const u of [5, 10, 30, 100]) {
    const f = mirror(u, 10, 'convex');
    assert.deepEqual(f.nature, ['virtual', 'erect', 'diminished']);
    assert.equal(f.position, 'behind the mirror');
  }
});

test('series-parallel circuit: 2 + (6 || 3) = 4 ohm at 6 V gives 1.5 A, 0.5 A and 1 A', () => {
  const f = draw(load('series-parallel')).facts;
  assert.equal(f.equivalentOhms, 4);
  assert.equal(f.currentA, 1.5);
  assert.deepEqual(f.perResistor.map((r) => [r.label, r.volts, r.amps]), [['R1', 3, 1.5], ['R2', 3, 0.5], ['R3', 3, 1]]);
});

test('solenoid: the end where the current is seen anticlockwise is north, by Biot-Savart', () => {
  assert.equal(draw(load('solenoid')).facts.northEnd, 'right');
  const cw = draw({ kind: 'field-lines-solenoid', params: { turns: 10, lengthToRadius: 5, currentSeenFromRightEnd: 'clockwise' } });
  assert.equal(cw.facts.northEnd, 'left');
  const r = draw(load('solenoid')).facts.centreToEndFieldRatio; // ideal long solenoid: 2
  assert.ok(r > 1.7 && r < 2.1, `centre/end field ratio ${r}`);
});

test('an unsupported kind or impossible data falls back to the empty place', () => {
  assert.deepEqual(draw(load('unsupported')), { error: 'unsupported kind: prism-dispersion', fallback: 'empty-place' });
  const bad = draw({ kind: 'circuit-series-parallel', params: { cellVolts: 6, parallel: [{ label: 'R1', ohms: 2 }] } });
  assert.equal(bad.fallback, 'empty-place');
  assert.equal(draw({ kind: 'mirror-rays', params: { focalLengthCm: -3, objectDistanceCm: 5 } }).fallback, 'empty-place');
});

test('free caption check: numbers with units must be in the data or the facts', () => {
  const d = load('concave-mirror'), r = draw(d);
  assert.deepEqual(numbersNotInFacts('An object 30 cm from a concave mirror of focal length 10 cm forms an image 15 cm in front of it.', d, r.facts), []);
  assert.deepEqual(numbersNotInFacts('The image forms 25 cm in front of the mirror.', d, r.facts), ['25 cm']);
  const c = load('series-parallel'), rc = draw(c);
  assert.deepEqual(numbersNotInFacts('The 6 V cell drives 1.5 A through 4 Ω; R3 carries 1 A.', c, rc.facts), []);
  assert.deepEqual(numbersNotInFacts('The cell drives 2 A.', c, rc.facts), ['2 A']);
});

test('free caption check in Hindi: unit words and Devanagari digits from the language table', () => {
  const d = load('concave-mirror'), f = draw(d).facts;
  assert.deepEqual(numbersNotInFacts('प्रतिबिंब 25 सेमी पर बनता है।', d, f, UNITS.hi), ['25 सेमी']);
  assert.deepEqual(numbersNotInFacts('प्रतिबिंब दर्पण के सामने 15 सेमी पर बनता है।', d, f, UNITS.hi), []);
  assert.deepEqual(numbersNotInFacts('फोकस दूरी १० सेमी है।', d, f, UNITS.hi), []);
  assert.deepEqual(numbersNotInFacts('वस्तु 0.3 मी दूर है।', d, f, UNITS.hi), []); // 0.3 m = 30 cm
  const c = load('series-parallel'), fc = draw(c).facts;
  assert.deepEqual(numbersNotInFacts('6 वोल्ट का सेल 4 ओम में 1.5 एम्पियर धारा भेजता है।', c, fc, UNITS.hi), []);
  assert.deepEqual(numbersNotInFacts('धारा 2 एम्पियर है।', c, fc, UNITS.hi), ['2 एम्पियर']);
});
