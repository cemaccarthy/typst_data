// ============================================================================
//  THERAPEUTIC KETAMINE TRACKER — companion to the behavioural activation log
//  Font: Space Mono (Regular + Bold)          Page: A4, portrait
//
//  HOW TO USE
//  1. Fill in `course` (clinic, prescriber, route, start date, intentions).
//  2. Fill one entry per session in `sessions`. Any field left as `none`
//     prints as an empty box you can fill in by pen.
//  3. Add weekly questionnaire scores to `scores` (PHQ-9 and GAD-7).
//  4. Compile:  typst compile ketamine-tracker.typ
// ============================================================================

// ---- COURSE DETAILS (placeholders) -----------------------------------------
#let course = (
  clinic: "At home (prescribed)",
  route: "Intranasal",               // one of the `routes` below
  prescriber: "Dr. A. Rivera",
  route: "IV infusion",              // one of the `routes` below
  start: "Mon 07 Dec 2026",
  planned: 6,
  intentions: (
    "Lift the heaviness I wake up with",
    "Be more present with friends and family",
    "Get back to my morning walks",
  ),
)
#let routes = ("IV infusion", "IM injection", "Intranasal", "Oral / lozenge")

// ---- SESSIONS --------------------------------------------------------------
// dose: write it exactly as prescribed (left blank here on purpose).
// bp / hr: before → after.  mood & dissociation: 0–10.
#let sessions = (
  (date: "Mon 07 Dec", time: "10:00", dose: none,
   bp: ("126/80", "138/86"), hr: (72, 80), mood: (3, 5), dissoc: 6,
   effects: ("Nausea", "Dizziness"),
   note: "Felt far away, then calm. Tired after."),
  (date: "Thu 10 Dec", time: "10:00", dose: none,
   bp: ("124/78", "134/84"), hr: (70, 78), mood: (4, 6), dissoc: 5,
   effects: ("Dizziness",),
   note: "Less nausea. Clearer the next morning."),
  (date: "Mon 14 Dec", time: "10:00", dose: none,
   bp: ("122/80", "132/82"), hr: (68, 76), mood: (5, 7), dissoc: 5,
   effects: (),
   note: "Walked after lunch for the first time in weeks."),
  (date: "Thu 17 Dec", time: "10:00", dose: none,
   bp: (none, none), hr: (none, none), mood: (none, none), dissoc: none,
   effects: (), note: none),
  (date: "Mon 21 Dec", time: "10:00", dose: none,
   bp: (none, none), hr: (none, none), mood: (none, none), dissoc: none,
   effects: (), note: none),
  (date: "Wed 23 Dec", time: "10:00", dose: none,
   bp: (none, none), hr: (none, none), mood: (none, none), dissoc: none,
   effects: (), note: none),
)

#let side-effects = ("Nausea", "Dizziness", "Headache", "Blurred vision", "Anxiety", "Raised BP")

// ---- WEEKLY QUESTIONNAIRES (none = not done yet) ---------------------------
#let weeks = ("BASE", "W1", "W2", "W3", "W4", "W6", "W8")
#let scores = (
  phq9: (19, 15, 12, none, none, none, none),   // PHQ-9, 0–27 (depression)
  gad7: (15, 12, 10, none, none, none, none),   // GAD-7, 0–21 (anxiety)
)

// ============================================================================
//  DESIGN TOKENS (same as the behavioural activation tracker)
// ============================================================================
#let navy       = rgb("#1f355a")
#let blue       = rgb("#2c4f7f")
#let ink        = rgb("#2b2f36")
#let body-ink   = rgb("#4a4f57")
#let muted      = rgb("#9aa3b0")
#let grid-line  = rgb("#cdd3de")
#let dot        = rgb("#d3d8e1")
#let tint-bg    = rgb("#f4f6fa")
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
#set page(paper: "a4", margin: (x: 11mm, top: 10mm, bottom: 9mm), numbering: none)
#set text(font: "Space Mono", size: 6.6pt, fill: ink)
#set par(leading: 0.42em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.14em) = text(tracking: amount, s)
#let P(x, y) = (x * 1mm, y * 1mm)

