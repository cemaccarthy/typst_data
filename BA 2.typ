// ============================================================================
//  BEHAVIOURAL ACTIVATION TRACKER — companion to the monthly calendar
//  Font: Space Mono (Regular + Bold)          Page: US Letter, landscape
//
//  HOW TO USE
//  1. Set `week-start` to the Monday that begins your week.
//  2. Fill `log` — one entry per day (Monday → Sunday). Each day has one slot
//     per time block (6 blocks). A slot is one of:
//        act("Walk outside", p: 6, a: 4)   // done, with Pleasure + Achievement (0–10)
//        act("Walk outside")               // done, scores left blank to fill by hand
//        plan("Call Mom")                  // planned, not done yet
//        none                              // empty — a blank line to write in
//     Every slot has its own P and A boxes, filled in or left blank for pen.
//  3. Fill `holidays`, `mood`, `values` and `reflection`.
//  4. Compile:  typst compile --font-path fonts ba-tracker.typ
// ============================================================================

// ---- Item helpers ----------------------------------------------------------
#let act(text, p: none, a: none) = (kind: "done", text: text, p: p, a: a)
#let plan(text) = (kind: "plan", text: text)

// ---- YOUR WEEK (placeholder entries) ----------------------------------------
#let week-start = datetime(year: 2026, month: 12, day: 21)  // a Monday

#let blocks = (
  ("MORNING", "06–09"),
  ("LATE AM", "09–12"),
  ("AFTERNOON", "12–15"),
  ("LATE PM", "15–18"),
  ("EVENING", "18–21"),
  ("NIGHT", "21–24"),
)

// One holiday label per day (or none)
#let holidays = (none, none, none, none, "Christmas Day", "Boxing Day", none)

// Each day: 6 slots, matching `blocks` above
#let log = (
  // Monday
  (
    plan("Shower & get dressed", p: 3, a: 5),
    act("Work — team wrap-up", p: 4, a: 7),
    act("Lunch outside", p: 6, a: 2),
    act("Emails", p: 2, a: 5),
    act("Cooked dinner", p: 6, a: 6),
    act("Read 20 pages", p: 7, a: 4),
  ),
  // Tuesday
  (
    act("Stayed in bed", p: 2, a: 0),
    act("Breakfast", p: 4, a: 3),
    act("Walk around block", p: 6, a: 5),
    act("Scrolled phone", p: 2, a: 0),
    act("Gift wrapping", p: 7, a: 6),
    act("TV show", p: 5, a: 1),
  ),
  // Wednesday
  (
    act("Stretching", p: 5, a: 5),
    act("Coffee w/ Priya", p: 8, a: 4),
    act("Grocery run", p: 3, a: 6),
    none,
    act("Tidied kitchen", p: 4, a: 7),
    act("Journaled", p: 5, a: 6),
  ),
  // Thursday
  (
    act("Shower & get dressed", p: 3, a: 5),
    plan("Bake cookies"),
    plan("Call Grandma"),
    plan("Short walk"),
    plan("Christmas Eve dinner"),
    none,
  ),
  // Friday
  (
    none,
    plan("Family brunch"),
    plan("Open gifts"),
    none,
    plan("Board game night"),
    none,
  ),
  // Saturday
  (
    plan("Sleep in, then stretch"),
    none,
    plan("Skating — Robson Sq."),
    none,
    plan("Leftovers & movie"),
    none,
  ),
  // Sunday
  (
    none,
    plan("Thank-you notes"),
    plan("Walk by the water"),
    none,
    plan("Plan next week"),
    plan("Phone off by 10"),
  ),
)

// Daily mood, 0–10 (none = not rated yet)
#let mood = (6, 4, 7, none, none, none, none)

#let values = (
  "Connection — see people I love",
  "Health — move my body daily",
  "Rest — guilt-free downtime",
)

#let reflection = (
  helped: "Being outside, seeing Priya, small tasks done early.",
  blocked: "Phone scrolling after 3 PM; skipping breakfast.",
)

