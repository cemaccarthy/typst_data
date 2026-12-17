// ============================================================================
//  SCHIZOID PERSONALITY DISORDER — information poster
//  Same look as the monthly calendar: Space Mono, navy bars, dotted panels
//  Page: A3 landscape.  Compile:  typst compile schizoid-poster.typ
// ============================================================================

// ---- DESIGN TOKENS (sampled from the monthly calendar) ----------------------
#let navy      = rgb("#1f355a")
#let blue      = rgb("#2c4f7f")
#let ink       = rgb("#2b2f36")
#let body-ink  = rgb("#4a4f57")
#let muted     = rgb("#9aa3b0")
#let grid-line = rgb("#cdd3de")
#let dot       = rgb("#d3d8e1")
#let tint      = rgb("#f4f6fa")
#let red       = rgb("#9b1c1c")
#let red-bg    = rgb("#f3e4e4")
#let red-ink   = rgb("#922424")
#let ev        = rgb("#2338b5")
#let ev-bg     = rgb("#e6e9f6")
#let ev-ink    = rgb("#3647a3")
#let ice       = rgb("#eef3fa")
#let sea-top   = rgb("#4a6f9f")
#let sea-deep  = rgb("#172a49")

#let dots = tiling(size: (10pt, 10pt))[
  #place(dx: 5pt, dy: 5pt, circle(radius: 0.4pt, fill: dot))
]

#set page(paper: "a3", flipped: true, margin: (x: 12mm, top: 11mm, bottom: 10mm), numbering: none)
#set text(font: "Space Mono", size: 7.8pt, fill: ink)
#set par(leading: 0.45em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.14em) = text(tracking: amount, s)
#let P(x, y) = (x * 1mm, y * 1mm)
#let at(x, y, body) = place(dx: x * 1mm, dy: y * 1mm, body)
#let blob(x, y, r, fill, stroke: none) = place(dx: (x - r) * 1mm, dy: (y - r) * 1mm, circle(radius: r * 1mm, fill: fill, stroke: stroke))

// small person pictogram, centred at (x, y) = middle of the figure
#let person(x, y, s: 1.0, fill: navy) = {
  blob(x, y - 2.2 * s, 1.25 * s, fill)
  place(dx: (x - 1.9 * s) * 1mm, dy: (y - 0.7 * s) * 1mm,
    rect(width: 3.8 * s * 1mm, height: 3.4 * s * 1mm, radius: (top: 1.9 * s * 1mm), fill: fill))
}

#let tag(bar, bg, content, width: 100%) = block(
  width: width, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.4pt + bar), inset: (left: 5pt, right: 4pt, y: 3pt), content)

#let kicker(s, color: blue) = block(spacing: 0pt, below: 1.8mm,
  text(size: 6.6pt, weight: "bold", fill: color, spaced(amount: 0.16em, s)))

#let panel(n, title, body, bar: blue, inset: 4mm) = grid(
  columns: 1fr,
  rows: (7mm, 1fr),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + grid-line },
  fill: (x, y) => if y == 0 { bar } else { white },
  inset: 0pt,
  block(width: 100%, height: 100%, inset: (x: 3.2mm), align(horizon, {
    text(size: 7pt, fill: white.transparentize(35%), pad2(n))
    h(2.5mm)
    text(size: 8.6pt, weight: "bold", fill: white, spaced(amount: 0.16em, upper(title)))
  })),
  block(width: 100%, height: 100%, inset: inset, {
    place(top + left, dx: -inset, dy: -inset,
      rect(width: 100% + 2 * inset, height: 100% + 2 * inset, fill: dots, stroke: none))
    body
  }),
)

// ============================================================================
//  HEADER
// ============================================================================
#let legend-swatch(bar, bg) = box(baseline: 0.5pt, {
  box(width: 2.4pt, height: 8pt, fill: bar)
  box(width: 7pt, height: 8pt, fill: bg)
})

#let header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 8.5pt, fill: muted, spaced(amount: 0.2em,
        "DSM-5-TR F60.1  //  CLUSTER A PERSONALITY DISORDER  //  ICD-11: DETACHMENT"))
      v(-2pt)
      text(size: 42pt, weight: "bold", fill: navy, "Schizoid")
      h(14pt)
      text(size: 42pt, fill: blue, "Personality Disorder")
    },
    box(inset: (bottom: 10pt), text(fill: muted, size: 8.5pt, {
      legend-swatch(ev, ev-bg); h(5pt); [Key fact]; h(16pt)
      legend-swatch(red, red-bg); h(5pt); [Myth or caution]
    })),
  )
  v(5pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.7pt + blue))
    place(top + left, dy: 0.35pt, rect(width: 22%, height: 3pt, fill: blue))
  })
}

