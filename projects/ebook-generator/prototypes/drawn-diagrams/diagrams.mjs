// Drawn diagrams prototype (p4-adr-drawn-diagrams). No dependencies.
// draw(diagram) -> { facts, drawing } | { error }
//   diagram: { kind, params, labels? }  (the data the writer gives; see README §The data)
//   facts:   numbers and words computed from the params (what the judge checks the text against)
//   drawing: { width, height, items } in millimetres, origin top-left, y down. Four engine-neutral primitives:
//            line {pts, w, paint, dash?}, poly {pts, paint} (filled), circle {c, r, paint, fill?}, text {at, s, anchor, paint}
// Paint is a token name (ink, accent, muted); the renderer resolves it to RGB or CMYK (ADR 0003 Decision 4).

const W = 120; // drawing width, mm (a course section's text column is wider; the frame scales it)

const round = (x, d = 2) => Math.round(x * 10 ** d) / 10 ** d;

function arrowHead(from, to, size = 2.2, paint = 'ink') {
  // A filled triangle at `to`, pointing along from->to.
  const dx = to[0] - from[0], dy = to[1] - from[1];
  const L = Math.hypot(dx, dy) || 1;
  const ux = dx / L, uy = dy / L;
  const bx = to[0] - ux * size, by = to[1] - uy * size;
  const px = -uy * size * 0.45, py = ux * size * 0.45;
  return { t: 'poly', pts: [to, [bx + px, by + py], [bx - px, by - py]], paint };
}

function midArrow(a, b, paint = 'ink', at = 0.5) {
  const m = [a[0] + (b[0] - a[0]) * at, a[1] + (b[1] - a[1]) * at];
  const d = [a[0] + (b[0] - a[0]) * (at - 0.01), a[1] + (b[1] - a[1]) * (at - 0.01)];
  return arrowHead(d, m, 2.2, paint);
}

