// ============================================================================
//  DEXTROAMPHETAMINE — explainer poster, companion to the monthly calendar
//  Font: Space Mono (Regular + Bold)          Page: A3, landscape
//  Structures: drawn from SMILES with the typed-smiles package
//  Compile:  typst compile dextroamphetamine-poster.typ    (needs Typst 0.15+)
// ============================================================================

#import "@preview/typed-smiles:0.14.0": smiles

// ============================================================================
//  PALETTE — red, orange and brown lead; blue for transporters, receptors, patch
// ============================================================================
#let brown-dk  = rgb("#4a2a1a")   // title, structures
#let brown     = rgb("#6b3a22")   // panel bars
#let brown-lt  = rgb("#efe4da")
#let red       = rgb("#a3271f")
#let red-lt    = rgb("#f5e1dd")
#let orange    = rgb("#d9731f")
#let orange-lt = rgb("#f9e3cf")
#let blue      = rgb("#2c4f7f")
#let blue-hi   = rgb("#2338b5")
#let blue-lt   = rgb("#e4e9f4")
#let ink       = rgb("#2e2622")
#let body-ink  = rgb("#4f4640")
#let muted     = rgb("#a39689")
#let grid-line = rgb("#dcd1c6")
#let dot       = rgb("#e0d6cc")
#let warm-bg   = rgb("#fbf7f3")

#let dots = tiling(size: (10pt, 10pt))[
  #place(dx: 5pt, dy: 5pt, circle(radius: 0.4pt, fill: dot))
]

// ============================================================================
//  PAGE SETUP (no page numbers)
// ============================================================================
#set page(paper: "a3", flipped: true, margin: (x: 12mm, top: 11mm, bottom: 10mm), numbering: none)
#set text(font: "Space Mono", size: 7.6pt, fill: ink)
#set par(leading: 0.45em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.14em) = text(tracking: amount, s)
#let P(x, y) = (x * 1mm, y * 1mm)

// ---- drawing helpers (all coordinates in mm, relative to the drawing box) ----
#let arrow(x1, y1, x2, y2, color: ink, w: 0.7pt, head: 1.6, dash: none) = {
  let ang = calc.atan2(x2 - x1, y2 - y1)
  let (c, s) = (calc.cos(ang), calc.sin(ang))
  let bx = x2 - head * c
  let by = y2 - head * s
  place(line(start: P(x1, y1), end: P(bx, by), stroke: (paint: color, thickness: w, dash: dash)))
  place(polygon(fill: color, stroke: none,
    P(x2, y2),
    P(bx + head * 0.55 * s, by - head * 0.55 * c),
    P(bx - head * 0.55 * s, by + head * 0.55 * c)))
}
#let at(x, y, body) = place(dx: x * 1mm, dy: y * 1mm, body)
#let lbl(x, y, body, size: 5.6pt, fill: body-ink, weight: "regular") = at(x, y, text(size: size, fill: fill, weight: weight, body))
#let blob(x, y, r, fill, stroke: none) = place(dx: (x - r) * 1mm, dy: (y - r) * 1mm, circle(radius: r * 1mm, fill: fill, stroke: stroke))
#let drug(x, y, s: 1.5) = place(polygon(fill: brown, stroke: none,
  P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y)))
#let step(x, y, n, color: brown) = {
  blob(x, y, 2.1, color)
  place(dx: (x - 2.1) * 1mm, dy: (y - 2.1) * 1mm, box(width: 4.2mm, height: 4.2mm,
    align(center + horizon, text(size: 5.8pt, weight: "bold", fill: white, str(n)))))
}

// ---- panel ----------------------------------------------------------------
#let panel(n, title, body, bar: brown, inset: 4mm) = grid(
  columns: 1fr,
  rows: (6.2mm, 1fr),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + grid-line },
  fill: (x, y) => if y == 0 { bar } else { white },
  inset: 0pt,
  block(width: 100%, height: 100%, inset: (x: 3mm), align(horizon, {
    text(size: 6.4pt, fill: white.transparentize(35%), pad2(n))
    h(2.5mm)
    text(size: 7.4pt, weight: "bold", fill: white, spaced(amount: 0.16em, upper(title)))
  })),
  block(width: 100%, height: 100%, inset: inset, {
    place(top + left, dx: -inset, dy: -inset,
      rect(width: 100% + 2 * inset, height: 100% + 2 * inset, fill: dots, stroke: none))
    body
  }),
)