// ============================================================================
//  01 · WHAT IT IS — iceberg illustration
// ============================================================================
#let iceberg = box(width: 108mm, height: 104mm, clip: true, radius: 2pt, {
  // sky and sea
  place(rect(width: 108mm, height: 34mm, fill: gradient.linear(white, ice, angle: 90deg)))
  place(dy: 34mm, rect(width: 108mm, height: 70mm, fill: gradient.linear(sea-top, sea-deep, angle: 90deg)))
  // light rays in the water
  for (x, w) in ((14, 5), (38, 8), (70, 6), (94, 4)) {
    place(polygon(fill: white.transparentize(90%), P(x, 34), P(x + w, 34), P(x + w + 12, 104), P(x + 6, 104)))
  }
  // iceberg body under water
  place(curve(fill: rgb("#dfe8f4").transparentize(8%), stroke: 0.8pt + rgb("#b9c9de"),
    curve.move(P(36, 34)),
    curve.cubic(P(24, 42), P(14, 56), P(18, 70)),
    curve.cubic(P(22, 86), P(40, 99), P(58, 98)),
    curve.cubic(P(80, 97), P(97, 84), P(94, 64)),
    curve.cubic(P(92, 50), P(84, 40), P(74, 34)),
    curve.close()))
  // tip above water
  place(polygon(fill: white, stroke: 0.9pt + navy,
    P(36, 34), P(44, 22), P(50, 24), P(56, 13), P(63, 21), P(68, 19), P(74, 34)))
  place(polygon(fill: ice, stroke: none, P(56, 13), P(63, 21), P(68, 19), P(74, 34), P(60, 34)))
  // waterline
  place(line(start: P(0, 34), end: P(108, 34), stroke: (paint: white, thickness: 0.8pt, dash: "dashed")))
  // little figure on top
  person(56, 9.2, s: 1.15, fill: navy)
  // labels above water
  at(3, 3, text(size: 6.4pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "WHAT OTHERS SEE")))
  at(3, 8.5, box(width: 34mm, text(size: 7pt, fill: navy,
    [Quiet, few words \ Little visible emotion \ Prefers being alone \ Unmoved by praise or criticism])))
  at(77, 6, box(width: 29mm, text(size: 6.4pt, fill: muted, [Only a small part of the person shows above the surface.])))
  // labels below water
  at(30, 40, text(size: 6.4pt, weight: "bold", fill: navy, spaced(amount: 0.14em, "WHAT MAY LIE BENEATH")))
  at(30, 46, box(width: 58mm, text(size: 7.4pt, fill: navy,
    [A rich inner world: imagination, \ ideas and absorbing interests \ \ A strong need for independence \ and personal space \ \ Sensitivity to intrusion \ or pressure from others \ \ At times, emptiness or \ quiet loneliness])))
})

#let what-panel = panel(1, "What it is", {
  text(size: 8.6pt, fill: navy,
    [A lasting pattern of *detachment from relationships* and a *narrow range of emotional expression* with other people, starting by early adulthood and showing up across most of life.])
  v(3mm)
  align(center, iceberg)
  v(3mm)
  kicker("WHERE IT SITS ON THE SPECTRUM")
  block(width: 100%, height: 7mm, radius: 3.5mm, fill: gradient.linear(ev-bg, blue, navy))
  v(1.2mm)
  grid(columns: (1fr, 1fr, 1fr),
    text(size: 6.6pt, fill: ev-ink, [*Introversion* \ a normal, healthy trait]),
    align(center, text(size: 6.6pt, fill: blue, [*Schizoid traits* \ preference for solitude])),
    align(right, text(size: 6.6pt, fill: navy, [*SzPD* \ pervasive, with distress])),
  )
})

// ============================================================================
//  02 · DIAGNOSIS — any 4 of 7 (wheel diagram)
// ============================================================================
#let criteria = (
  "No wish for, or enjoyment of, close relationships, family included",
  "Almost always chooses solitary activities",
  "Little or no interest in sexual experiences with another person",
  "Few, if any, activities bring pleasure",
  "No close friends or confidants beyond immediate family",
  "Seems indifferent to praise or criticism",
  "Emotional coldness, detachment or flattened feeling",
)

