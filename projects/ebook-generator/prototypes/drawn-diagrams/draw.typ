// Draws one engine-neutral drawing (diagrams.mjs) with Typst's own shapes. Units: mm.
// palette: (ink: <color>, accent: <color>, muted: <color>), cmyk(...) for print, rgb(...) for screen (ADR 0003 D4).
#let mm-pt(q) = (q.at(0) * 1mm, q.at(1) * 1mm)

#let draw(d, palette, font-size: 8pt) = box(width: d.width * 1mm, height: d.height * 1mm, {
  for p in d.items {
    let paint = palette.at(p.at("paint", default: "ink"))
    if p.t == "line" {
      let pts = p.pts.map(mm-pt)
      let st = (paint: paint, thickness: p.w * 1mm, cap: "round", join: "round",
        dash: if p.at("dash", default: false) { "dashed" } else { none })
      place(curve(stroke: st, curve.move(pts.first()), ..pts.slice(1).map(q => curve.line(q))))
    } else if p.t == "poly" {
      place(polygon(fill: paint, stroke: none, ..p.pts.map(mm-pt)))
    } else if p.t == "circle" {
      let filled = p.at("fill", default: false)
      place(dx: (p.c.at(0) - p.r) * 1mm, dy: (p.c.at(1) - p.r) * 1mm,
        circle(radius: p.r * 1mm, fill: if filled { paint } else { none },
          stroke: if filled { none } else { (paint: paint, thickness: 0.3mm) }))
    } else if p.t == "text" {
      // A 40 x 10 mm box aligned so that its anchor sits on the point.
      let (bw, bh) = (40, 10)
      let a = p.anchor
      let ax = if a.contains("w") { 0 } else if a.contains("e") { bw } else { bw / 2 }
      let ay = if a.starts-with("n") { 0 } else if a.starts-with("s") { bh } else { bh / 2 }
      let al = (if a.contains("w") { left } else if a.contains("e") { right } else { center }) + (if a.starts-with("n") { top } else if a.starts-with("s") { bottom } else { horizon })
      place(dx: (p.at.at(0) - ax) * 1mm, dy: (p.at.at(1) - ay) * 1mm,
        box(width: bw * 1mm, height: bh * 1mm, align(al, text(size: font-size, fill: paint, p.s))))
    }
  }
})