#let kicker(s, color: brown) = block(spacing: 0pt, below: 1.6mm,
  text(size: 6pt, weight: "bold", fill: color, spaced(amount: 0.16em, s)))

#let tag(bar, bg, content, width: 100%) = block(
  width: width, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.2pt + bar), inset: (left: 5pt, right: 4pt, y: 2.6pt), content)

#let fact(k, v) = grid(columns: (24mm, 1fr), column-gutter: 2mm,
  text(size: 6pt, weight: "bold", fill: brown, spaced(amount: 0.12em, k)), text(fill: body-ink, v))

// ============================================================================
//  HEADER
// ============================================================================
#let legend-dot(c, t) = box({ box(baseline: 0.3pt, circle(radius: 2.2pt, fill: c)); h(4pt); t })
#let header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 8pt, fill: muted, spaced(amount: 0.2em,
        "C9H13N  //  135.21 G/MOL  //  (2S)-1-PHENYLPROPAN-2-AMINE  //  CNS STIMULANT"))
      v(-2pt)
      text(size: 40pt, weight: "bold", fill: brown-dk, "Dextroamphetamine")
      h(14pt)
      text(size: 40pt, fill: red, "Explained")
    },
    box(inset: (bottom: 8pt), text(size: 8pt, fill: muted, {
      legend-dot(orange, [Dopamine]); h(12pt)
      legend-dot(red, [Norepinephrine]); h(12pt)
      box({ box(baseline: 0.6pt, polygon(fill: brown, (3pt, 0pt), (6pt, 3pt), (3pt, 6pt), (0pt, 3pt))); h(4pt); [d-Amphetamine] }); h(12pt)
      box({ box(baseline: 0.6pt, rect(width: 6pt, height: 6pt, radius: 1pt, fill: blue)); h(4pt); [Transporters & receptors] })
    })),
  )
  v(5pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.7pt + brown))
    place(top + left, dy: 0.35pt, rect(width: 22%, height: 3pt, fill: orange))
  })
}

// ============================================================================
//  01 · THE MOLECULE
// ============================================================================
#let fit(content, w, h) = context {
  let m = measure(content)
  let f = calc.min(w / m.width, h / m.height, 1.0)
  box(width: w, height: h, align(center + horizon, scale(f * 100%, reflow: true, content)))
}
#let mol(s, ..args) = smiles(s, style: "acs", fg: brown-dk, font: "Space Mono",
  undepicted-stereo: "omit", ..args)

#let molecule-panel = panel(1, "The molecule", {
  // big structure
  block(width: 100%, fill: white, stroke: 0.5pt + grid-line, inset: 3mm, radius: 1.5pt, {
    layout(size => fit(mol("C[C@H](N)Cc1ccccc1", scale: 1.6), size.width, 27mm))
    align(center, text(size: 5.8pt, fill: muted, "SMILES  C[C@H](N)Cc1ccccc1"))
  })
  v(3mm)
  fact("FORMULA", "C9H13N")
  v(1.2mm)
  fact("MOLAR MASS", "135.21 g/mol")
  v(1.2mm)
  fact("IUPAC NAME", "(2S)-1-phenylpropan-2-amine")
  v(1.2mm)
  fact("FAMILY", "Phenethylamine, α-methylated (shares a backbone with dopamine)")
  v(1.2mm)
  fact("SALT FORM", "Sold as dextroamphetamine sulfate")

  v(4mm)
  kicker("ONE MOLECULE, TWO MIRROR IMAGES")
  // enantiomer mirror diagram
  block(width: 100%, height: 30mm, fill: white, stroke: 0.5pt + grid-line, radius: 1.5pt, {
    grid(columns: (1fr, 1fr), rows: 1fr,
      align(center + horizon, {
        fit(mol("C[C@H](N)Cc1ccccc1"), 30mm, 16mm)
        v(1mm)
        text(size: 6pt, weight: "bold", fill: red, "d- / (S)-")
        linebreak()
        text(size: 5.6pt, fill: body-ink, "dextroamphetamine")
      }),
      align(center + horizon, {
        fit(mol("C[C@@H](N)Cc1ccccc1"), 30mm, 16mm)
        v(1mm)
        text(size: 6pt, weight: "bold", fill: blue, "l- / (R)-")
        linebreak()
        text(size: 5.6pt, fill: body-ink, "levoamphetamine")
      }),
    )
    place(center + horizon, line(angle: 90deg, length: 24mm,
      stroke: (paint: muted, thickness: 0.6pt, dash: "dashed")))
    place(center + top, dy: 1.2mm, text(size: 5pt, fill: muted, "MIRROR"))
  })
  v(1.8mm)
  text(fill: body-ink, size: 6.8pt,
    [Racemic amphetamine is a 50 : 50 mix. The *d*-form acts more strongly on dopamine release; the *l*-form leans more toward norepinephrine and peripheral effects.])

  v(4mm)
  kicker("WHY TRANSPORTERS ACCEPT IT")
  block(width: 100%, height: 27mm, fill: white, stroke: 0.5pt + grid-line, radius: 1.5pt, {
    grid(columns: (1fr, auto, 1fr), rows: 1fr, align: center + horizon,
      {
        fit(mol("NCCc1ccc(O)c(O)c1"), 30mm, 15mm)
        v(0.8mm)
        text(size: 5.8pt, weight: "bold", fill: orange, "dopamine")
      },
      text(size: 9pt, fill: muted, "≈"),
      {
        fit(mol("C[C@H](N)Cc1ccccc1"), 30mm, 15mm)
        v(0.8mm)
        text(size: 5.8pt, weight: "bold", fill: brown, "d-amphetamine")
      },
    )
  })
  v(1.8mm)
  text(fill: body-ink, size: 6.8pt,
    [Both are a benzene ring joined to an amine by a two-carbon chain. The extra methyl group protects amphetamine from being broken down by MAO, so it lasts for hours.])

  v(4mm)
  kicker("AT A GLANCE")
  stack(spacing: 1.6mm,
    tag(orange, orange-lt, text(fill: brown-dk, [*Class* · CNS stimulant, amphetamine])),
    tag(orange, orange-lt, text(fill: brown-dk, [*Used for* · ADHD, narcolepsy])),
    tag(red, red-lt, text(fill: red, [*Half-life* · ≈ 10–12 h in adults])),
    tag(red, red-lt, text(fill: red, [*Controlled* · US Schedule II since 1971])),
    tag(blue-hi, blue-lt, text(fill: blue, [*Common effects* · less appetite, trouble sleeping, faster heart rate, higher blood pressure, dry mouth])),
  )
})

