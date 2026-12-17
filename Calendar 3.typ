// ── 1. PAGE SETUP ──────────────────────────────────────────
#set page(
  paper: "us-letter",
  flipped: true,        // Landscape fits 7 writable columns much better
  margin: (x: 0.8cm, y: 3cm),
)

// ── 2. TYPOGRAPHY ──────────────────────────────────────────
#set text(
  font: "Didact Gothic", // Swap for any installed font (e.g. "Inter", "IBM Plex Sans", "EB Garamond")
  size: 9pt,
  fill: rgb("#1f2328"),
)

#let tag(label, color) = block(
  below: 2.5pt,
  width: 100%,
  fill: color.lighten(85%),
  stroke: (left: 2pt + color),
  inset: (x: 3pt, y: 2pt),
)[#text(size: 7.5pt, fill: color.darken(25%))[#label]]

// Usage inside events dictionary:
// "12": (tag("Essay due", rgb("#b91c1c")), tag("Piano", rgb("#1d4ed8"))),

// ── 3. CALENDAR DATA ───────────────────────────────────────
#let month-title = "January 2027"
#let days-in-month = 31
// Starting weekday offset: 0 = Sun, 1 = Mon, 2 = Tue, 3 = Wed, 4 = Thu, 5 = Fri, 6 = Sat
#let start-day = 5 

// Add your entries here: ("day": (item1, item2, ...))
#let events = (
  "1":  ([*New Year's Day*], [Rest / reading]),
  "5":  ([9:30 AM — Dentist],),
  "12": ([Essay draft due], [18:00 — Piano practice]),
  "19": ([*Library books due*],),
  "24": ([Hardware order arrives],),
)

// ── 4. COLOR PALETTE ───────────────────────────────────────
#let accent = rgb("#2b4c7e")       // Header & highlights
#let border-color = rgb("#c8ced6") // Grid lines
#let weekend-bg = rgb("#f6f7f9")   // Subtle tint for Sat/Sun
#let muted-bg = rgb("#fafafa")     // Empty padding cells

// ── 5. HEADER ──────────────────────────────────────────────
#block(below: 12pt)[
  #text(size: 20pt, weight: "bold", fill: accent)[#month-title]
  #h(1fr)
  #text(size: 9pt, fill: gray)[#datetime.today().display("[year]-[month]-[day]")]
]

// ── 6. GRID GENERATION ─────────────────────────────────────
#let weekdays = ("Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday")

// Build header cells
#let header-cells = weekdays.map(d =>
  rect(
    width: 100%,
    height: 22pt,
    fill: accent,
    stroke: 0.5pt + accent,
    inset: (x: 6pt, y: 4pt),
  )[
    #align(center + horizon)[
      #text(fill: white, weight: "semibold", size: 8.5pt, tracking: 0.05em)[#upper(d)]
    ]
  ]
)

// Calculate total cells needed (rounded up to full weeks)
#let total-slots = calc.ceil((start-day + days-in-month) / 7) * 7

// Build day cells
#let day-cells = range(total-slots).map(i => {
  let day-num = i - start-day + 1
  let is-weekend = calc.rem(i, 7) == 0 or calc.rem(i, 7) == 6
  let is-valid-day = day-num >= 1 and day-num <= days-in-month

  if not is-valid-day {
    rect(
      width: 100%,
      height: 100%,
      fill: muted-bg,
      stroke: 0.5pt + border-color,
    )[]
  } else {
    let day-key = str(day-num)
    let day-events = events.at(day-key, default: ())

    rect(
      width: 100%,
      height: 100%,
      fill: if is-weekend { weekend-bg } else { white },
      stroke: 0.5pt + border-color,
      inset: 5pt,
    )[
      // Day number in top-left corner
      #text(
        size: 9.5pt,
        weight: "bold",
        fill: if is-weekend { accent } else { rgb("#333") },
      )[#day-num]

      #v(3pt)

      // Render each event in the box
      #for item in day-events [
        #block(
          below: 3pt,
          width: 100%,
          fill: rgb("#edf2f7"),
          inset: (x: 3pt, y: 2pt),
          radius: 2pt,
        )[
          #text(size: 7.5pt)[#item]
        ]
      ]
    ]
  }
})

// Determine number of week rows to fill the remaining page height evenly
#let num-weeks = int(total-slots / 7)

#grid(
  columns: (1fr,) * 7,
  rows: (22pt,) + (1fr,) * num-weeks,
  gutter: 0pt,
  ..header-cells,
  ..day-cells,
)