#let wheel = box(width: 62mm, height: 62mm, {
  let (cx, cy, R) = (31, 31, 22.5)
  blob(cx, cy, R, none, stroke: (paint: grid-line, thickness: 1pt, dash: "dotted"))
  for i in range(7) {
    let a = -90deg + i * 360deg / 7
    let x = cx + R * calc.cos(a)
    let y = cy + R * calc.sin(a)
    place(line(start: P(cx, cy), end: P(x, y), stroke: 0.6pt + grid-line))
    let on = i in (0, 1, 4, 6)          // example: any four met
    blob(x, y, 6.2, if on { blue } else { white }, stroke: 1pt + blue)
    place(dx: (x - 6.2) * 1mm, dy: (y - 6.2) * 1mm, box(width: 12.4mm, height: 12.4mm,
      align(center + horizon, text(size: 11pt, weight: "bold", fill: if on { white } else { blue }, str(i + 1)))))
  }
  blob(cx, cy, 11.5, navy)
  place(dx: (cx - 11.5) * 1mm, dy: (cy - 11.5) * 1mm, box(width: 23mm, height: 23mm, align(center + horizon, {
    text(size: 20pt, weight: "bold", fill: white, "4+")
    linebreak()
    text(size: 6pt, fill: rgb("#c4d0e2"), "OF 7 NEEDED")
  })))
})

#let criteria-panel = panel(2, "Diagnosis · DSM-5-TR", {
  grid(columns: (64mm, 1fr), column-gutter: 5mm,
    {
      scale(88%, origin: top + left, reflow: true, wheel)
      v(0.5mm)
      text(size: 6.4pt, fill: muted, [Filled circles show one example: any four of the seven are enough.])
    },
    {
      stack(spacing: 1.9mm, ..criteria.enumerate().map(((i, c)) => grid(
        columns: (6mm, 1fr), align: horizon,
        box(width: 4.6mm, height: 4.6mm, radius: 50%, fill: blue,
          align(center + horizon, text(size: 6.4pt, weight: "bold", fill: white, str(i + 1)))),
        text(size: 7.4pt, fill: ink, c),
      )))
      v(2.6mm)
      tag(red, red-bg, text(size: 6.8pt, fill: red-ink,
        [*Not diagnosed* if it happens only during schizophrenia, a mood episode with psychosis, or another psychotic disorder; if autism explains it better; or if a medical condition causes it.]))
    },
  )
})

// ============================================================================
//  03 · PERSONAL SPACE — two ring diagrams
// ============================================================================
#let rings(people) = box(width: 54mm, height: 50mm, {
  let (cx, cy) = (27, 25)
  for (r, f) in ((23, tint), (15.5, ev-bg.lighten(30%)), (8, ev-bg)) {
    blob(cx, cy, r, f, stroke: 0.6pt + grid-line)
  }
  person(cx, cy + 0.6, s: 1.5, fill: navy)
  for (ring, ang) in people {
    let r = (8, 15.5, 23).at(ring) - 3.6
    let a = ang * 1deg
    person(cx + r * calc.cos(a), cy + r * calc.sin(a) + 0.4, s: 0.9, fill: (blue, sea-top, muted).at(ring))
  }
})

#let space-panel = panel(3, "Personal space", {
  grid(columns: (1fr, 1fr), column-gutter: 4mm, align: center,
    {
      block(rings(((0, -60), (0, 60), (0, 180), (1, -20), (1, 100), (1, 220), (1, 300), (2, 30), (2, 150), (2, 270))))
      text(size: 7pt, weight: "bold", fill: blue, "MOST PEOPLE")
      linebreak()
      text(size: 6.6pt, fill: body-ink, "Seek a few people close in")
    },
    {
      block(rings(((2, -70), (2, -20), (2, 40), (2, 95), (2, 150), (2, 205), (2, 255), (1, 120))))
      text(size: 7pt, weight: "bold", fill: navy, "SCHIZOID PATTERN")
      linebreak()
      text(size: 6.6pt, fill: body-ink, "Inner circle stays empty, by choice")
    },
  )
  v(2mm)
  tag(ev, ev-bg, text(size: 7pt, fill: ev-ink,
    [The distance is usually *chosen*, not driven by fear: the key difference from avoidant PD.]))
})

// ============================================================================
//  04 · BY THE NUMBERS
// ============================================================================
#let big-stat(num, unit, label, color: navy) = block(width: 100%, {
  text(size: 26pt, weight: "bold", fill: color, num)
  text(size: 11pt, weight: "bold", fill: color, unit)
  v(-1mm)
  text(size: 6.8pt, fill: body-ink, label)
})