// ============================================================================
//  DESIGN TOKENS (sampled from the monthly calendar)
// ============================================================================
#let navy       = rgb("#1f355a")
#let blue       = rgb("#2c4f7f")
#let ink        = rgb("#2b2f36")
#let body-ink   = rgb("#4a4f57")
#let muted      = rgb("#9aa3b0")
#let grid-line  = rgb("#cdd3de")
#let dot        = rgb("#d3d8e1")
#let weekend-bg = rgb("#f4f6fa")
#let track-bg   = rgb("#e9edf3")
#let hol-bar    = rgb("#9b1c1c")
#let hol-bg     = rgb("#f3e4e4")
#let hol-ink    = rgb("#922424")
#let ev-bar     = rgb("#2338b5")
#let ev-bg      = rgb("#e6e9f6")
#let ev-ink     = rgb("#3647a3")

#let dots = tiling(size: (9pt, 9pt))[
  #place(dx: 4.5pt, dy: 4.5pt, circle(radius: 0.35pt, fill: dot))
]

// ============================================================================
//  LAYOUT
// ============================================================================
#set page(paper: "us-letter", flipped: true, margin: (x: 0.45in, top: 0.38in, bottom: 0.4in))
#set text(font: "Space Mono", size: 6.5pt, fill: ink)
#set par(leading: 0.4em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.12em) = text(tracking: amount, s)

#let iso-week = calc.floor((week-start.ordinal() - week-start.weekday() + 10) / 7)
#let week-end = week-start + duration(days: 6)
#let dates = range(7).map(i => week-start + duration(days: i))
#let mon-abbr(d) = upper(d.display("[month repr:short]"))

// ---- Small pieces -------------------------------------------------------------
#let checkbox(done) = box(
  width: 5.2pt, height: 5.2pt, radius: 1.3pt, baseline: 0.6pt,
  stroke: 0.6pt + ink,
  if done { align(center + horizon, box(width: 2.6pt, height: 2.6pt, radius: 0.6pt, fill: ink)) },
)

#let tag(bar, bg, content) = block(
  width: 100%, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.2pt + bar),
  inset: (left: 4pt, right: 3pt, y: 2.4pt),
  content,
)

// A score field: coloured label + box for the number (blank if none) + "/10"
#let score(label, value, fg, bg) = box(baseline: 30%, {
  box(fill: bg, radius: (left: 1.5pt), inset: (x: 2.8pt, y: 2.4pt),
    text(size: 5.8pt, weight: "bold", fill: fg, label))
  box(width: 15pt, fill: white, stroke: 0.5pt + bg.darken(12%), radius: (right: 1.5pt),
    inset: (y: 2.4pt),
    align(center, text(size: 5.8pt, weight: "bold", fill: fg,
      if value == none { text(fill: white, "0") } else { pad2(value) })))
  h(2pt)
  text(size: 5pt, fill: muted, "/10")
})

#let write-line = block(spacing: 0pt, width: 100%, inset: (top: 7pt),
  line(length: 100%, stroke: (paint: grid-line, thickness: 0.5pt, dash: "dotted")))

#let slot-cell(it) = {
  let p = if it != none and it.kind == "done" { it.p } else { none }
  let a = if it != none and it.kind == "done" { it.a } else { none }
  grid(
    rows: (1fr, auto),
    // activity
    if it == none { write-line }
    else if it.kind == "plan" { tag(ev-bar, ev-bg, text(fill: ev-ink, it.text)) }
    else { grid(columns: (8pt, 1fr), checkbox(true), text(fill: body-ink, it.text)) },
    // dedicated Pleasure / Achievement spots
    {
      score("P", p, hol-ink, hol-bg)
      h(1fr)
      score("A", a, ev-ink, ev-bg)
    },
  )
}

#let dotted-cell(body, inset: (x: 4pt, y: 4pt)) = block(
  width: 100%, height: 100%, inset: inset,
  {
    place(top + left, dx: -inset.x, dy: -inset.y,
      rect(width: 100% + 2 * inset.x, height: 100% + 2 * inset.y, fill: dots, stroke: none))
    body
  },
)

// ---- Header -----------------------------------------------------------------
#let legend-swatch(bar, bg) = box(baseline: 0.5pt, {
  box(width: 2.2pt, height: 7pt, fill: bar)
  box(width: 6pt, height: 7pt, fill: bg)
})
#let legend-pill(label, fg, bg) = box(baseline: 1pt, fill: bg, radius: 1.5pt, inset: (x: 2.5pt, y: 1.6pt),
  text(size: 6pt, weight: "bold", fill: fg, label))

