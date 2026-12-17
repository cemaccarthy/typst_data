// ═══════════════════════════════════════════════════════════════════════
//  MONTHLY CALENDAR TEMPLATE  ·  Typst  ·  US Letter (landscape)
//  Font: Space Mono (install it, or compile with --font-path <folder>)
// ═══════════════════════════════════════════════════════════════════════
//
//  HOW TO USE
//  1. Set `cal-year` and `cal-month` below. Dates, weekdays, week numbers
//     and the number of rows (5 or 6) are all worked out for you.
//  2. Add your entries to `cal-events`. Keys are the day of the month in
//     quotes ("1", "14", ...). A day can hold one tag or several in ( , ).
//
//  THE THREE TAGS
//     holiday[New Year's Day]                 red bar, bold
//     event[Date with Bri]                    blue bar
//     event(time: "2 PM")[Dr. Jalal Appt.]    blue bar with a time stamp
//     todo[Pick-up prescriptions]             empty checkbox
//     todo(done: true)[Pay rent]              ticked checkbox, struck out
//
//  Use `\` inside a tag to force a line break, e.g. event[Line one \ Line two]
// ═══════════════════════════════════════════════════════════════════════

#let cal-year  = 2027
#let cal-month = 1     // 1 = January … 12 = December

// ── Palette (matches the reference calendar) ───────────────────────────
#let navy        = rgb("#2c4f7f")
#let navy-deep   = rgb("#1d3557")
#let ink         = rgb("#2b2f36")
#let muted       = rgb("#9aa3b2")
#let rule        = rgb("#cdd3de")
#let weekend-bg  = rgb("#f4f6fa")
#let outside-bg  = rgb("#fafbfc")
#let holiday-fg  = rgb("#8f1d1d")
#let holiday-bar = rgb("#9b1c1c")
#let holiday-bg  = rgb("#f3e4e4")
#let event-fg    = rgb("#27399c")
#let event-bar   = rgb("#2338b5")
#let event-bg    = rgb("#e6e9f6")
#let todo-fg     = rgb("#3a3f47")

// ── Tags ───────────────────────────────────────────────────────────────
#let _tag(fg, bar, bg, weight, body) = block(
  width: 100%,
  fill: bg,
  radius: (right: 2pt),
  stroke: (left: 2.6pt + bar),
  inset: (left: 4pt, right: 3pt, y: 2.2pt),
  spacing: 3pt,
  text(fill: fg, weight: weight, body),
)

#let holiday(body) = _tag(holiday-fg, holiday-bar, holiday-bg, "bold", body)

#let event(time: none, body) = _tag(event-fg, event-bar, event-bg, "regular", {
  if time != none {
    text(weight: "bold", size: 0.92em)[#time]
    h(0.4em)
  }
  body
})

#let _checkbox(done) = box(
  width: 0.72em, height: 0.72em,
  stroke: 0.6pt + todo-fg,
  radius: 1pt,
  baseline: 0.08em,
  if done {
    place(center + horizon, line(start: (0%, 0%), end: (100%, 100%), stroke: 0.6pt + todo-fg))
    place(center + horizon, line(start: (100%, 0%), end: (0%, 100%), stroke: 0.6pt + todo-fg))
  },
)

#let todo(done: false, body) = block(
  width: 100%,
  inset: (left: 1pt, y: 1.6pt),
  spacing: 3pt,
  grid(
    columns: (auto, 1fr),
    column-gutter: 4pt,
    _checkbox(done),
    text(fill: if done { muted } else { todo-fg },
         if done { strike(body) } else { body }),
  ),
)

// ── Your entries for the month ─────────────────────────────────────────
//  (These are examples: replace them with your own.)
#let cal-events = (
  "1":  holiday[New Year's Day],
  "7":  todo[Pick-up Dextroamphetamine ER & Escitalopram Prescriptions],
  "9":  todo[Pick-up Dextroamphetamine IR Prescription],
  "13": event(time: "2 PM")[Dr. Jalal Appointment (Psychiatrist)],
  "14": (
    holiday[Valentine's Day],
    event[Date with Bri],
  ),
  "18": holiday[Martin Luther King Jr. Day],
  "21": todo[Pick-up Dextroamphetamine ER & Escitalopram Prescriptions],
  "26": (
    event(time: "9:30 AM")[Team sync],
    todo(done: true)[Pay rent],
    todo[Call pharmacy],
  ),
)

// ═══════════════════════════════════════════════════════════════════════
//  Layout: nothing below needs editing
// ═══════════════════════════════════════════════════════════════════════

#set document(title: "Calendar")
#set page(
  paper: "us-letter",
  flipped: true,
  margin: (x: 0.45in, top: 0.4in, bottom: 0.4in),
  numbering: none,
  header: none,
  footer: none,
)
#set text(font: "Space Mono", size: 6.8pt, fill: ink, lang: "en")
#set par(leading: 0.42em, justify: false)