// ============================================================================
//  02 · HISTORY — timeline diagram
// ============================================================================
#let events = (
  ("1887", "Lazăr Edeleanu first synthesizes racemic amphetamine in Berlin.", brown),
  ("1929", "Gordon Alles tests it on himself while hunting for an ephedrine substitute.", brown),
  ("1932", "SKF launches the Benzedrine inhaler; Alles patents amphetamine salts.", orange),
  ("1937", "Dexedrine, the pure d-isomer, is launched; Bradley reports stimulants help children focus.", orange),
  ("1952", "Dexedrine Spansule: the first sustained-release capsule, releasing over ~8–10 h.", red),
  ("1971", "US moves amphetamines to Schedule II amid widespread misuse.", red),
  ("2007", "Lisdexamfetamine approved: a prodrug of dextroamphetamine.", blue),
  ("2022", "Xelstrym approved: the first amphetamine skin patch.", blue),
)

#let history-panel = panel(2, "History", inset: 3.5mm, {
  layout(size => {
    let w = size.width / 1mm
    let n = events.len()
    let gap = w / n
    let y0 = 9.0
    box(width: 100%, height: size.height, {
      // spine
      place(dy: y0 * 1mm, line(length: 100%, stroke: 1.2pt + grid-line))
      for (i, e) in events.enumerate() {
        let (yr, txt, c) = e
        let x = gap * i + gap / 2
        // era segment
        place(dx: (gap * i) * 1mm, dy: (y0 - 0.6) * 1mm, rect(width: gap * 1mm, height: 1.2mm, fill: c.transparentize(55%)))
        blob(x, y0, 2.4, white, stroke: 1.4pt + c)
        blob(x, y0, 1.1, c)
        at(gap * i + 1.5, 0, box(width: (gap - 3) * 1mm, align(center,
          text(size: 8.5pt, weight: "bold", fill: c, yr))))
        at(gap * i + 2, y0 + 4.5, box(width: (gap - 4) * 1mm, align(center,
          text(size: 6.5pt, fill: body-ink, txt))))
      }
    })
  })
})