#let numbers-panel = panel(4, "By the numbers", {
  grid(columns: (1fr, 1fr), column-gutter: 4mm, row-gutter: 3mm,
    big-stat("0.9", "%", [median estimate across adult population studies]),
    big-stat("3.1", "%", [in the large US NESARC survey (2001–02)], color: blue),
    big-stat("½", "", [up to half have had at least one major depressive episode], color: red),
    big-stat("7", " TRAITS", [in the criteria set; 4 or more are needed], color: blue),
  )
  v(3mm)
  grid(columns: (1fr, 1fr), column-gutter: 3mm,
    tag(ev, ev-bg, text(size: 6.6pt, fill: ev-ink, [*Onset* · by early adulthood; may show earlier as a solitary child])),
    tag(ev, ev-bg, text(size: 6.6pt, fill: ev-ink, [*Course* · one of the most stable personality disorders over time])),
  )
})

// ============================================================================
//  05 · LOOK-ALIKES — comparison matrix
// ============================================================================
#let mark(v) = {
  // 2 = yes, 1 = sometimes / varies, 0 = no
  let r = 2.1mm
  if v == 2 { box(baseline: 1.2mm, circle(radius: r, fill: blue)) }
  else if v == 1 { box(baseline: 1.2mm, circle(radius: r, fill: gradient.linear(blue, blue, white, white, angle: 0deg), stroke: 0.8pt + blue)) }
  else { box(baseline: 1.2mm, circle(radius: r, fill: white, stroke: 0.8pt + blue)) }
}

#let lookalike-rows = (
  ("Wants close relationships", (0, 2, 1, 1)),
  ("Distance driven by fear of rejection", (0, 2, 1, 1)),
  ("Odd beliefs or unusual perceptions", (0, 0, 2, 0)),
  ("Flat or restricted emotional expression", (2, 0, 2, 1)),
  ("Repetitive behaviours, sensory differences", (0, 0, 0, 2)),
  ("Clear signs from early childhood", (1, 1, 1, 2)),
)

#let lookalike-panel = panel(5, "Look-alikes", {
  text(size: 7.2pt, fill: body-ink, [Conditions it is most often confused with:])
  v(2.4mm)
  grid(
    columns: (1fr, 15mm, 15mm, 15mm, 15mm),
    rows: (9mm,) + (7.6mm,) * lookalike-rows.len(),
    align: (left + horizon, center + horizon),
    stroke: (x, y) => if y > 0 { (bottom: 0.5pt + grid-line) },
    fill: (x, y) => if x == 1 and y > 0 { ev-bg.transparentize(40%) },
    [],
    ..("SCHIZOID", "AVOIDANT", "SCHIZO-\nTYPAL", "AUTISM").map(h => text(size: 5.8pt, weight: "bold", fill: navy, align(center, h))),
    ..lookalike-rows.map(((label, vals)) => (text(size: 6.9pt, fill: ink, label), ..vals.map(mark))).flatten(),
  )
  v(2mm)
  text(size: 6.2pt, fill: muted, {
    mark(2); h(1.5mm); [typical]; h(4mm)
    mark(1); h(1.5mm); [sometimes / varies]; h(4mm)
    mark(0); h(1.5mm); [not typical]
  })
})

// ============================================================================
//  06 · HISTORY — timeline
// ============================================================================
#let events = (
  ("1908", "Eugen Bleuler coins “schizoid”: a turning inward, away from the outside world."),
  ("1921", "Ernst Kretschmer describes a schizoid temperament: outwardly cool, sometimes inwardly sensitive."),
  ("1940", "Ronald Fairbairn's psychoanalytic work on “schizoid factors in the personality.”"),
  ("1952", "DSM-I lists schizoid personality."),
  ("1980", "DSM-III splits the old category into schizoid, schizotypal and avoidant."),
  ("1987", "DSM-III-R expands the criteria to seven traits."),
  ("2022", "ICD-11 drops named types; describes severity plus trait domains such as detachment."),
)

#let history-panel = panel(6, "History", inset: 3.5mm, {
  let n = events.len()
  stack(spacing: 0mm, ..events.enumerate().map(((i, e)) => grid(
    columns: (12mm, 5mm, 1fr), column-gutter: 1.5mm,
    text(size: 8pt, weight: "bold", fill: if i >= 4 { blue } else { navy }, e.at(0)),
    box(height: 9.6mm, {
      place(center, dy: 1.6mm, line(angle: 90deg, length: if i == n - 1 { 0mm } else { 9.6mm }, stroke: 1pt + grid-line))
      place(center + top, dy: 0.6mm, circle(radius: 1.4mm, fill: white, stroke: 1.2pt + if i >= 4 { blue } else { navy }))
    }),
    text(size: 6.7pt, fill: body-ink, e.at(1)),
  )))
})