#let header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 7pt, fill: muted, spaced(amount: 0.2em,
        str(week-start.year()) + ".W" + pad2(iso-week)
        + "  //  " + mon-abbr(week-start) + " " + pad2(week-start.day())
        + "–" + (if week-end.month() != week-start.month() { mon-abbr(week-end) + " " } else { "" })
        + pad2(week-end.day())
        + "  //  BEHAVIOURAL ACTIVATION"))
      v(-3pt)
      text(size: 31pt, weight: "bold", fill: navy, "Week " + pad2(iso-week))
      h(12pt)
      text(size: 31pt, fill: blue, "Activity Log")
    },
    box(inset: (bottom: 6pt), text(fill: muted, size: 7.5pt, {
      legend-swatch(ev-bar, ev-bg); h(4pt); [Planned]; h(12pt)
      checkbox(true); h(4pt); [Done]; h(12pt)
      legend-pill("P", hol-ink, hol-bg); h(4pt); [Pleasure]; h(12pt)
      legend-pill("A", ev-ink, ev-bg); h(4pt); [Achievement]; h(12pt)
      [Scores 0–10]
    })),
  )
  v(7pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.6pt + blue))
    place(top + left, dy: 0.3pt, rect(width: 22%, height: 2.6pt, fill: blue))
  })
}

// ---- Main grid ------------------------------------------------------------------
#let day-names = ("MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY", "SUNDAY")
#let is-weekend(i) = i == 5 or i == 6

#let date-cell(i) = dotted-cell(inset: (x: 5pt, y: 4pt), {
  grid(
    columns: (auto, 1fr),
    column-gutter: 5pt,
    align: (left + horizon, left + horizon),
    text(size: 11pt, weight: "bold", fill: if is-weekend(i) { blue } else { ink }, pad2(dates.at(i).day())),
    if holidays.at(i) != none {
      tag(hol-bar, hol-bg, text(weight: "bold", fill: hol-ink, holidays.at(i)))
    },
  )
})

#let block-label(b) = block(width: 100%, height: 100%, inset: (x: 5pt, y: 5pt), {
  text(size: 5.8pt, weight: "bold", fill: blue, spaced(amount: 0.14em, b.at(0)))
  linebreak()
  text(size: 5.8pt, fill: muted, b.at(1))
})

#let fmt1(x) = {
  let r = calc.round(x, digits: 1)
  if calc.fract(r) == 0 { str(int(r)) + ".0" } else { str(r) }
}

// per-day averages of logged P / A
#let day-avg(i, key) = {
  let xs = log.at(i).filter(it => it != none and it.kind == "done" and it.at(key) != none).map(it => it.at(key))
  if xs.len() == 0 { none } else { xs.sum() / xs.len() }
}

#let bar-cell(m, color, decimal: true) = dotted-cell(inset: (x: 5pt, y: 4pt), {
  set align(horizon)
  grid(
    columns: (1fr, 18pt),
    column-gutter: 4pt,
    align: (left + horizon, right + horizon),
    box(width: 100%, height: 4pt, radius: 2pt, fill: track-bg,
      if m != none { box(width: m * 10%, height: 4pt, radius: 2pt, fill: color) }),
    text(size: 7pt, weight: "bold", fill: if m == none { muted } else { color },
      if m == none { "–" } else if decimal { fmt1(m) } else { pad2(m) }),
  )
})

#let row-label(s, color) = block(width: 100%, height: 100%, inset: (x: 5pt),
  align(horizon, text(size: 5.8pt, weight: "bold", fill: color, spaced(amount: 0.14em, s))))