// ============================================================================
//  03 · MECHANISM — synapse diagram
// ============================================================================
#let synapse = box(width: 92mm, height: 76mm, {
  // presynaptic terminal
  place(curve(fill: warm-bg, stroke: 1pt + brown,
    curve.move(P(6, 0)), curve.line(P(6, 30)),
    curve.cubic(P(6, 41), P(13, 43), P(24, 43)), curve.line(P(68, 43)),
    curve.cubic(P(79, 43), P(86, 41), P(86, 30)), curve.line(P(86, 0))))
  lbl(8, 1.5, "PRESYNAPTIC TERMINAL", size: 5.2pt, fill: brown, weight: "bold")
  // vesicles with dopamine
  for (vx, vy) in ((22, 14), (46, 11), (69, 15)) {
    blob(vx, vy, 6.2, white, stroke: 0.8pt + brown)
    for (dx, dy) in ((-2.5, -1.5), (1.5, -2.8), (2.8, 1.2), (-1.2, 2.6), (0.2, 0)) {
      blob(vx + dx, vy + dy, 0.9, orange)
    }
    // VMAT2 pore
    place(dx: (vx + 4.6) * 1mm, dy: (vy + 2.8) * 1mm, rect(width: 2.2mm, height: 3mm, radius: 0.6pt, fill: blue))
  }
  lbl(74.5, 21.5, "VMAT2", size: 5pt, fill: blue, weight: "bold")
  // dopamine leaking into cytosol
  for (x, y) in ((28, 25), (33, 29), (38, 24), (51, 27), (56, 31), (62, 26), (44, 33)) { blob(x, y, 0.9, orange) }
  arrow(26.5, 18.5, 29, 23, color: orange, head: 1.2)
  arrow(51, 16.5, 51.5, 24.5, color: orange, head: 1.2)
  // drug inside
  drug(40, 20); drug(60, 21); drug(32, 36)
  // TAAR1
  place(dx: 71 * 1mm, dy: 29 * 1mm, rect(width: 7mm, height: 4mm, radius: 2pt, fill: blue))
  lbl(71.2, 29.6, "TAAR1", size: 4.8pt, fill: white, weight: "bold")
  arrow(71, 33, 63, 39, color: blue, head: 1.2, dash: "dotted")
  // DAT (uptake) and DAT (efflux) in membrane
  for x in (28, 60) {
    place(dx: (x - 3.2) * 1mm, dy: 39.5 * 1mm, rect(width: 2.4mm, height: 7mm, radius: 1pt, fill: blue))
    place(dx: (x + 0.8) * 1mm, dy: 39.5 * 1mm, rect(width: 2.4mm, height: 7mm, radius: 1pt, fill: blue))
  }
  lbl(17, 46.5, "DAT", size: 5pt, fill: blue, weight: "bold")
  lbl(65, 46.5, "DAT", size: 5pt, fill: blue, weight: "bold")
  arrow(28, 53, 28, 35, color: brown, w: 1pt)       // drug carried in
  drug(28, 55)
  arrow(60, 35, 60, 54, color: orange, w: 1pt)      // dopamine pushed out
  // synaptic cleft dopamine / norepinephrine
  for (x, y) in ((40, 51), (46, 55), (52, 50), (66, 56), (72, 51), (35, 57), (57, 57), (80, 55), (14, 54)) { blob(x, y, 0.9, orange) }
  for (x, y) in ((43, 48), (70, 47.5), (20, 57), (76, 58)) { blob(x, y, 0.9, red) }
  lbl(36, 46, "SYNAPTIC CLEFT", size: 5pt, fill: muted, weight: "bold")
  // postsynaptic neuron
  place(curve(fill: warm-bg, stroke: 1pt + brown,
    curve.move(P(2, 76)), curve.line(P(2, 66)),
    curve.cubic(P(2, 62), P(8, 61), P(16, 61)), curve.line(P(76, 61)),
    curve.cubic(P(84, 61), P(90, 62), P(90, 66)), curve.line(P(90, 76))))
  for x in (18, 38, 54, 72) {
    place(curve(fill: red, stroke: none,
      curve.move(P(x - 2.4, 58.5)), curve.line(P(x - 1.2, 58.5)), curve.line(P(x - 1.2, 61)),
      curve.line(P(x + 1.2, 61)), curve.line(P(x + 1.2, 58.5)), curve.line(P(x + 2.4, 58.5)),
      curve.line(P(x + 2.4, 63.5)), curve.line(P(x - 2.4, 63.5)), curve.close()))
  }
  lbl(4, 71, "POSTSYNAPTIC NEURON · D1/D2 & ADRENERGIC RECEPTORS", size: 5pt, fill: brown, weight: "bold")
  // numbered steps
  step(23, 52, 1)
  step(15, 9, 2)
  step(82, 31, 3)
  step(65, 52, 4)
  step(84, 58, 5)
})

