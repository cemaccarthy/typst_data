// ── 1. PAGE SETUP ──────────────────────────────────────────
#set page(
  paper: "us-letter",
  flipped: true,        // Landscape fits 7 writable columns comfortably
  margin: (x: 1.3cm, y: 2.5cm),
)

// ── 2. TYPOGRAPHY ──────────────────────────────────────────
#set text(
  font: "Space Mono", // Swap for "Inter", "IBM Plex Sans", "EB Garamond", etc.
  size: 9pt,
  fill: rgb("#1f2328"),
)

// ── 3. COLOR PALETTE ───────────────────────────────────────
#let accent = rgb("#2b4c7e")        // Header & weekend numbers
#let border-color = rgb("#c8ced6")  // Grid lines
#let weekend-bg = rgb("#f6f7f9")    // Subtle tint for Sat/Sun
#let muted-bg = rgb("#fafafa")      // Empty padding cells

#let holiday-color = rgb("#991b1b") // Deep red for holidays
#let event-color = rgb("#1e40af")   // Cobalt blue for scheduled events

// ── 4. ENTRY TAG HELPERS ───────────────────────────────────
// Highlighted banner for holidays
#let holiday(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: holiday-color.lighten(88%),
  stroke: (left: 2pt + holiday-color),
  inset: (x: 3.5pt, y: 2pt),
  radius: (right: 2pt),
)[#text(size: 7.5pt, weight: "bold", fill: holiday-color.darken(10%))[#label]]

// Soft tinted pill for scheduled events
#let event(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: event-color.lighten(90%),
  stroke: (left: 2pt + event-color),
  inset: (x: 3.5pt, y: 2pt),
  radius: (right: 2pt),
)[#text(size: 7.5pt, fill: event-color.darken(15%))[#label]]

// Transparent background, no highlight for daily tasks / to-dos
#let todo(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: none,
  inset: (x: 1pt, y: 1pt),
)[#text(size: 7.5pt, fill: rgb("#1f2328"))[☐ #label]]

// ── 5. CALENDAR DATA ───────────────────────────────────────
#let month-title = "January 2027"
#let days-in-month = 31
// Starting weekday offset: 0 = Sun, 1 = Mon, 2 = Tue, 3 = Wed, 4 = Thu, 5 = Fri, 6 = Sat
#let start-day = 5

// Mix holidays, events, and to-dos freely inside each day's tuple
#let entries = (
  "1": (
    holiday("New Year's Day"),
  ),
  "7": (
    todo("Pick-up Dextroamphetamine ER & Escitalopram Prescriptions"),
  ),
  "9": (
    todo("Pick-up Dextroamphetamine IR Prescription")
  )
  "13": (
    event("Dr. Jalal Appointment (Psychiatrist) at 2 PM"),
  ),
  "14": (
    holiday("Valentines Day"),
    event("Date with Bri"),
  ),
  "21": (
    todo("Pick-up Dextroamphetamine ER & Escitalopram Prescriptions")
  ),
  "23": (
  
)
)

// ── 6. HEADER ──────────────────────────────────────────────
#block(below: 12pt)[
  #text(size: 20pt, weight: "bold", fill: accent)[#month-title]
  #h(1fr)
  #text(size: 8pt, fill: gray)[
    #box(width: 8pt, height: 8pt, fill: holiday-color.lighten(88%), stroke: (left: 2pt + holiday-color)) Holiday
    #h(10pt)
    #box(width: 8pt, height: 8pt, fill: event-color.lighten(90%), stroke: (left: 2pt + event-color)) Event
    #h(10pt)
    ☐ To-Do
  ]
]

// ── 7. GRID GENERATION ─────────────────────────────────────
#let weekdays = ("Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday")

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

#let total-slots = calc.ceil((start-day + days-in-month) / 7) * 7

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
    let day-items = entries.at(day-key, default: ())

    rect(
      width: 100%,
      height: 100%,
      fill: if is-weekend { weekend-bg } else { white },
      stroke: 0.5pt + border-color,
      inset: 5pt,
    )[
      #text(
        size: 9.5pt,
        weight: "bold",
        fill: if is-weekend { accent } else { rgb("#333") },
      )[#day-num]

      #v(3pt)

      #for item in day-items [
        #item
      ]
    ]
  }
})

#let num-weeks = int(total-slots / 7)

#grid(
  columns: (1fr,) * 7,
  rows: (22pt,) + (1fr,) * num-weeks,
  gutter: 0pt,
  ..header-cells,
  ..day-cells,
)