#let checkbox(done) = box(
  width: 5.4pt, height: 5.4pt, radius: 1.3pt, baseline: 0.8pt,
  stroke: 0.6pt + ink,
  if done { align(center + horizon, box(width: 2.7pt, height: 2.7pt, radius: 0.6pt, fill: ink)) },
)

#let tag(bar, bg, content, width: 100%) = block(
  width: width, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.2pt + bar), inset: (left: 4pt, right: 3pt, y: 2.4pt), content)

// A fill-in field: small label + white box (blank when value is none)
#let field(label, value, w: 100%, fg: navy) = box(width: w, {
  text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, label))
  v(1.2pt, weak: true)
  box(width: 100%, height: 4.3mm, fill: white, stroke: 0.5pt + grid-line, radius: 1.5pt, inset: (x: 1.6mm),
    align(horizon, text(size: 6.4pt, weight: "bold", fill: fg, if value == none { "" } else { str(value) })))
})

// A 0–10 score box with coloured label
#let score(label, value, fg, bg) = box(baseline: 30%, {
  box(fill: bg, radius: (left: 1.5pt), inset: (x: 2.6pt, y: 2.3pt),
    text(size: 5.6pt, weight: "bold", fill: fg, label))
  box(width: 14pt, fill: white, stroke: 0.5pt + bg.darken(12%), radius: (right: 1.5pt), inset: (y: 2.3pt),
    align(center, text(size: 5.6pt, weight: "bold", fill: fg,
      if value == none { text(fill: white, "0") } else { pad2(value) })))
  h(1.5pt)
  text(size: 4.8pt, fill: muted, "/10")
})

#let dotted(body, inset: 3mm) = block(width: 100%, height: 100%, inset: inset, {
  place(top + left, dx: -inset, dy: -inset,
    rect(width: 100% + 2 * inset, height: 100% + 2 * inset, fill: dots, stroke: none))
  body
})

#let section-title(n, s) = block(width: 100%, above: 0pt, below: 2.2mm, {
  text(size: 7pt, weight: "bold", fill: blue, spaced(amount: 0.2em, pad2(n) + "  //  " + s))
  v(-3pt)
  line(length: 100%, stroke: 0.5pt + grid-line)
})

// ============================================================================
//  HEADER
// ============================================================================
#let legend-swatch(bar, bg) = box(baseline: 0.5pt, {
  box(width: 2.2pt, height: 7pt, fill: bar)
  box(width: 6pt, height: 7pt, fill: bg)
})
#let legend-pill(label, fg, bg) = box(baseline: 1pt, fill: bg, radius: 1.5pt, inset: (x: 2.5pt, y: 1.6pt),
  text(size: 5.8pt, weight: "bold", fill: fg, label))

#let done-count = sessions.filter(s => s.mood.at(1) != none).len()

#let header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 6.6pt, fill: muted, spaced(amount: 0.2em,
        "2026.12  //  THERAPEUTIC KETAMINE  //  SESSION " + pad2(done-count) + " OF " + pad2(course.planned)))
      v(-3pt)
      text(size: 28pt, weight: "bold", fill: navy, "Ketamine")
      h(9pt)
      text(size: 28pt, fill: blue, "Tracker")
    },
    box(inset: (bottom: 5pt), text(fill: muted, size: 6.4pt, {
      legend-swatch(ev-bar, ev-bg); h(3pt); [Session]; h(9pt)
      legend-swatch(hol-bar, hol-bg); h(3pt); [Side effect]; h(9pt)
      legend-pill("M", ev-ink, ev-bg); h(3pt); [Mood]; h(9pt)
      legend-pill("D", hol-ink, hol-bg); h(3pt); [Dissociation]
    })),
  )
  v(4pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.6pt + blue))
    place(top + left, dy: 0.3pt, rect(width: 22%, height: 2.6pt, fill: blue))
  })
}