#let mech-step(n, title, txt) = grid(columns: (5.5mm, 1fr), column-gutter: 1.5mm,
  {
    box(width: 4.4mm, height: 4.4mm, radius: 50%, fill: brown,
      align(center + horizon, text(size: 5.8pt, weight: "bold", fill: white, str(n))))
  },
  {
    text(size: 6.8pt, weight: "bold", fill: brown-dk, spaced(amount: 0.08em, title))
    linebreak()
    text(size: 6.9pt, fill: body-ink, txt)
  },
)

#let mechanism-panel = panel(3, "Mechanism of action", {
  grid(columns: (106mm, 1fr), column-gutter: 5mm,
    scale(115%, origin: top + left, reflow: true, synapse),
    stack(spacing: 3.6mm,
      mech-step(1, "UPTAKE", "d-Amphetamine is a substrate of DAT and NET, so the transporters carry it into the nerve terminal."),
      mech-step(2, "VESICLES EMPTY", "Through VMAT2 it enters storage vesicles and collapses their pH gradient, spilling dopamine into the cytosol."),
      mech-step(3, "TAAR1 SIGNAL", "It activates TAAR1 inside the cell, setting off kinase signalling (PKA, PKC) that modifies DAT."),
      mech-step(4, "REVERSE TRANSPORT", "Modified DAT runs backwards, pumping dopamine out instead of in. Reuptake is blocked at the same time."),
      mech-step(5, "MORE SIGNAL", "More dopamine and norepinephrine reach receptors in the prefrontal cortex and striatum: focus, alertness, drive."),
    ),
  )
})

// ============================================================================
//  04 · METABOLISM & ELIMINATION — flow diagram
// ============================================================================
#let node(body, fill: white, stroke: brown, w: 34mm) = box(width: w * 1, inset: (x: 2mm, y: 1.6mm),
  fill: fill, stroke: 0.7pt + stroke, radius: 2pt, align(center, text(size: 6.2pt, fill: brown-dk, body)))

#let metabolism-panel = panel(4, "Metabolism & elimination", {
  box(width: 100%, height: 52mm, {
    at(0, 18, node(fill: orange-lt, stroke: orange, [*d-Amphetamine*]))
    // upper route
    arrow(34, 19, 44, 8, color: brown)
    lbl(33, 9.6, "CYP2D6", size: 5pt, fill: blue, weight: "bold")
    at(45, 3, node(w: 30mm, [4-Hydroxy-\ amphetamine]))
    arrow(60, 13.5, 60, 15.5, color: brown, head: 1.2)
    lbl(62, 13.3, "DBH", size: 5pt, fill: blue, weight: "bold")
    // lower route
    arrow(34, 23, 44, 31, color: brown)
    lbl(30, 29.5, "oxidative\ndeamination", size: 4.8pt, fill: blue, weight: "bold")
    at(45, 28, node(w: 30mm, [Phenylacetone]))
    arrow(60, 34.5, 60, 39.5, color: brown, head: 1.2)
    at(45, 40, node(w: 30mm, [Benzoic acid]))
    arrow(75, 43.2, 79, 43.2, color: brown, head: 1.2)
    at(45, 16, node(w: 30mm, [4-Hydroxy-\ norephedrine]))
    at(79, 38.5, node(w: 17mm, fill: red-lt, stroke: red, [Hippuric\ acid]))
    // unchanged route
    arrow(17, 25, 17, 39, color: red, w: 1pt)
    at(0, 40, node(w: 34mm, fill: red-lt, stroke: red, [Unchanged drug → urine]))
  })
  v(2mm)
  kicker("URINE pH CHANGES HOW FAST IT LEAVES")
  block(width: 100%, height: 6mm, radius: 2pt,
    fill: gradient.linear(red, orange, rgb("#c9a27e"), blue))
  v(1.4mm)
  grid(columns: (1fr, 1fr), column-gutter: 4mm,
    text(size: 6.6pt, fill: red, [*Acidic urine* · drug is ionized and trapped in urine → faster excretion, shorter half-life]),
    align(right, text(size: 6.6pt, fill: blue, [*Alkaline urine* · more is reabsorbed → slower excretion, longer half-life])),
  )
})

