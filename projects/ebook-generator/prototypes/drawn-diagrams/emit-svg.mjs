// The same drawing as an SVG string (alternative B: SVG made in code, embedded by Typst's image()).
// SVG paints are sRGB: there is no device-CMYK paint for Typst to keep (README §Results, colour).
const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
export function toSvg(d, palette, font = 'New Computer Modern', sizePt = 8) {
  const out = [`<svg xmlns="http://www.w3.org/2000/svg" width="${d.width}mm" height="${d.height}mm" viewBox="0 0 ${d.width} ${d.height}">`];
  const fs = (sizePt * 25.4) / 72; // pt -> mm (viewBox units)
  for (const p of d.items) {
    const c = palette[p.paint ?? 'ink'];
    if (p.t === 'line') out.push(`<polyline fill="none" stroke="${c}" stroke-width="${p.w}" stroke-linecap="round" stroke-linejoin="round"${p.dash ? ' stroke-dasharray="1.5 1"' : ''} points="${p.pts.map((q) => q.join(',')).join(' ')}"/>`);
    else if (p.t === 'poly') out.push(`<polygon fill="${c}" points="${p.pts.map((q) => q.join(',')).join(' ')}"/>`);
    else if (p.t === 'circle') out.push(`<circle cx="${p.c[0]}" cy="${p.c[1]}" r="${p.r}" ${p.fill ? `fill="${c}"` : `fill="none" stroke="${c}" stroke-width="0.3"`}/>`);
    else if (p.t === 'text') {
      const a = p.anchor;
      const ta = a.includes('w') ? 'start' : a.includes('e') ? 'end' : 'middle';
      const db = a.startsWith('n') ? 'hanging' : a.startsWith('s') ? 'auto' : 'central';
      out.push(`<text x="${p.at[0]}" y="${p.at[1]}" font-family="${font}" font-size="${fs.toFixed(3)}" fill="${c}" text-anchor="${ta}" dominant-baseline="${db}">${esc(p.s)}</text>`);
    }
  }
  out.push('</svg>');
  return out.join('\n');
}