// ---------------------------------------------------------------- concave / convex mirror
// New Cartesian sign convention (NCERT Class 10): pole P at 0, light from the left, distances against it negative.
function mirrorRays(p) {
  const kind = p.mirror ?? 'concave';
  if (!['concave', 'convex'].includes(kind)) return { error: `mirror must be concave or convex, got ${kind}` };
  const fAbs = p.focalLengthCm, uAbs = p.objectDistanceCm, h = p.objectHeightCm ?? 2;
  if (uAbs === 'infinity') {
    if (!(typeof fAbs === 'number' && fAbs > 0 && fAbs <= 500)) return { error: `focalLengthCm must be a number in (0, 500], got ${fAbs}` };
    return mirrorFromInfinity(kind, fAbs, p.labels);
  }
  for (const [k, v] of Object.entries({ focalLengthCm: fAbs, objectDistanceCm: uAbs, objectHeightCm: h }))
    if (!(typeof v === 'number' && v > 0 && v <= 500)) return { error: `${k} must be a number in (0, 500], got ${v}` };
  const f = kind === 'concave' ? -fAbs : fAbs;
  const u = -uAbs;
  const atInfinity = kind === 'concave' && Math.abs(uAbs - fAbs) < 1e-9;
  const v = atInfinity ? Infinity : 1 / (1 / f - 1 / u);
  const m = atInfinity ? Infinity : -v / u;
  const facts = {
    mirror: kind, focalLengthCm: f, objectDistanceCm: u, objectHeightCm: h,
    imageDistanceCm: atInfinity ? 'infinity' : round(v), magnification: atInfinity ? 'infinity' : round(m),
    imageHeightCm: atInfinity ? 'infinity' : round(m * h),
    nature: atInfinity ? ['real', 'inverted', 'highly enlarged'] : [
      v < 0 ? 'real' : 'virtual', m < 0 ? 'inverted' : 'erect',
      Math.abs(Math.abs(m) - 1) < 1e-9 ? 'same size' : Math.abs(m) > 1 ? 'enlarged' : 'diminished'],
    position: atInfinity ? 'at infinity' : v > 0 ? 'behind the mirror' : (() => {
      const a = -v, F = fAbs, C = 2 * fAbs;
      if (Math.abs(a - C) < 1e-9) return 'at C';
      if (a > C) return 'beyond C';
      if (a > F) return 'between F and C';
      return 'between P and F';
    })(),
  };

  // Extent along the axis, in cm (x negative in front of the mirror).
  const xs = [u, 0, -2 * fAbs * (kind === 'concave' ? 1 : -1), f];
  if (!atInfinity && Math.abs(v) < 6 * uAbs) xs.push(v);
  let xmin = Math.min(...xs) * 1.15 - 1, xmax = Math.max(...xs, 0) * 1.15 + 1;
  if (xmax - 0 < 0.08 * (xmax - xmin)) xmax = 0.08 * (xmax - xmin);
  const H = 64; // mm
  const hi = atInfinity ? h : Math.max(h, Math.abs(m * h) <= 4 * h ? Math.abs(m * h) : h);
  const aperture = hi * 1.35;
  const sx = W / (xmax - xmin);
  const sy = (H / 2 - 4) / aperture; // vertical scale may differ: an affine map keeps lines and their crossings
  const X = (x) => (x - xmin) * sx, Y = (y) => H / 2 - y * sy;
  const P = (x, y) => [round(X(x)), round(Y(y))];

  const items = [];
  items.push({ t: 'line', pts: [P(xmin, 0), P(xmax, 0)], w: 0.25, paint: 'muted' }); // principal axis
  // Mirror: an arc of radius R about C, drawn with its true sag in cm.
  const R = 2 * fAbs, sgn = kind === 'concave' ? -1 : 1, arc = [];
  for (let i = 0; i <= 40; i++) {
    const y = -aperture + (2 * aperture * i) / 40;
    const sag = R - Math.sqrt(Math.max(R * R - y * y, 0));
    arc.push(P(sgn * sag, y));
  }
  items.push({ t: 'line', pts: arc, w: 0.7, paint: 'ink' });
  for (let i = 0; i < 40; i += 4) { // hatching behind the reflecting side
    const a = arc[i], dx = kind === 'concave' ? 2 : -2;
    items.push({ t: 'line', pts: [a, [round(a[0] + dx), round(a[1] + 2)]], w: 0.2, paint: 'muted' });
  }
  const foot = p.labels?.objectFoot ?? 'B';
  let footLabel = foot;
  const tick = (x, s) => {
    items.push({ t: 'circle', c: P(x, 0), r: 0.6, paint: 'ink', fill: true });
    if (Math.abs(x - u) < 1e-9) { footLabel = `${foot}, ${s}`; return; } // object stands on F or C: one label
    if (x === 0) items.push({ t: 'text', at: [P(x, 0)[0] + 1.2, P(x, 0)[1] + 1.5], s, anchor: 'nw', paint: 'ink' }); // behind the mirror
    else items.push({ t: 'text', at: [P(x, 0)[0], P(x, 0)[1] + 1.5], s, anchor: 'n', paint: 'ink' });
  };
  tick(0, p.labels?.pole ?? 'P'); tick(f, p.labels?.focus ?? 'F'); tick(2 * f, p.labels?.centre ?? 'C');
  // Object AB: an arrow from the axis.
  items.push({ t: 'line', pts: [P(u, 0), P(u, h)], w: 0.6, paint: 'accent' });
  items.push(arrowHead(P(u, 0), P(u, h), 2.4, 'accent'));
  items.push({ t: 'text', at: [P(u, h)[0], P(u, h)[1] - 1.2], s: p.labels?.objectTop ?? 'A', anchor: 's', paint: 'ink' });
  items.push({ t: 'text', at: [P(u, 0)[0], P(u, 0)[1] + 1.5], s: footLabel, anchor: 'n', paint: 'ink' });

  const sagAt = (y) => sgn * (R - Math.sqrt(Math.max(R * R - y * y, 0)));
  const top = [u, h];
  // Reflected ray from a hit point: toward the real image, or away from the virtual one (dashed back to it).
  const imageTop = atInfinity ? null : [v, m * h];
  const xEdge = xmin;
  const reflect = (hit) => {
    let dir;
    if (atInfinity) dir = [f, -h]; // all reflected rays parallel (object at F)
    else dir = v < 0 ? [imageTop[0] - hit[0], imageTop[1] - hit[1]] : [hit[0] - imageTop[0], hit[1] - imageTop[1]];
    if (dir[0] >= 0) return null;
    const t = (xEdge - hit[0]) / dir[0];
    let end = [hit[0] + dir[0] * t, hit[1] + dir[1] * t];
    const lim = aperture * 1.25; // clip at the frame's top or bottom
    if (Math.abs(end[1]) > lim) { const k = (Math.sign(end[1]) * lim - hit[1]) / dir[1]; end = [hit[0] + dir[0] * k, hit[1] + dir[1] * k]; }
    return end;
  };
  const ray = (hitY) => {
    const hit = [sagAt(hitY), hitY];
    items.push({ t: 'line', pts: [P(...top), P(...hit)], w: 0.35, paint: 'ink' });
    items.push(midArrow(P(...top), P(...hit)));
    const end = reflect(hit);
    if (end) {
      items.push({ t: 'line', pts: [P(...hit), P(...end)], w: 0.35, paint: 'ink' });
      items.push(midArrow(P(...hit), P(...end), 'ink', 0.4));
    }
    if (!atInfinity && v > 0) items.push({ t: 'line', pts: [P(...hit), P(...imageTop)], w: 0.3, paint: 'muted', dash: true });
  };
  ray(h); // parallel to the axis, reflected through (or away from) F
  ray(0); // to the pole, reflected symmetrically
  if (!atInfinity && Math.abs(m * h) <= aperture) ray(m * h); // through (or towards) F, reflected parallel

  if (!atInfinity && Math.abs(m * h) <= aperture * 1.2 && Math.abs(v) < 6 * uAbs) {
    items.push({ t: 'line', pts: [P(v, 0), P(v, m * h)], w: 0.6, paint: 'accent', dash: v > 0 });
    items.push(arrowHead(P(v, 0), P(v, m * h), 2.4, 'accent'));
    const below = m * h < 0;
    items.push({ t: 'text', at: [P(v, m * h)[0], P(v, m * h)[1] + (below ? 1.5 : -1.2)], s: p.labels?.imageTop ?? 'A′', anchor: below ? 'n' : 's', paint: 'ink' });
    items.push({ t: 'text', at: [P(v, 0)[0], P(v, 0)[1] + (below ? -1.2 : 1.5)], s: p.labels?.imageFoot ?? 'B′', anchor: below ? 's' : 'n', paint: 'ink' });
  }
  return { facts, drawing: { width: W, height: H, items } };
}