// ============================================================================
//  01 · COURSE OVERVIEW
// ============================================================================
#let overview = grid(
  columns: (1fr, 1fr),
  column-gutter: 3mm,
  // left: details
  block(width: 100%, height: 30mm, stroke: 0.5pt + grid-line, fill: white, dotted({
    grid(columns: (1fr, 1fr), column-gutter: 2.5mm, row-gutter: 2mm,
      field("CLINIC", course.clinic),
      field("PRESCRIBER", course.prescriber),
      field("COURSE START", course.start),
      field("SESSIONS PLANNED", pad2(course.planned)),
    )
    v(2.4mm)
    text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "ROUTE"))
    v(1.6pt, weak: true)
    for r in routes {
      box({ checkbox(r == course.route); h(2pt); text(size: 6pt, fill: body-ink, r) })
      h(3.2mm)
    }
  })),
  // right: intentions
  block(width: 100%, height: 30mm, stroke: 0.5pt + grid-line, fill: white, dotted({
    text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "MY INTENTIONS FOR THIS COURSE"))
    v(2mm)
    stack(spacing: 1.9mm, ..range(4).map(i => grid(
      columns: (5mm, 1fr),
      text(weight: "bold", fill: blue, pad2(i + 1)),
      {
        if i < course.intentions.len() { tag(ev-bar, ev-bg, text(fill: ev-ink, course.intentions.at(i))) }
        else { block(inset: (top: 4pt), line(length: 100%, stroke: (paint: grid-line, thickness: 0.5pt, dash: "dotted"))) }
      },
    )))
  })),
)

// ============================================================================
//  02 · SESSION LOG — one card per session
// ============================================================================
#let session-card(i, s) = {
  let done = s.mood.at(1) != none
  grid(
    columns: 1fr,
    rows: (13pt, 1fr),
    stroke: (x, y) => if y == 0 { none } else { 0.5pt + grid-line },
    fill: (x, y) => if y == 0 { blue } else if done { white } else { tint-bg },
    inset: 0pt,
    // header bar
    block(width: 100%, height: 100%, inset: (x: 2.6mm), align(horizon, grid(
      columns: (auto, 1fr, auto), column-gutter: 2mm, align: horizon,
      text(size: 6.6pt, weight: "bold", fill: white, spaced(amount: 0.16em, "SESSION " + pad2(i + 1))),
      text(size: 6.2pt, fill: rgb("#c4d0e2"), s.date + "  ·  " + s.time),
      box(fill: if done { ev-bg } else { white.transparentize(80%) }, radius: 1.5pt, inset: (x: 3pt, y: 1.6pt),
        text(size: 5.2pt, weight: "bold", fill: if done { ev-ink } else { white }, if done { "DONE" } else { "UPCOMING" })),
    ))),
    dotted(inset: 2.6mm, {
      // vitals row
      grid(columns: (1.15fr, 1fr, 1fr, 0.8fr, 0.8fr), column-gutter: 1.8mm,
        field("DOSE", s.dose),
        field("BP BEFORE", s.bp.at(0)),
        field("BP AFTER", s.bp.at(1)),
        field("HR PRE", s.hr.at(0)),
        field("HR POST", s.hr.at(1)),
      )
      v(2.2mm)
      // mood & dissociation, one row
      grid(columns: (1fr, 1fr, 1fr), column-gutter: 1.8mm, align: left,
        { score("M", s.mood.at(0), ev-ink, ev-bg); v(1pt, weak: true); text(size: 5pt, fill: muted, "mood before") },
        { score("M", s.mood.at(1), ev-ink, ev-bg); v(1pt, weak: true); text(size: 5pt, fill: muted, "mood after") },
        { score("D", s.dissoc, hol-ink, hol-bg); v(1pt, weak: true); text(size: 5pt, fill: muted, "dissociation") },
      )
      v(1.8mm)
      // side effects checklist
      text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "SIDE EFFECTS"))
      v(1.4pt, weak: true)
      grid(columns: (1fr, 1fr, 1fr), row-gutter: 1.3mm,
        ..side-effects.map(e => {
          let hit = e in s.effects
          box({ checkbox(hit); h(2pt); text(size: 5.8pt, fill: if hit { hol-ink } else { body-ink }, weight: if hit { "bold" } else { "regular" }, e) })
        }),
      )
      v(1.8mm)
      // note
      text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "INTEGRATION NOTE"))
      v(1.4pt, weak: true)
      if s.note != none { tag(ev-bar, ev-bg, text(fill: ev-ink, s.note)) }
      else { block(inset: (top: 5pt), line(length: 100%, stroke: (paint: grid-line, thickness: 0.5pt, dash: "dotted"))) }
    }),
  )
}