// ============================================================================
//  07 · WHERE IT COMES FROM — three-circle diagram
// ============================================================================
#let causes-panel = panel(7, "Contributing factors", {
  align(center, box(width: 62mm, height: 40mm, {
    let cs = ((21, 13.5, "GENES", blue), (41, 13.5, "EARLY\nLIFE", sea-top), (31, 27, "TEMPER-\nAMENT", navy))
    for (x, y, _, c) in cs { blob(x, y, 12.5, c.transparentize(78%), stroke: 1pt + c) }
    for (x, y, t, c) in cs {
      let (dx, dy) = if t == "GENES" { (-5, -3) } else if y < 20 { (5, -4.5) } else { (0, 4.5) }
      place(dx: (x + dx - 10) * 1mm, dy: (y + dy - 2) * 1mm, box(width: 20mm, align(center,
        text(size: 6.8pt, weight: "bold", fill: c, t))))
    }
    place(dx: 24mm, dy: 16.4mm, box(width: 14mm, align(center, text(size: 6pt, weight: "bold", fill: navy, "SzPD"))))
  }))
  v(1mm)
  stack(spacing: 1.5mm,
    tag(blue, ev-bg, text(size: 6.6pt, fill: ev-ink, [*Genes* · more common with a family history of schizophrenia or schizotypal PD])),
    tag(sea-top, tint, text(size: 6.6pt, fill: navy, [*Early life* · emotionally cold, neglectful or detached caregiving may contribute])),
    tag(navy, tint, text(size: 6.6pt, fill: navy, [*Temperament* · an inborn leaning toward low social reward and inner focus])),
  )
})

// ============================================================================
//  08 · TREATMENT & SUPPORT
// ============================================================================
#let support-step(n, title, txt) = grid(columns: (7mm, 1fr), column-gutter: 1.5mm,
  box(width: 5.6mm, height: 5.6mm, radius: 50%, fill: blue,
    align(center + horizon, text(size: 7pt, weight: "bold", fill: white, str(n)))),
  {
    text(size: 7.2pt, weight: "bold", fill: navy, title)
    linebreak()
    text(size: 6.6pt, fill: body-ink, txt)
  },
)

#let treatment-panel = panel(8, "Treatment & support", {
  stack(spacing: 2.6mm,
    support-step(1, "Often comes in for something else", [Depression, work stress or a crisis is a common reason to first seek help.]),
    support-step(2, "Talking therapy", [CBT, psychodynamic and schema therapy. Goals are set by the person, at their pace.]),
    support-step(3, "Practical skills", [Group work or role-play can help with work and everyday social demands.]),
    support-step(4, "Medication", [None treats SzPD itself; it may help co-occurring depression or anxiety.]),
    support-step(5, "Respect", [Privacy, autonomy and a predictable, low-pressure relationship build trust.]),
  )
})

// ============================================================================
//  09 · MYTHS & FACTS
// ============================================================================
#let myth(m, f) = block(width: 100%, spacing: 0pt, {
  tag(red, red-bg, text(size: 6.8pt, fill: red-ink, [*Myth* · #m]))
  v(1mm)
  tag(ev, ev-bg, text(size: 6.8pt, fill: ev-ink, [*Fact* · #f]))
})

#let myths-panel = panel(9, "Myths & facts", {
  stack(spacing: 3.2mm,
    myth("It's a mild form of schizophrenia.", "There are no hallucinations or delusions. It is a separate condition."),
    myth("They hate people.", "It is usually indifference, not hostility."),
    myth("Every introvert is schizoid.", "The pattern must be pervasive and cause distress or difficulty."),
    myth("They feel nothing.", "Many describe a full inner life; it just isn't shown."),
  )
})

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(5mm)
#block(height: 1fr, width: 100%, grid(
  columns: 1fr,
  rows: (1fr, 84mm),
  row-gutter: 4mm,
  // top band
  grid(
    columns: (118mm, 1fr, 116mm),
    rows: 100%,
    column-gutter: 4mm,
    what-panel,
    grid(columns: 1fr, rows: (1fr, 74mm), row-gutter: 4mm, criteria-panel, space-panel),
    grid(columns: 1fr, rows: (66mm, 1fr), row-gutter: 4mm, numbers-panel, lookalike-panel),
  ),
  // bottom band
  grid(
    columns: (1.25fr, 1fr, 1.05fr, 1fr),
    rows: 100%,
    column-gutter: 4mm,
    history-panel, causes-panel, treatment-panel, myths-panel,
  ),
))