// ============================================================================
//  05 · DELIVERY SYSTEMS — capsule, tablet, patch, prodrug
// ============================================================================
#let er-capsule = box(width: 50mm, height: 20mm, {
  // clear body
  place(dx: 2mm, dy: 2mm, rect(width: 30mm, height: 15mm, radius: (left: 7.5mm),
    fill: rgb("#ffffff").transparentize(10%), stroke: 0.7pt + rgb("#c8bcb0")))
  // beads
  let beads = ((7, 6, orange), (10.5, 9.5, white), (6.5, 12.5, orange), (13, 5.2, white), (14, 13, orange),
               (17, 8.5, orange), (20, 12.8, white), (21, 5.5, orange), (24, 9.5, white), (27.5, 6, orange),
               (27, 13, orange), (30.5, 9.5, white), (10, 15.2, white), (18, 15.6, orange), (24.5, 15.4, orange),
               (16.5, 3.8, white))
  for (x, y, c) in beads { blob(x, y, 1.55, c, stroke: 0.4pt + rgb("#c98a52")) }
  // glare
  place(dx: 8mm, dy: 3.6mm, rect(width: 20mm, height: 0.8mm, radius: 0.4mm, fill: white.transparentize(30%)))
  // brown cap
  place(dx: 24mm, dy: 1.5mm, rect(width: 24mm, height: 16mm, radius: (right: 8mm), fill: brown, stroke: 0.7pt + brown-dk))
  place(dx: 26mm, dy: 3mm, rect(width: 18mm, height: 1.2mm, radius: 0.6mm, fill: white.transparentize(75%)))
  place(dx: 24mm, dy: 1.5mm, box(width: 22mm, height: 16mm, align(center + horizon,
    text(size: 5.6pt, weight: "bold", fill: white, tracking: 0.1em, "d-AMP ER"))))
})

#let ir-tablet = box(width: 50mm, height: 20mm, {
  // face view
  blob(10, 10, 8.6, orange, stroke: 0.8pt + rgb("#b65a14"))
  blob(10, 10, 7.2, none, stroke: 0.4pt + rgb("#f0a868"))
  place(line(start: P(3.2, 10), end: P(16.8, 10), stroke: 0.9pt + rgb("#b65a14")))
  place(dx: 3mm, dy: 4mm, box(width: 14mm, height: 5mm, align(center + horizon,
    text(size: 6pt, weight: "bold", fill: rgb("#8a4310"), "IR"))))
  place(dx: 3mm, dy: 11mm, box(width: 14mm, height: 5mm, align(center + horizon,
    text(size: 6pt, weight: "bold", fill: rgb("#8a4310"), "20"))))
  // side view
  place(dx: 25mm, dy: 7.4mm, rect(width: 20mm, height: 5.2mm, radius: 2.6mm, fill: orange, stroke: 0.8pt + rgb("#b65a14")))
  place(dx: 34.7mm, dy: 7.4mm, line(angle: 90deg, length: 1.6mm, stroke: 0.8pt + rgb("#b65a14")))
  lbl(25, 14.5, "side view", size: 4.8pt, fill: muted)
})

#let bead-xsection = box(width: 50mm, height: 17mm, {
  for (i, (coat, lab)) in ((0.0, "uncoated\nfast"), (1.0, "thin coat\nmid-day"), (2.0, "thick coat\nlate")).enumerate() {
    let x = 7 + i * 16.5
    blob(x, 6.5, 3.2 + coat, brown-lt, stroke: 0.6pt + brown)
    blob(x, 6.5, 3.2, orange)
    blob(x, 6.5, 1.4, white, stroke: 0.4pt + rgb("#c98a52"))
    lbl(x - 6, 12, align(center, box(width: 12mm, text(size: 4.8pt, fill: body-ink, lab))))
  }
})

#let patch-diagram = box(width: 46mm, height: 37mm, {
  place(dx: 2mm, dy: 1mm, rect(width: 42mm, height: 3.6mm, radius: (top: 1.5pt), fill: blue))
  lbl(3.5, 1.5, "backing layer", size: 4.8pt, fill: white, weight: "bold")
  place(dx: 2mm, dy: 4.6mm, rect(width: 42mm, height: 9mm, fill: blue-lt, stroke: 0.5pt + blue))
  for x in (6, 11, 16, 21, 26, 31, 36, 41) { drug(x, 7 + calc.rem(x, 2) * 1.4, s: 1) }
  lbl(3.5, 10.2, "drug-in-adhesive layer", size: 4.8pt, fill: blue, weight: "bold")
  // skin
  place(dy: 13.6mm, rect(width: 46mm, height: 5mm, fill: rgb("#f3d9c4")))
  place(dy: 18.6mm, rect(width: 46mm, height: 8mm, fill: rgb("#ecc7aa")))
  place(dy: 26.6mm, rect(width: 46mm, height: 9mm, fill: rgb("#e0b08f")))
  lbl(1, 15, "epidermis", size: 4.8pt, fill: brown)
  lbl(1, 20.5, "dermis", size: 4.8pt, fill: brown)
  for x in (20, 30, 40) { arrow(x, 14, x, 29.5, color: brown, head: 1.2) }
  place(dx: 2mm, dy: 30.5mm, rect(width: 42mm, height: 2.6mm, radius: 1.3mm, fill: red.transparentize(20%)))
  lbl(15, 30.8, "capillaries", size: 4.6pt, fill: white, weight: "bold")
})