// An object at infinity on the axis: rays arrive parallel to it and reflect through F (concave) or as if from F (convex).
function mirrorFromInfinity(kind, fAbs, labels) {
  const concave = kind === 'concave', f = concave ? -fAbs : fAbs;
  const facts = { mirror: kind, focalLengthCm: f, objectDistanceCm: 'infinity', imageDistanceCm: f,
    magnification: 0, nature: concave ? ['real', 'inverted', 'highly diminished'] : ['virtual', 'erect', 'highly diminished'],
    position: concave ? 'at F' : 'at F, behind the mirror' };
  const H = 64, aperture = 0.45 * fAbs, R = 2 * fAbs, sgn = concave ? -1 : 1;
  const xmin = -2 * fAbs * 1.3, xmax = concave ? 0.12 * 2.6 * fAbs : fAbs * 1.3;
  const sx = W / (xmax - xmin), sy = (H / 2 - 4) / aperture;
  const P = (x, y) => [round((x - xmin) * sx), round(H / 2 - y * sy)];
  const sagAt = (y) => sgn * (R - Math.sqrt(Math.max(R * R - y * y, 0)));
  const items = [{ t: 'line', pts: [P(xmin, 0), P(xmax, 0)], w: 0.25, paint: 'muted' }];
  const arc = Array.from({ length: 41 }, (_, i) => { const y = -aperture + (2 * aperture * i) / 40; return P(sagAt(y), y); });
  items.push({ t: 'line', pts: arc, w: 0.7, paint: 'ink' });
  for (let i = 0; i < 40; i += 4) items.push({ t: 'line', pts: [arc[i], [round(arc[i][0] + (concave ? 2 : -2)), round(arc[i][1] + 2)]], w: 0.2, paint: 'muted' });
  for (const [x, s] of [[f, labels?.focus ?? 'F'], [2 * f, labels?.centre ?? 'C']]) {
    items.push({ t: 'circle', c: P(x, 0), r: 0.6, paint: 'ink', fill: true });
    items.push({ t: 'text', at: [P(x, 0)[0], P(x, 0)[1] + 1.5], s, anchor: 'n', paint: 'ink' });
  }
  items.push({ t: 'circle', c: P(0, 0), r: 0.6, paint: 'ink', fill: true });
  items.push({ t: 'text', at: [P(0, 0)[0] + 1.2, P(0, 0)[1] + 1.5], s: labels?.pole ?? 'P', anchor: 'nw', paint: 'ink' });
  for (const k of [0.8, 0.45, -0.45, -0.8]) {
    const y = k * aperture, hit = [sagAt(y), y], start = [xmin, y];
    items.push({ t: 'line', pts: [P(...start), P(...hit)], w: 0.35, paint: 'ink' });
    items.push(midArrow(P(...start), P(...hit)));
    const dir = concave ? [f - hit[0], -hit[1]] : [hit[0] - f, hit[1]]; // through F, or away from the F behind
    let t = (xmin - hit[0]) / dir[0];
    const lim = aperture * 1.25;
    if (Math.abs(hit[1] + dir[1] * t) > lim) t = (Math.sign(dir[1]) * lim - hit[1]) / dir[1];
    const end = [hit[0] + dir[0] * t, hit[1] + dir[1] * t];
    items.push({ t: 'line', pts: [P(...hit), P(...end)], w: 0.35, paint: 'ink' });
    items.push(midArrow(P(...hit), P(...end), 'ink', 0.3));
    if (!concave) items.push({ t: 'line', pts: [P(...hit), P(f, 0)], w: 0.3, paint: 'muted', dash: true });
  }
  return { facts, drawing: { width: W, height: H, items } };
}