#let session-grid(h) = grid(
  columns: (1fr, 1fr),
  rows: h,
  column-gutter: 3mm,
  row-gutter: 3mm,
  ..sessions.enumerate().map(((i, s)) => session-card(i, s)),
)

// ============================================================================
//  03 · PROGRESS — questionnaire chart + session-day checklist
// ============================================================================
#let score-chart(w, h) = box(width: w * 1mm, height: h * 1mm, {
  let (x0, y0) = (7, 2)
  let pw = w - x0 - 3
  let ph = h - y0 - 7
  let n = weeks.len()
  let X(i) = x0 + i / (n - 1) * pw
  let Y(v) = y0 + ph - v / 27 * ph
  // severity bands (PHQ-9): minimal <5, mild 5–9, moderate 10–14, mod-severe 15–19, severe 20+
  for (lo, hi, a) in ((0, 5, 96%), (5, 10, 92%), (10, 15, 88%), (15, 20, 84%), (20, 27, 80%)) {
    place(dx: x0 * 1mm, dy: Y(hi) * 1mm, rect(width: pw * 1mm, height: (Y(lo) - Y(hi)) * 1mm,
      fill: blue.transparentize(a), stroke: none))
  }
  for (v, t) in ((2.5, "minimal"), (7.5, "mild"), (12.5, "moderate"), (17.5, "mod-severe"), (23.5, "severe")) {
    place(dx: (x0 + pw - 16) * 1mm, dy: (Y(v) - 1.3) * 1mm, box(width: 15mm, align(right, text(size: 4.6pt, fill: muted, t))))
  }
  // axes and ticks
  place(line(start: P(x0, y0), end: P(x0, y0 + ph), stroke: 0.6pt + navy))
  place(line(start: P(x0, y0 + ph), end: P(x0 + pw, y0 + ph), stroke: 0.6pt + navy))
  for v in (0, 5, 10, 15, 20, 25) {
    place(dx: 0mm, dy: (Y(v) - 1.2) * 1mm, box(width: (x0 - 1.2) * 1mm, align(right, text(size: 4.8pt, fill: muted, str(v)))))
  }
  for (i, wk) in weeks.enumerate() {
    place(dx: (X(i) - 4) * 1mm, dy: (y0 + ph + 1.2) * 1mm, box(width: 8mm, align(center, text(size: 5pt, weight: "bold", fill: blue, wk))))
  }
  // series
  let series(vals, color, dash: none, below: false) = {
    let pts = vals.enumerate().filter(((i, v)) => v != none).map(((i, v)) => P(X(i), Y(v)))
    if pts.len() > 1 {
      place(curve(stroke: (paint: color, thickness: 1.2pt, dash: dash), curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
    }
    for (i, v) in vals.enumerate() {
      if v != none {
        place(dx: (X(i) - 1.1) * 1mm, dy: (Y(v) - 1.1) * 1mm, circle(radius: 1.1mm, fill: white, stroke: 1pt + color))
        place(dx: (X(i) - 3) * 1mm, dy: (Y(v) + if below { 1.4 } else { -4.6 }) * 1mm, box(width: 6mm, align(center, text(size: 5pt, weight: "bold", fill: color, str(v)))))
      } else {
        place(dx: (X(i) - 0.8) * 1mm, dy: (y0 + ph - 1.6) * 1mm, circle(radius: 0.8mm, fill: none, stroke: (paint: grid-line, thickness: 0.6pt, dash: "dotted")))
      }
    }
  }
  series(scores.gad7, hol-bar, dash: "dashed", below: true)
  series(scores.phq9, ev-bar)
})

#let checklist-item(t) = box({ checkbox(false); h(2.2pt); text(size: 6pt, fill: body-ink, t) })