#let pill-box(t, f, st, bold: true) = box(fill: f, stroke: 0.6pt + st, radius: 2pt, inset: (x: 1.6mm, y: 1.4mm),
  text(size: 5.6pt, fill: brown-dk, weight: if bold { "bold" } else { "regular" }, t))
#let bond = box(baseline: -2.2pt, line(length: 3mm, stroke: 1.2pt + brown-dk))

#let prodrug-diagram = box(width: 46mm, height: 37mm, {
  at(0, 1, { pill-box("d-amphetamine", orange-lt, orange); bond; pill-box("L-lysine", brown-lt, brown) })
  lbl(0, 8.2, "lisdexamfetamine · inactive as taken", size: 4.8pt, fill: muted)
  arrow(8, 12, 8, 23, color: red, w: 1pt)
  place(dx: 12mm, dy: 13mm, ellipse(width: 11mm, height: 7mm, fill: red-lt, stroke: 0.6pt + red))
  place(dx: 13.2mm, dy: 14.2mm, ellipse(width: 8.6mm, height: 4.6mm, fill: red.transparentize(80%), stroke: none))
  lbl(14.3, 15.1, "RBC", size: 4.8pt, fill: red, weight: "bold")
  lbl(25, 13.4, "peptidases in red\nblood cells cut\nthe bond", size: 4.8pt, fill: red)
  at(0, 24.5, { pill-box("d-amphetamine", orange-lt, orange); h(2mm); text(size: 7pt, weight: "bold", fill: brown-dk, "+"); h(2mm); pill-box("L-lysine", brown-lt, brown, bold: false) })
  lbl(0, 31.8, "active drug · harmless amino acid", size: 4.8pt, fill: muted)
})

#let delivery-col(title, color, art, txt) = block(width: 100%, {
  text(size: 6.4pt, weight: "bold", fill: color, spaced(amount: 0.14em, title))
  v(-1.5mm)
  line(length: 100%, stroke: 0.5pt + color)
  v(1.5mm)
  art
  v(1.5mm)
  text(size: 6.8pt, fill: body-ink, txt)
})

#let delivery-panel = panel(5, "Delivery systems", {
  grid(columns: (1fr,) * 4, column-gutter: 5mm,
    delivery-col("IMMEDIATE-RELEASE TABLET", orange, {
      ir-tablet
      v(17mm)
    }, [Compressed powder that dissolves in the stomach within minutes. Peak blood level ≈ 3 h; effect wears off in roughly 4–6 h, so it is often taken 2–3 times a day. A scored line lets it be split.]),
    delivery-col("EXTENDED-RELEASE CAPSULE", red, {
      er-capsule
      v(1mm)
      bead-xsection
    }, [A capsule of many tiny drug beads. Some are uncoated and release at once; the rest carry polymer coats of different thickness that dissolve in sequence. Peak ≈ 8 h; one dose covers the day.]),
    delivery-col("TRANSDERMAL PATCH", blue, patch-diagram,
      [Drug sits in an adhesive layer and diffuses through the skin into capillaries, skipping the gut. Worn up to 9 h, then removed, so the end of the effect can be timed.]),
    delivery-col("PRODRUG", brown, prodrug-diagram,
      [Lisdexamfetamine is dextroamphetamine bound to the amino acid lysine. It does nothing until enzymes in red blood cells cut the bond, giving a smooth, steady release. An oral solution also exists for people who can't swallow pills.]),
  )
})