// ---------------------------------------------------------------- series-parallel circuit
function circuit(p) {
  const V = p.cellVolts, series = p.series ?? [], par = p.parallel ?? [];
  if (!(V > 0 && V <= 1000)) return { error: `cellVolts must be in (0, 1000], got ${V}` };
  if (series.length > 3 || par.length > 4 || series.length + par.length === 0) return { error: 'need 1-3 series and 0-4 parallel resistors' };
  if (par.length === 1) return { error: 'a parallel group needs at least 2 resistors' };
  for (const r of [...series, ...par]) if (!(r.ohms > 0)) return { error: `resistor ${r.label} needs ohms > 0` };
  const Rs = series.reduce((a, r) => a + r.ohms, 0);
  const Rp = par.length ? 1 / par.reduce((a, r) => a + 1 / r.ohms, 0) : 0;
  const Req = Rs + Rp, I = V / Req, Vp = I * Rp;
  const facts = {
    equivalentOhms: round(Req, 3), currentA: round(I, 3), parallelGroupOhms: round(Rp, 3),
    perResistor: [...series.map((r) => ({ label: r.label, ohms: r.ohms, volts: round(I * r.ohms, 3), amps: round(I, 3) })),
      ...par.map((r) => ({ label: r.label, ohms: r.ohms, volts: round(Vp, 3), amps: round(Vp / r.ohms, 3) }))],
  };
  const items = [], ink = 'ink';
  const wire = (pts) => items.push({ t: 'line', pts, w: 0.4, paint: ink });
  const resistor = (x0, y, len, label) => { // zigzag, as NCERT draws it
    const lead = 3, n = 6, zw = len - 2 * lead, pts = [[x0, y], [x0 + lead, y]];
    for (let i = 0; i < n; i++) pts.push([round(x0 + lead + (zw * (i + 0.5)) / n), round(y + (i % 2 ? 2 : -2))]);
    pts.push([x0 + len - lead, y], [x0 + len, y]);
    items.push({ t: 'line', pts, w: 0.4, paint: ink });
    items.push({ t: 'text', at: [x0 + len / 2, y - 3], s: label, anchor: 's', paint: ink });
  };
  const fmt = (x) => String(round(x, 2));
  const left = 8, right = W - 8, topY = 14;
  const H = Math.max(56, topY + par.length * 13 + 26);
  const botY = H - 10;
  const rl = 20;
  // Top rail: series resistors, then the parallel group.
  let x = left + 6;
  wire([[left, botY], [left, topY], [x, topY]]);
  for (const r of series) { resistor(x, topY, rl, `${r.label} = ${fmt(r.ohms)} Ω`); x += rl + 6; wire([[x - 6, topY], [x, topY]]); }
  if (par.length) {
    const gx0 = x, gx1 = x + rl + 12, ys = par.map((_, i) => topY + i * 13);
    wire([[gx0, ys[0]], [gx0, ys[ys.length - 1]]]);
    wire([[gx1, ys[0]], [gx1, ys[ys.length - 1]]]);
    par.forEach((r, i) => { wire([[gx0, ys[i]], [gx0 + 6, ys[i]]]); resistor(gx0 + 6, ys[i], rl, `${r.label} = ${fmt(r.ohms)} Ω`); wire([[gx0 + 6 + rl, ys[i]], [gx1, ys[i]]]); });
    for (const gx of [gx0, gx1]) items.push({ t: 'circle', c: [gx, topY], r: 0.8, paint: ink, fill: true });
    x = gx1;
  }
  wire([[x, topY], [right, topY], [right, botY]]);
  // Bottom rail: ammeter, then the cell (long plate +, short plate -), current leaving + .
  const cx = (left + right) / 2, ax = left + 22;
  wire([[right, botY], [cx + 2, botY]]);
  items.push({ t: 'line', pts: [[cx + 1.5, botY - 5], [cx + 1.5, botY + 5]], w: 0.5, paint: ink }); // + plate (long)
  items.push({ t: 'line', pts: [[cx - 1.5, botY - 2.5], [cx - 1.5, botY + 2.5]], w: 1.1, paint: ink }); // - plate (short, thick)
  items.push({ t: 'text', at: [cx, botY + 6], s: `${fmt(V)} V`, anchor: 'n', paint: ink });
  items.push({ t: 'text', at: [cx + 3.5, botY - 5], s: '+', anchor: 'w', paint: ink });
  wire([[cx - 2, botY], [ax + 3.5, botY]]);
  if (p.ammeter !== false) {
    items.push({ t: 'circle', c: [ax, botY], r: 3.5, paint: ink });
    items.push({ t: 'text', at: [ax, botY], s: 'A', anchor: 'c', paint: ink });
    wire([[ax - 3.5, botY], [left, botY]]);
  } else wire([[ax + 3.5, botY], [left, botY]]);
  // Conventional current: out of the + plate, round the loop (arrow on the right rail, going up).
  items.push(arrowHead([right, botY - 8], [right, botY - 14], 2.4, 'accent'));
  items.push({ t: 'text', at: [right - 2, botY - 11], s: `I = ${fmt(I)} A`, anchor: 'e', paint: 'accent' });
  return { facts, drawing: { width: W, height: H, items } };
}