#let progress = block(breakable: false, grid(
  columns: (1.55fr, 1fr),
  column-gutter: 3mm,
  block(width: 100%, height: 44mm, stroke: 0.5pt + grid-line, fill: white, dotted(inset: 2.6mm, {
    grid(columns: (1fr, auto), align: (left, right),
      { text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "WEEKLY SCORES")); h(4pt); text(size: 4.8pt, fill: muted, "shading = PHQ-9 severity") },
      {
        box(width: 8pt, height: 1.2pt, fill: ev-bar, baseline: -1.5pt); h(2pt); text(size: 5.2pt, fill: ev-ink, [PHQ-9 · depression])
        h(6pt)
        box(width: 8pt, height: 1.2pt, fill: hol-bar, baseline: -1.5pt); h(2pt); text(size: 5.2pt, fill: hol-ink, [GAD-7 · anxiety])
      },
    )
    v(1.2mm)
    layout(size => score-chart(size.width / 1mm, 33))
  })),
  block(width: 100%, height: 44mm, stroke: 0.5pt + grid-line, fill: white, dotted(inset: 2.6mm, {
    text(size: 5pt, weight: "bold", fill: blue, spaced(amount: 0.14em, "SESSION-DAY CHECKLIST"))
    v(2mm)
    stack(spacing: 2.1mm,
      checklist-item("Followed clinic's eating/drinking instructions"),
      checklist-item("Ride home arranged"),
      checklist-item("No driving for the rest of the day"),
      checklist-item("Calm space and music ready"),
      checklist-item("Intention set before the session"),
      checklist-item("Integration note written that evening"),
      checklist-item("Next session booked"),
    )
    v(1fr)
    text(size: 5pt, fill: muted, "Follow your prescriber's and clinic's instructions.")
  })),
))

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(4mm)
#section-title(1, "COURSE OVERVIEW")
#overview
#v(4mm)
#section-title(2, "SESSION LOG")
#session-grid(50mm)
#v(4mm)
#section-title(3, "PROGRESS")
#progress

// ============================================================================
//  PAGE 2 · BEFORE EVERY DOSE — read and tick through each time
// ============================================================================
// Fill these from your prescriber's instructions. none = blank line to fill by pen.
#let plan = (
  bp-max: none,            // e.g. "140/90" — don't dose above this
  food-hours: none,        // stop eating this many hours before
  drink-mins: none,        // stop drinking this many minutes before
  wait-mins: none,         // minutes between sprays, if more than one
  prescriber-phone: none,
  pharmacy-phone: none,
  support-person: none,
)

#let blank(v, w: 16mm) = box(width: w, baseline: 1.5pt, height: 10pt,
  stroke: (bottom: 0.6pt + navy), inset: (x: 1pt),
  align(center + bottom, text(size: 7.6pt, weight: "bold", fill: navy, if v == none { "" } else { str(v) })))

#let check-item(title, body: none, flag: false) = grid(
  columns: (5.5mm, 1fr), column-gutter: 1mm,
  box(inset: (top: 1pt), box(width: 8.4pt, height: 8.4pt, radius: 1.8pt, stroke: 0.9pt + if flag { hol-bar } else { ink })),
  {
    text(size: 8.4pt, weight: "bold", fill: if flag { hol-ink } else { navy }, title)
    if body != none { linebreak(); text(size: 7.3pt, fill: body-ink, body) }
  },
)

#let step-card(n, title, items, bar: blue) = block(width: 100%, breakable: false, stroke: 0.5pt + grid-line, {
  block(width: 100%, fill: bar, inset: (x: 3mm, y: 2.2mm), spacing: 0pt,
    grid(columns: (auto, 1fr), column-gutter: 2.5mm, align: horizon,
      text(size: 7pt, fill: white.transparentize(30%), pad2(n)),
      text(size: 8pt, weight: "bold", fill: white, spaced(amount: 0.16em, title))))
  block(width: 100%, inset: 3.4mm, spacing: 0pt, fill: dots,
    stack(spacing: 3.6mm, ..items))
})

#let page2-header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 6.6pt, fill: muted, spaced(amount: 0.2em, "2026.12  //  INTRANASAL KETAMINE AT HOME  //  READ EVERY TIME"))
      v(-3pt)
      text(size: 28pt, weight: "bold", fill: navy, "Before")
      h(9pt)
      text(size: 28pt, fill: blue, "Each Dose")
    },
    box(inset: (bottom: 5pt), text(fill: muted, size: 6.4pt, {
      box(baseline: 0.8pt, box(width: 6pt, height: 6pt, radius: 1.3pt, stroke: 0.7pt + ink)); h(3pt); [Check]; h(9pt)
      box(baseline: 0.8pt, box(width: 6pt, height: 6pt, radius: 1.3pt, stroke: 0.7pt + hol-bar)); h(3pt); [Stop sign]
    })),
  )
  v(4pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.6pt + blue))
    place(top + left, dy: 0.3pt, rect(width: 22%, height: 2.6pt, fill: blue))
  })
}

