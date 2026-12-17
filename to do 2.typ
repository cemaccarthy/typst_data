// ============================================================================
//  WEEKLY PLANNER — companion to the monthly calendar
//  Font: Space Mono (Regular + Bold)          Page: US Letter, landscape
//
//  HOW TO USE
//  1. Set `week-start` to the Sunday that begins your week.
//  2. Fill `days` — one entry per day, Sunday → Saturday. Each entry is a list
//     of items made with the helpers below:
//        holiday("Name")
//        event("Title", time: "2 PM")          // time is optional
//        todo("Task")   /  todo("Task", done: true)
//  3. Fill `focus`, `tasks` and `notes` for the bottom panels.
//  4. Compile:  typst compile --font-path fonts weekly-planner.typ
// ============================================================================

// ---- Item helpers ----------------------------------------------------------
#let holiday(text) = (kind: "holiday", text: text)
#let event(text, time: none) = (kind: "event", text: text, time: time)
#let todo(text, done: false) = (kind: "todo", text: text, done: done)

// ---- YOUR WEEK (placeholder plans) -----------------------------------------
#let week-start = datetime(year: 2027, month: 1, day: 17)  // a Sunday

#let days = (
  // Sunday
  (
    event("Farmers' Market", time: "10 AM"),
    todo("Meal prep for the week"),
    todo("Water plants", done: true),
  ),
  // Monday
  (
    holiday("Martin Luther King Jr. Day"),
    event("Brunch w/ Sam", time: "11 AM"),
    todo("Laundry"),
  ),
  // Tuesday
  (
    event("Team Stand-up", time: "9 AM"),
    event("Project Kickoff (Room 4B)", time: "1 PM"),
    todo("Send meeting notes"),
  ),
  // Wednesday
  (
    event("Yoga Class", time: "6 PM"),
    todo("Draft Q1 goals doc"),
    todo("Call the bank"),
  ),
  // Thursday
  (
    event("Dentist Appointment", time: "3 PM"),
    todo("Pick-up dry cleaning"),
  ),
  // Friday
  (
    event("Design Review", time: "10 AM"),
    event("Dinner Reservation", time: "7 PM"),
    todo("Submit timesheet"),
  ),
  // Saturday
  (
    event("Hike — Lynn Canyon", time: "9 AM"),
    todo("Grocery run"),
    todo("Clean desk"),
  ),
)

#let focus = (
  "Finish the Q1 goals draft",
  "Three workouts this week",
  "Read 50 pages",
)

#let tasks = (
  todo("Book flights for March", done: true),
  todo("Renew library books"),
  todo("Back up laptop"),
  todo("Reply to Alex re: weekend"),
  todo("Order printer ink"),
)

#let notes = [
  Try the new ramen place on Main St. \
  Ask about the conference budget.
]

// ============================================================================
//  DESIGN TOKENS (sampled from the monthly calendar)
// ============================================================================
#let navy       = rgb("#1f355a")   // big title word
#let blue       = rgb("#2c4f7f")   // header bar, rules, year, weekend dates
#let ink        = rgb("#2b2f36")   // weekday dates
#let body-ink   = rgb("#4a4f57")   // to-do text
#let muted      = rgb("#9aa3b0")   // meta line, legend, week tags
#let grid-line  = rgb("#cdd3de")   // cell borders
#let dot        = rgb("#d3d8e1")   // dotted background
#let weekend-bg = rgb("#f4f6fa")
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
#set text(font: "Space Mono", size: 7pt, fill: ink)
#set par(leading: 0.42em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let pad3(n) = if n < 10 { "00" + str(n) } else if n < 100 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.12em) = text(tracking: amount, s)

// Week-of-year (ISO-style, based on the Monday of the week)
#let monday = week-start + duration(days: 1)
#let iso-week = calc.floor((monday.ordinal() - monday.weekday() + 10) / 7)
#let week-end = week-start + duration(days: 6)
#let dates = range(7).map(i => week-start + duration(days: i))

#let mon-abbr(d) = upper(d.display("[month repr:short]"))

// ---- Item renderers ---------------------------------------------------------
#let checkbox(done) = box(
  width: 5.2pt, height: 5.2pt, radius: 1.3pt, baseline: 0.6pt,
  stroke: 0.6pt + ink,
  if done { align(center + horizon, box(width: 2.6pt, height: 2.6pt, radius: 0.6pt, fill: ink)) },
)

#let tag(bar, bg, content) = block(
  width: 100%, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.2pt + bar),
  inset: (left: 5pt, right: 4pt, y: 2.6pt),
  content,
)

#let render-item(it) = {
  if it.kind == "holiday" {
    tag(hol-bar, hol-bg, text(fill: hol-ink, weight: "bold", it.text))
  } else if it.kind == "event" {
    tag(ev-bar, ev-bg, text(fill: ev-ink, {
      if it.time != none { text(weight: "bold", it.time + " ") }
      it.text
    }))
  } else {
    grid(
      columns: (9pt, 1fr),
      checkbox(it.done),
      text(fill: if it.done { muted } else { body-ink },
        if it.done { strike(stroke: 0.5pt + muted, it.text) } else { it.text }),
    )
  }
}