// ---------------------------------------------------------------- solenoid field lines (Biot-Savart, numerically)
function solenoid(p) {
  const N = p.turns, Lr = p.lengthToRadius ?? 5, sense = p.currentSeenFromRightEnd ?? 'anticlockwise';
  if (!(Number.isInteger(N) && N >= 3 && N <= 20)) return { error: `turns must be an integer 3-20, got ${N}` };
  if (!(Lr >= 1 && Lr <= 10)) return { error: `lengthToRadius must be 1-10, got ${Lr}` };
  if (!['anticlockwise', 'clockwise'].includes(sense)) return { error: `currentSeenFromRightEnd must be anticlockwise or clockwise` };
  const a = 1, L = Lr * a;
  // Current at the top of each loop (y=+a): seen from the right end (+x), anticlockwise means it flows toward +z.
  const Iz = sense === 'anticlockwise' ? 1 : -1;
  const loops = Array.from({ length: N }, (_, k) => -L / 2 + (L * (k + 0.5)) / N);
  const segs = 48;
  // Each loop cut into 48 straight elements, precomputed: midpoint (x, y, z) and length vector (0, dy, dz).
  const S = [];
  for (const xk of loops) for (let i = 0; i < segs; i++) {
    const t0 = (2 * Math.PI * i) / segs, t1 = (2 * Math.PI * (i + 1)) / segs, tm = (t0 + t1) / 2;
    // loop point (xk, a cos t, a sin t); at the top (t=0) the current runs toward +z when Iz = 1
    S.push([xk, a * Math.cos(tm), a * Math.sin(tm), Iz * a * (Math.cos(t1) - Math.cos(t0)), Iz * a * (Math.sin(t1) - Math.sin(t0))]);
  }
  const B = (x, y) => { // Biot-Savart in the z=0 plane, constants dropped (only the direction is drawn)
    let bx = 0, by = 0;
    for (const [sx0, sy0, sz0, dy, dz] of S) {
      const rx = x - sx0, ry = y - sy0, rz = -sz0;
      const r2 = rx * rx + ry * ry + rz * rz, r3 = r2 * Math.sqrt(r2);
      bx += (dy * rz - dz * ry) / r3;
      by += (dz * rx) / r3;
    }
    return [bx, by];
  };
  const box = { x0: -L / 2 - 2.6 * a, x1: L / 2 + 2.6 * a, y0: -2.4 * a, y1: 2.4 * a };
  const inBox = ([x, y]) => x > box.x0 && x < box.x1 && y > box.y0 && y < box.y1;
  const step = 0.04 * a;
  const dirAt = (q, s) => { const b = B(...q); const n = Math.hypot(...b); return [s * b[0] / n, s * b[1] / n]; };
  const trace = (seed, s) => {
    const pts = [seed]; let q = seed;
    for (let i = 0; i < 1200; i++) {
      const k1 = dirAt(q, s), k2 = dirAt([q[0] + k1[0] * step / 2, q[1] + k1[1] * step / 2], s);
      const k3 = dirAt([q[0] + k2[0] * step / 2, q[1] + k2[1] * step / 2], s), k4 = dirAt([q[0] + k3[0] * step, q[1] + k3[1] * step], s);
      q = [q[0] + (step / 6) * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0]), q[1] + (step / 6) * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])];
      pts.push(q);
      if (!inBox(q)) break;
      if (i > 20 && Math.hypot(q[0] - seed[0], q[1] - seed[1]) < step * 0.8) break; // closed
    }
    return pts;
  };
  const b0 = B(0, 0);
  const northEnd = b0[0] > 0 ? 'right' : 'left'; // field inside runs from S to N
  const facts = { turns: N, currentSeenFromRightEnd: sense, northEnd, southEnd: northEnd === 'right' ? 'left' : 'right',
    fieldInsideRunsTowards: northEnd, centreToEndFieldRatio: round(Math.hypot(...b0) / Math.hypot(...B(L / 2, 0)), 3) };

  const H = 62, sx = W / (box.x1 - box.x0), sy = H / (box.y1 - box.y0), s = Math.min(sx, sy);
  const ox = W / 2, oy = H / 2;
  const M = ([x, y]) => [round(ox + x * s), round(oy - y * s)];
  const items = [];
  const seeds = [0.15, 0.4, 0.62, 0.8].flatMap((f) => [f, -f]);
  for (const f of seeds) {
    const fwd = trace([0, f * a], 1), back = trace([0, f * a], -1);
    const pts = [...back.reverse(), ...fwd.slice(1)];
    const thin = pts.filter((_, i) => i % 3 === 0 || i === pts.length - 1).map(M);
    items.push({ t: 'line', pts: thin, w: 0.3, paint: 'ink' });
    const d = dirAt([0, f * a], 1); // arrow inside, along B
    items.push(arrowHead(M([-d[0] * 0.3, f * a - d[1] * 0.3]), M([d[0] * 0.3, f * a + d[1] * 0.3]), 2.2, 'ink'));
    // a second arrow outside, on the return path, one third along the line from its far end
    const out = fwd.find((q) => Math.abs(q[1]) > 1.4 * a && Math.abs(q[0]) < 0.2 * L);
    if (out) { const d2 = dirAt(out, 1); items.push(arrowHead(M([out[0] - d2[0] * 0.3, out[1] - d2[1] * 0.3]), M([out[0] + d2[0] * 0.3, out[1] + d2[1] * 0.3]), 2.2, 'ink')); }
  }
  for (const xk of loops) for (const [y, outOfPage] of [[a, Iz > 0], [-a, Iz < 0]]) {
    items.push({ t: 'circle', c: M([xk, y]), r: 1.3, paint: 'accent' });
    if (outOfPage) items.push({ t: 'circle', c: M([xk, y]), r: 0.35, paint: 'accent', fill: true });
    else { const [cx, cy] = M([xk, y]); items.push({ t: 'line', pts: [[cx - 0.8, cy - 0.8], [cx + 0.8, cy + 0.8]], w: 0.3, paint: 'accent' }, { t: 'line', pts: [[cx - 0.8, cy + 0.8], [cx + 0.8, cy - 0.8]], w: 0.3, paint: 'accent' }); }
  }
  const nx = northEnd === 'right' ? 1 : -1;
  items.push({ t: 'text', at: M([nx * (L / 2 + 0.55 * a), 0.25 * a]), s: p.labels?.north ?? 'N', anchor: 'c', paint: 'accent' });
  items.push({ t: 'text', at: M([-nx * (L / 2 + 0.55 * a), 0.25 * a]), s: p.labels?.south ?? 'S', anchor: 'c', paint: 'accent' });
  return { facts, drawing: { width: W, height: H, items } };
}