#let tracker-grid(block-h) = grid(
  columns: (0.62in,) + (1fr,) * 7,
  rows: (16pt, 24pt) + (block-h,) * blocks.len() + (18pt,) * 3,
  inset: 0pt,
  stroke: (x, y) => if y == 0 { (x: 0.5pt + rgb("#5b77a0")) } else { 0.5pt + grid-line },
  fill: (x, y) => if y == 0 { blue } else if x == 0 { white }
                  else if is-weekend(x - 1) { weekend-bg } else { white },
  // header row
  block(width: 100%, height: 100%),
  ..day-names.map(n => block(width: 100%, height: 100%,
    align(center + horizon, text(size: 6.8pt, weight: "bold", fill: white, spaced(amount: 0.14em, n))))),
  // dates row
  block(width: 100%, height: 100%, inset: (x: 5pt),
    align(horizon, text(size: 5.8pt, fill: muted, "W" + pad2(iso-week)))),
  ..range(7).map(date-cell),
  // time blocks
  ..range(blocks.len()).map(r => (
    block-label(blocks.at(r)),
    ..range(7).map(d => dotted-cell(slot-cell(log.at(d).at(r)))),
  )).flatten(),
  // daily summary rows
  row-label("PLEASURE", hol-ink),
  ..range(7).map(i => bar-cell(day-avg(i, "p"), hol-bar)),
  row-label("ACHIEVE.", ev-ink),
  ..range(7).map(i => bar-cell(day-avg(i, "a"), ev-bar)),
  row-label("MOOD", blue),
  ..range(7).map(i => bar-cell(mood.at(i), blue, decimal: false)),
)

// ---- Bottom panels --------------------------------------------------------------
#let panel-title(s) = block(spacing: 0pt, {
  text(size: 6.8pt, weight: "bold", fill: blue, spaced(amount: 0.18em, s))
  v(-2pt)
  line(length: 100%, stroke: 0.5pt + grid-line)
})

#let panel(title, body) = block(
  width: 100%, height: 100%, inset: (x: 7pt, top: 6pt, bottom: 6pt),
  stroke: 0.5pt + grid-line,
  {
    place(top + left, dx: -7pt, dy: -6pt, rect(width: 100% + 14pt, height: 100% + 12pt, fill: dots))
    panel-title(title)
    v(6pt)
    body
  },
)

// weekly averages of P and A from logged activities
#let all-done = log.flatten().filter(it => it != none and it.kind == "done")
#let avg(key) = {
  let xs = all-done.map(it => it.at(key)).filter(v => v != none)
  if xs.len() == 0 { "–" } else { fmt1(xs.sum() / xs.len()) }
}

#let pa-chart = {
  let ht = 0.6in
  let bar(v, color) = box(width: 42%, height: ht, {
    place(bottom, box(width: 100%, height: ht, fill: track-bg, radius: (top: 1pt)))
    if v != none { place(bottom, box(width: 100%, height: ht * v / 10, fill: color, radius: (top: 1pt))) }
  })
  grid(
    columns: (1fr,) * 7, column-gutter: 4pt, row-gutter: 3pt, align: center + bottom,
    ..range(7).map(i => {
      bar(day-avg(i, "p"), hol-bar)
      h(1.5pt)
      bar(day-avg(i, "a"), ev-bar)
    }),
    ..("M", "T", "W", "T", "F", "S", "S").map(s => text(size: 5.5pt, weight: "bold", fill: muted, s)),
  )
}

#let stat(label, value, fg, bg) = box(
  fill: bg, radius: 2pt, inset: (x: 5pt, y: 4pt),
  {
    text(size: 5.5pt, weight: "bold", fill: fg, spaced(amount: 0.14em, label))
    linebreak()
    text(size: 13pt, weight: "bold", fill: fg, value)
  },
)

#let bottom-row(height) = grid(
  columns: (1.5fr, 1.25fr, 0.95fr, 1.9fr),
  rows: height,
  column-gutter: 8pt,
  panel("MY VALUES THIS WEEK",
    stack(spacing: 6pt, ..values.enumerate().map(((n, v)) => grid(
      columns: (14pt, 1fr),
      text(weight: "bold", fill: blue, pad2(n + 1)), text(fill: body-ink, v))))),
  panel("P & A BY DAY", pa-chart),
  panel("AVERAGES", stack(spacing: 5pt,
    stat("PLEASURE", avg("p"), hol-ink, hol-bg),
    stat("ACHIEVEMENT", avg("a"), ev-ink, ev-bg))),
  panel("REFLECTION", {
    text(size: 5.8pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "WHAT LIFTED MY MOOD"))
    linebreak()
    text(fill: body-ink, reflection.helped)
    v(5pt)
    text(size: 5.8pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "WHAT GOT IN THE WAY"))
    linebreak()
    text(fill: body-ink, reflection.blocked)
  }),
)

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(10pt)
#tracker-grid(0.6in)
#v(9pt)
#bottom-row(1.4in)