// node --test test.mjs   (no dependencies). Physics and fallbacks of the prototype, checked against textbook results.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { draw, numbersNotInFacts } from './diagrams.mjs';

const load = (n) => JSON.parse(readFileSync(new URL(`data/${n}.json`, import.meta.url), 'utf8'));
const mirror = (u, f = 10, kind = 'concave') => draw({ kind: 'mirror-rays', params: { mirror: kind, focalLengthCm: f, objectDistanceCm: u, objectHeightCm: 2 } }).facts;

test('concave mirror: the six object positions give the textbook image table', () => {
  assert.deepEqual(mirror(30).position, 'between F and C'); // beyond C
  assert.deepEqual(mirror(30).nature, ['real', 'inverted', 'diminished']);
  assert.equal(mirror(30).imageDistanceCm, -15); // 1/v = 1/f - 1/u = -1/10 + 1/30
  assert.equal(mirror(30).magnification, -0.5);
  assert.equal(mirror(20).position, 'at C');
  assert.deepEqual(mirror(20).nature, ['real', 'inverted', 'same size']);
  assert.equal(mirror(15).position, 'beyond C');
  assert.deepEqual(mirror(15).nature, ['real', 'inverted', 'enlarged']);
  assert.equal(mirror(10).position, 'at infinity');
  assert.equal(mirror(6).position, 'behind the mirror');
  assert.deepEqual(mirror(6).nature, ['virtual', 'erect', 'enlarged']);
  assert.equal(mirror(6).imageDistanceCm, 15);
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