// ---- Header -----------------------------------------------------------------
#let legend-swatch(bar, bg) = box(baseline: 0.5pt, {
  box(width: 2.2pt, height: 7pt, fill: bar)
  box(width: 6pt, height: 7pt, fill: bg)
})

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
        + "  //  DAYS " + pad3(week-start.ordinal()) + "–" + pad3(week-end.ordinal())))
      v(-3pt)
      text(size: 31pt, weight: "bold", fill: navy, "Week " + pad2(iso-week))
      h(12pt)
      text(size: 31pt, fill: blue, str(week-start.year()))
    },
    box(inset: (bottom: 6pt), text(fill: muted, size: 7.5pt, {
      legend-swatch(hol-bar, hol-bg); h(4pt); [Holiday]; h(14pt)
      legend-swatch(ev-bar, ev-bg); h(4pt); [Event]; h(14pt)
      checkbox(false); h(4pt); [To-Do]
    })),
  )
  v(2pt)
  // rule with thick accent segment, like the monthly page
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.6pt + blue))
    place(top + left, dy: 0.3pt, rect(width: 22%, height: 2.6pt, fill: blue))
  })
}

// ---- Day columns ------------------------------------------------------------
#let day-names = ("SUNDAY", "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY")

#let day-cell(i) = {
  let d = dates.at(i)
  let weekend = i == 0 or i == 6
  block(
    width: 100%, height: 100%, inset: (x: 5pt, top: 6pt, bottom: 5pt),
    {
      // dotted background
      place(top + left, dx: -5pt, dy: -6pt,
        rect(width: 100% + 10pt, height: 100% + 11pt, fill: dots, stroke: none))
      grid(
        columns: (1fr, auto),
        align: (left + bottom, right + horizon),
        text(size: 11pt, weight: "bold", fill: if weekend { blue } else { ink }, pad2(d.day())),
        if i == 1 { text(size: 5pt, fill: muted, "W" + pad2(iso-week)) },
      )
      v(3pt)
      stack(spacing: 4pt, ..days.at(i).map(render-item))
    },
  )
}

#let week-grid(height) = grid(
  columns: (1fr,) * 7,
  rows: (16pt, height),
  stroke: (x, y) => if y == 0 { (x: 0.5pt + rgb("#5b77a0")) } else { 0.5pt + grid-line },
  inset: 0pt,
  fill: (x, y) => if y == 0 { blue } else if x == 0 or x == 6 { weekend-bg } else { white },
  ..day-names.map(n => block(width: 100%, height: 100%,
    align(center + horizon, text(size: 6.8pt, weight: "bold", fill: white, spaced(amount: 0.14em, n))))),
  ..range(7).map(day-cell),
)

// ---- Bottom panels ------------------------------------------------------------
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

#let mini-month = {
  let first = datetime(year: week-start.year(), month: week-start.month(), day: 1)
  let offset = calc.rem(first.weekday(), 7)  // Sunday = 0
  let next = if first.month() == 12 { datetime(year: first.year() + 1, month: 1, day: 1) }
             else { datetime(year: first.year(), month: first.month() + 1, day: 1) }
  let ndays = int((next - first).days())
  let in-week(day) = {
    let d = datetime(year: first.year(), month: first.month(), day: day)
    d >= week-start and d <= week-end
  }
  grid(
    columns: (1fr,) * 7, row-gutter: 3.6pt, align: center,
    ..("S", "M", "T", "W", "T", "F", "S").map(s => text(size: 5.5pt, weight: "bold", fill: muted, s)),
    ..range(offset).map(_ => []),
    ..range(1, ndays + 1).map(day => if in-week(day) {
      box(fill: blue, radius: 1.5pt, outset: (x: 2pt, y: 1.6pt),
        text(size: 6pt, weight: "bold", fill: white, pad2(day)))
    } else {
      text(size: 6pt, fill: ink, pad2(day))
    }),
  )
}

#let bottom-row(height) = grid(
  columns: (1.35fr, 1.65fr, 1.65fr, 1fr),
  rows: height,
  column-gutter: 8pt,
  panel("WEEKLY FOCUS",
    stack(spacing: 6pt, ..focus.enumerate().map(((n, f)) => grid(
      columns: (14pt, 1fr),
      text(weight: "bold", fill: blue, pad2(n + 1)), text(fill: body-ink, f))))),
  panel("TO-DO", grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 6pt,
    ..tasks.map(render-item))),
  panel("NOTES", text(fill: body-ink, notes)),
  panel(upper(week-start.display("[month repr:long] [year]")), mini-month),
)

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(10pt)
#week-grid(4.72in)
#v(9pt)
#bottom-row(1.55in)