#let month-names = ("January", "February", "March", "April", "May", "June",
  "July", "August", "September", "October", "November", "December")
#let day-names = ("Sunday", "Monday", "Tuesday", "Wednesday",
  "Thursday", "Friday", "Saturday")

#let first     = datetime(year: cal-year, month: cal-month, day: 1)
#let next-1st  = if cal-month == 12 { datetime(year: cal-year + 1, month: 1, day: 1) } else { datetime(year: cal-year, month: cal-month + 1, day: 1) }
#let n-days    = (next-1st - duration(days: 1)).day()
#let prev-last = first - duration(days: 1)
#let lead      = calc.rem(first.weekday(), 7)        // Sunday-first offset
#let n-weeks   = calc.ceil((lead + n-days) / 7)
#let pad2(n)   = if n < 10 { "0" + str(n) } else { str(n) }

// ISO-8601 week number of a date
#let iso-week(d) = {
  let thursday = d + duration(days: 4 - d.weekday())
  calc.floor((thursday.ordinal() - 1) / 7) + 1
}

// Dot-grid writing surface, drawn over a background colour
#let dots(bg) = tiling(size: (9pt, 9pt), {
  place(rect(width: 9pt, height: 9pt, fill: bg, stroke: none))
  place(dx: 4.1pt, dy: 4.1pt, circle(radius: 0.4pt, fill: rgb("#d3d9e3")))
})

// ── Header ─────────────────────────────────────────────────────────────
#let legend-swatch(bar, bg) = box(width: 9pt, height: 7pt, baseline: 0.5pt,
  fill: bg, stroke: (left: 2.6pt + bar))

#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  {
    text(size: 7pt, fill: muted, tracking: 0.18em)[
      #str(cal-year).#pad2(cal-month) #h(0.5em)\/\/#h(0.5em) #n-days DAYS
      #h(0.5em)\/\/#h(0.5em) WEEKS #pad2(iso-week(first))–#pad2(iso-week(next-1st - duration(days: 1)))
    ]
    v(-4pt)
    text(size: 30pt, weight: "bold", fill: navy-deep, tracking: -0.02em)[#month-names.at(cal-month - 1)]
    h(9pt)
    text(size: 30pt, weight: "regular", fill: navy)[#cal-year]
  },
  {
    set text(size: 7pt, fill: muted)
    legend-swatch(holiday-bar, holiday-bg); h(4pt); [Holiday]; h(14pt)
    legend-swatch(event-bar, event-bg); h(4pt); [Event]; h(14pt)
    _checkbox(false); h(4pt); [To-Do]
  },
)
#v(3pt)
#line(length: 100%, stroke: 0.6pt + navy)
#v(-6pt)
#line(length: 22%, stroke: 2.4pt + navy)
#v(1pt)

// ── Cells ──────────────────────────────────────────────────────────────
#let day-cell(num, col, inside, monday-week: none) = {
  let weekend = col == 0 or col == 6
  let bg = if not inside { outside-bg } else if weekend { weekend-bg } else { white }
  let num-fill = if not inside { rgb("#c9ced8") } else if weekend { navy } else { ink }
  grid.cell(
    fill: if inside { dots(bg) } else { bg },
    inset: (x: 5pt, top: 5pt, bottom: 4pt),
    {
      grid(
        columns: (1fr, auto),
        text(size: 10pt, weight: "bold", fill: num-fill)[#pad2(num)],
        if monday-week != none and inside {
          text(size: 5.5pt, fill: muted, tracking: 0.08em)[W#pad2(monday-week)]
        },
      )
      v(1.5pt)
      if inside {
        let items = cal-events.at(str(num), default: ())
        if type(items) != array { items = (items,) }
        for it in items { it }
      }
    },
  )
}

#let cells = ()
#for i in range(n-weeks * 7) {
  let col = calc.rem(i, 7)
  let n = i - lead + 1
  let (num, inside, date) = if n < 1 {
    (prev-last.day() + n, false, none)
  } else if n > n-days {
    (n - n-days, false, none)
  } else {
    (n, true, datetime(year: cal-year, month: cal-month, day: n))
  }
  let wk = if col == 1 and date != none { iso-week(date) } else { none }
  cells.push(day-cell(num, col, inside, monday-week: wk))
}

#block(height: 1fr, grid(
  columns: (1fr,) * 7,
  rows: (20pt,) + (1fr,) * n-weeks,
  stroke: 0.6pt + rule,
  inset: 0pt,
  ..day-names.enumerate().map(((i, d)) => grid.cell(
    fill: navy,
    stroke: (x: 0.6pt + navy-deep, y: 0.6pt + navy),
    align: center + horizon,
    text(size: 7.4pt, weight: "bold", fill: white, tracking: 0.14em, upper(d)),
  )),
  ..cells,
))
