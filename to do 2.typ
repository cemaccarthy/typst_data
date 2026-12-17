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
  inset: (left: 5pt, right: 4