// ============================================================================
//  06 · BLOOD LEVELS — schematic pharmacokinetic curves
// ============================================================================
#let ke = calc.ln(2) / 10
#let bateman(t, ka) = if t <= 0 { 0 } else { ka / (ka - ke) * (calc.exp(-ke * t) - calc.exp(-ka * t)) }
#let c-ir(t) = bateman(t, 0.8)
#let c-er(t) = 0.25 * bateman(t, 0.8) + 0.75 * bateman(t, 0.12)
#let c-patch(t) = {
  let u = t - 1.5
  if u <= 0 { 0 } else {
    let r = 1 / 9
    let up = r / ke * (1 - calc.exp(-ke * calc.min(u, 9)))
    if u > 9 { up * calc.exp(-ke * (u - 9)) } else { up }
  }
}

#let pk-chart(w, h) = box(width: w * 1mm, height: h * 1mm, {
  let (x0, y0) = (8, 2)              // plot origin offset (left, top)
  let pw = w - x0 - 2
  let ph = h - y0 - 8
  let tmax = 24
  let cmax = 0.95
  let X(t) = x0 + t / tmax * pw
  let Y(c) = y0 + ph - c / cmax * ph
  // grid
  for t in range(0, 25, step: 4) {
    place(line(start: P(X(t), y0), end: P(X(t), y0 + ph), stroke: (paint: grid-line, thickness: 0.4pt, dash: "dotted")))
    lbl(X(t) - 1.5, y0 + ph + 1.2, str(t), size: 5.2pt, fill: muted)
  }
  // patch wear window
  place(dx: X(0) * 1mm, dy: y0 * 1mm, rect(width: (X(9) - X(0)) * 1mm, height: ph * 1mm, fill: blue-lt.transparentize(40%)))
  lbl(X(4.6), y0 + ph - 4, "patch worn (≤ 9 h)", size: 4.8pt, fill: blue)
  // axes
  place(line(start: P(x0, y0), end: P(x0, y0 + ph), stroke: 0.7pt + brown-dk))
  place(line(start: P(x0, y0 + ph), end: P(x0 + pw, y0 + ph), stroke: 0.7pt + brown-dk))
  lbl(x0 + pw - 22, y0 + ph + 4.4, "hours after dose", size: 5.2pt, fill: muted)
  place(dx: 0mm, dy: (y0 + ph) * 1mm, rotate(-90deg, origin: top + left, text(size: 5.2pt, fill: muted, "blood level →")))
  // curves
  let trace(f, color, w: 1.4pt, dash: none) = {
    let pts = range(0, 241).map(i => P(X(i / 10), Y(f(i / 10))))
    place(curve(stroke: (paint: color, thickness: w, dash: dash), curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
  }
  trace(c-patch, blue, dash: "dashed")
  trace(c-er, red)
  trace(c-ir, orange)
  // peak markers
  for (tp, f, c, lab) in ((3.35, c-ir, orange, "IR peak ≈ 3 h"), (8.2, c-er, red, "ER peak ≈ 8 h")) {
    place(line(start: P(X(tp), Y(f(tp))), end: P(X(tp), y0 + ph), stroke: (paint: c, thickness: 0.5pt, dash: "dotted")))
    blob(X(tp), Y(f(tp)), 1, c)
    lbl(X(tp) + (if tp > 5 { -19 } else { 1.5 }), Y(f(tp)) + (if tp > 5 { 1.5 } else { -3.4 }), lab, size: 5.2pt, fill: c, weight: "bold")
  }
})

#let pk-panel = panel(6, "Blood levels over a day", {
  layout(size => pk-chart(size.width / 1mm, 58))
  v(2mm)
  grid(columns: (1fr, 1fr, 1fr), column-gutter: 2mm,
    tag(orange, orange-lt, text(size: 6pt, fill: brown-dk, [*IR tablet*])),
    tag(red, red-lt, text(size: 6pt, fill: red, [*ER capsule*])),
    tag(blue-hi, blue-lt, text(size: 6pt, fill: blue, [*Patch*])),
  )
  v(2mm)
  text(size: 6.8pt, fill: body-ink,
    [Same total amount absorbed, different shapes: the tablet rises fast and falls, the capsule's coated beads stretch the curve, and the patch climbs steadily until it is removed. Schematic, not to scale.])
})

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(5mm)
#block(height: 1fr, width: 100%, grid(
  columns: (86mm, 1fr),
  rows: 100%,
  column-gutter: 4mm,
  molecule-panel,
  grid(
    columns: 1fr,
    rows: (38mm, 104mm, 1fr),
    row-gutter: 4mm,
    history-panel,
    grid(columns: (1fr, 104mm), column-gutter: 4mm, mechanism-panel, metabolism-panel),
    grid(columns: (1fr, 92mm), column-gutter: 4mm, delivery-panel, pk-panel),
  ),
))