const KINDS = { 'mirror-rays': mirrorRays, 'circuit-series-parallel': circuit, 'field-lines-solenoid': solenoid };
export const SUPPORTED_KINDS = Object.keys(KINDS);

export function draw(diagram) {
  const fn = KINDS[diagram?.kind];
  if (!fn) return { error: `unsupported kind: ${diagram?.kind}`, fallback: 'empty-place' };
  const r = fn({ ...diagram.params, labels: diagram.labels });
  return r.error ? { ...r, fallback: 'empty-place' } : r;
}

// The free check (no model): every number with a unit in a caption must be one the diagram's data or facts hold.
// Unit words are per language: in the app the table comes from `languages` (ADR 0014); here, English and Hindi.
// Each word maps to a canonical unit and a factor (0.3 m = 30 cm). Devanagari digits are read as digits.
export const UNITS = {
  en: { cm: ['cm', 1], m: ['cm', 100], 'Ω': ['Ω', 1], ohm: ['Ω', 1], ohms: ['Ω', 1], V: ['V', 1], volt: ['V', 1], volts: ['V', 1], A: ['A', 1], ampere: ['A', 1], amperes: ['A', 1] },
  hi: { 'सेमी': ['cm', 1], 'से.मी.': ['cm', 1], 'सेंटीमीटर': ['cm', 1], 'मी': ['cm', 100], 'मीटर': ['cm', 100], 'Ω': ['Ω', 1], 'ओम': ['Ω', 1],
    'वोल्ट': ['V', 1], 'एम्पियर': ['A', 1], 'ऐम्पियर': ['A', 1], cm: ['cm', 1], V: ['V', 1], A: ['A', 1] },
};
const DEVANAGARI_DIGITS = /[०-९]/g;
const escapeRe = (w) => w.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