#pagebreak()
#page2-header
#v(3mm)
#tag(hol-bar, hol-bg, text(size: 7.6pt, fill: hol-ink,
  [*If any red item applies, don't dose today. Call your prescriber.* These checks follow your prescriber's instructions; where they differ, your prescriber's instructions win.]))
#v(4mm)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 4mm,
  // ---- left column ----
  stack(spacing: 4mm,
    step-card(1, "MEDICATIONS TODAY", (
      check-item("Skipped my stimulant",
        body: [No dextroamphetamine ER or IR today, as instructed.]),
      check-item("Skipped my pregabalin",
        body: [Morning and evening doses held, as instructed.]),
      check-item("Clonazepam only if my prescriber said so",
        body: [It can blunt ketamine and add to drowsiness.]),
      check-item("Other medications taken or held as instructed",
        body: [Ask about atomoxetine and propranolol if unsure: both affect heart rate and blood pressure.]),
      check-item("No alcohol, cannabis or other sedatives today", flag: true),
    )),
    step-card(2, "BLOOD PRESSURE CHECK", (
      check-item("Sat quietly for 5 minutes first",
        body: [Feet flat, back supported, cuff arm resting at heart level. No caffeine just before.]),
      check-item("Reading written down",
        body: [BP #blank(none, w: 18mm) #h(3mm) HR #blank(none, w: 12mm)]),
      check-item("If high, rested 5 minutes and measured again"),
      check-item([Not above #blank(plan.bp-max, w: 18mm) — if it is, don't dose], flag: true),
    )),
    step-card(3, "MY BODY", (
      check-item([No food for #blank(plan.food-hours, w: 9mm) h and no drinks for #blank(plan.drink-mins, w: 9mm) min],
        body: [Reduces nausea and vomiting.]),
      check-item("Used the bathroom"),
      check-item("Blew my nose gently",
        body: [Other nasal sprays used earlier, as my prescriber directed.]),
      check-item("Feeling well enough today",
        body: [Not dosing if I have a cold, blocked nose, chest pain, or feel unusually unwell.], flag: true),
    )),
  ),
  // ---- right column ----
  stack(spacing: 4mm,
    step-card(4, "MY SPACE & SUPPORT", (
      check-item("Comfortable place to sit back or lie down",
        body: [Blanket, eye mask, calm music, lights low.]),
      check-item("Water, tissues and a bowl or bag nearby, in case of nausea"),
      check-item([Someone home or reachable: #blank(plan.support-person, w: 28mm)]),
      check-item("Phone within reach, on Do Not Disturb"),
      check-item("No driving, work or big decisions for the rest of the day",
        body: [Not driving until the next day, after a night's sleep.], flag: true),
    )),
    step-card(5, "THE DOSE", (
      check-item("Right medication, right dose, as prescribed",
        body: [Checked the label and the device.]),
      check-item([Waited #blank(plan.wait-mins, w: 9mm) min between sprays, if more than one]),
      check-item("Intention set",
        body: [One sentence about what I hope to notice or let go of.]),
      check-item("Never an extra dose", flag: true),
    )),
    step-card(6, "AFTERWARDS", (
      check-item("Stayed sitting or lying until the effects passed",
        body: [Stand up slowly; dizziness is common.]),
      check-item("Checked blood pressure again, if my prescriber asked"),
      check-item("Filled in this session's card on page 1"),
    )),
    step-card(7, "GET HELP", bar: hol-bar, (
      check-item("Call 9-1-1 for chest pain, trouble breathing, fainting, a seizure, or severe headache", flag: true),
      check-item("Call or text 9-8-8 if I feel unsafe or have thoughts of suicide", flag: true),
      check-item([Prescriber #blank(plan.prescriber-phone, w: 32mm)]),
      check-item([Pharmacy #blank(plan.pharmacy-phone, w: 33mm)]),
    )),
  ),
)