export function numbersNotInFacts(text, diagram, facts, units = UNITS.en) {
  const vals = { cm: [], 'Ω': [], V: [], A: [] };
  const p = diagram.params, f = facts;
  if (diagram.kind === 'mirror-rays') {
    for (const x of [p.focalLengthCm, 2 * p.focalLengthCm, p.objectDistanceCm, p.objectHeightCm, f.imageDistanceCm, f.imageHeightCm])
      if (typeof x === 'number') vals.cm.push(Math.abs(x));
  } else if (diagram.kind === 'circuit-series-parallel') {
    vals['Ω'].push(f.equivalentOhms, f.parallelGroupOhms, ...f.perResistor.map((r) => r.ohms));
    vals.V.push(p.cellVolts, ...f.perResistor.map((r) => r.volts));
    vals.A.push(f.currentA, ...f.perResistor.map((r) => r.amps));
  }
  const plain = text.replace(DEVANAGARI_DIGITS, (d) => String(d.charCodeAt(0) - 0x0966));
  const words = Object.keys(units).sort((a, b) => b.length - a.length).map(escapeRe).join('|');
  // a unit word ends at a space, punctuation (the danda included) or the end, never inside a longer word
  const re = new RegExp(`(\\d+(?:\\.\\d+)?)\\s*(${words})(?=$|[\\s.,;:!?)\\u0964])`, 'g');
  const missing = [];
  for (const m of plain.matchAll(re)) {
    const [unit, factor] = units[m[2]];
    const n = Number(m[1]) * factor;
    if (!vals[unit].some((x) => Math.abs(x - n) <= 0.01 * Math.max(1, Math.abs(x)))) missing.push(m[0]);
  }
  return missing;
}
