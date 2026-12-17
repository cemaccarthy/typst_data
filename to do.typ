// ============================================================
//  TASK/DECK — futuristic to-do console
//  Typst 0.13+ · Font: Space Mono (available in the Typst web
//  app; locally install it or compile with --font-path ./fonts)
//  Palette: red / blue / grey · dot-grid paper throughout
//  Edit the `tasks` array below — stats, progress and the
//  queue all recompute automatically.
// ============================================================

// ---------- palette ----------
#let ink        = rgb("#0E1116")  // page base
#let surface    = rgb("#161A21")  // panels
#let surface-2  = rgb("#1B2029")  // raised panels
#let line-col   = rgb("#2A3140")  // borders
#let dot-col    = rgb("#232936")  // page dots
#let dot-bright = rgb("#39415A")  // featured-panel dots
#let grey-hi    = rgb("#E7EAF0")  // primary text
#let grey-mid   = rgb("#9AA3B2")  // secondary text
#let grey-dim   = rgb("#707A8C")  // tertiary text
#let red-hot    = rgb("#FF3B4E")
#let red-deep   = rgb("#3A1119")
#let blue-elec  = rgb("#3E8BFF")
#let blue-ice   = rgb("#9CC3FF")
#let blue-deep  = rgb("#12233F")

// ---------- dot-grid tilings ----------
#let dot-page = tiling(size: (16pt, 16pt),
  box(width: 16pt, height: 16pt, fill: ink,
    align(center + horizon, circle(radius: 0.75pt, fill: dot-col))))
#let dot-note = tiling(size: (12pt, 12pt),
  box(width: 12pt, height: 12pt, fill: surface-2,
    align(center + horizon, circle(radius: 0.8pt, fill: dot-bright))))
#let dot-sketch = tiling(size: (14pt, 14pt),
  box(width: 14pt, height: 14pt, fill: surface-2,
    align(center + horizon, circle(radius: 0.9pt, fill: dot-bright))))

// ---------- global styles ----------
#set document(title: "TASK/DECK · Ops To-Do Console", author: "SYS.454")
#set page(paper: "a4", margin: (x: 14mm, top: 13mm, bottom: 13mm), fill: dot-page)
#set text(font: ("Space Mono", "DejaVu Sans Mono"), size: 9pt, fill: grey-hi, lang: "en")
#set par(leading: 0.62em, spacing: 0pt)
#set block(spacing: 0pt)

// ---------- data (edit me) ----------
#let tasks = (
  (id: "T-011", title: "Purge coolant loop · reactor bay 02", tag: "THERMAL",
   due: "06:00", pri: 1, status: "RUNNING", done: false,
   note: "Pressure delta 3.2 kPa · verify gauge before vent"),
  (id: "T-009", title: "Re-align docking clamp telemetry", tag: "NAV",
   due: "08:15", pri: 1, status: "QUEUED", done: false,
   note: "Clamp 7 drift +0.4° since last cycle"),
  (id: "T-015", title: "Patch airlock firmware to v9.4.1", tag: "SYSTEMS",
   due: "11:00", pri: 2, status: "QUEUED", done: false, note: none),
  (id: "T-016", title: "Inventory ration packs · storage B", tag: "LOGISTICS",
   due: "13:30", pri: 2, status: "QUEUED", done: false, note: none),
  (id: "T-012", title: "Rotate backup power cells", tag: "POWER",
   due: "15:45", pri: 3, status: "STANDBY", done: false, note: none),
  (id: "T-004", title: "Sync mission clock to beacon", tag: "COMMS",
   due: "04:10", pri: 2, status: "ARCHIVED", done: true, note: none),
  (id: "T-002", title: "Run hull integrity sweep · sector 7G", tag: "STRUCT",
   due: "02:30", pri: 1, status: "ARCHIVED", done: true, note: none),
)

#let timeline = (
  (t: "09:41", label: "", col: "red", now: true),
  (t: "11:00", label: "Airlock firmware v9.4.1", col: "blue", now: false),
  (t: "13:30", label: "Supply audit · storage B", col: "grey", now: false),
  (t: "15:45", label: "Backup cell rotation", col: "grey", now: false),
  (t: "18:00", label: "Cycle 51 debrief · ops", col: "blue", now: false),
  (t: "21:30", label: "Hull sweep · cycle 52 prep", col: "red", now: false),
)

// ---------- computed stats ----------
#let total   = tasks.len()
#let cleared = tasks.filter(t => t.done).len()
#let crit    = tasks.filter(t => t.pri == 1 and not t.done).len()
#let active  = total - cleared - crit
#let pct     = calc.round(cleared / total * 100)
#let pad(n)  = if n < 10 { "0" + str(n) } else { str(n) }
#let pri-col(p) = if p == 1 { red-hot } else if p == 2 { blue-elec } else { grey-mid }

// ---------- primitives ----------
#let barcode(h: 14pt, s: 1.0) = {
  let ws = (2, 1, 3, 1, 1, 2, 1, 3, 2, 1, 2, 2, 3, 1, 1, 2, 3, 1, 2, 1, 1, 3, 2, 1)
  stack(dir: ltr, spacing: 1.1pt * s, ..ws.enumerate().map(((i, w)) =>
    rect(width: w * 0.85pt * s, height: h,
      fill: if i == 4 { red-hot } else if i == 15 { blue-elec }
            else if calc.rem(i, 3) == 0 { grey-mid } else { grey-dim })))
}

#let led(col, label) = grid(columns: (auto, auto), column-gutter: 3.5pt, rows: 8pt,
  align(horizon, circle(radius: 2.4pt, fill: col)),
  align(horizon, text(6pt, tracking: 1pt, fill: grey-mid, label)))

#let dotmark = {
  let m = ((1, 0, 1, 0, 1), (0, 2, 0, 1, 0), (1, 0, 3, 0, 1), (0, 1, 0, 2, 0), (1, 0, 1, 0, 1))
  grid(columns: (3.2pt,) * 5, row-gutter: 1.6pt, column-gutter: 1.6pt,
    ..m.map(r => r.map(v => circle(radius: 1.2pt,
      fill: if v == 2 { red-hot } else if v == 3 { blue-elec }
            else if v == 1 { grey-mid } else { line-col }))).flatten())
}

#let check-box(done, col, s: 11pt) = {
  let k = s / 11pt
  box(width: s, height: s, {
    place(top + left, rect(width: s, height: s, radius: 1.5pt * k,
      fill: if done { blue-deep } else { none }, stroke: 0.9pt + col))
    if done {
      place(top + left, dx: 2.1pt * k, dy: 2.6pt * k, curve(
        fill: none,
        stroke: (paint: blue-ice, thickness: 1.4pt * k, cap: "round", join: "round"),
        curve.move((0pt, 2.6pt * k)),
        curve.line((2.7pt * k, 5.3pt * k)),
        curve.line((7.1pt * k, 0pt))))
    }
  })
}

#let tag-chip(tag) = box(fill: surface-2, stroke: 0.6pt + line-col, radius: 1.5pt,
  inset: (x: 4pt, y: 2pt), text(6pt, tracking: 1.1pt, fill: grey-mid, tag))

#let status-chip(s) = {
  let (col, bg) = if s == "RUNNING" { (red-hot, red-deep) }
    else if s == "QUEUED" { (blue-ice, blue-deep) }
    else if s == "STANDBY" { (grey-mid, none) }
    else { (grey-dim, surface-2) }
  box(stroke: 0.6pt + col, fill: bg, radius: 1.5pt, inset: (x: 4.5pt, y: 2.2pt),
    text(6pt, weight: 700, tracking: 1.2pt, fill: col, s))
}

// ---------- components ----------
#let task-row(t) = {
  let pc = if t.done { grey-dim } else { pri-col(t.pri) }
  let title-col = if t.done { grey-dim } else { grey-hi }
  rect(width: 100%, fill: if t.done { rgb("#12151C") } else { surface },
    stroke: (left: 2.5pt + pc, rest: 0.6pt + line-col),
    radius: (right: 2pt, left: 0pt), inset: (x: 8pt, y: 7pt), {
    grid(columns: (15pt, 1fr, auto), column-gutter: 8pt,
      align(horizon, check-box(t.done, if t.done { blue-elec } else { pri-col(t.pri) })),
      {
        grid(columns: (auto, 1fr, auto), column-gutter: 6pt,
          align(horizon, text(7pt, fill: grey-dim, t.id)),
          align(horizon, if t.done { strike(text(9.5pt, fill: title-col, t.title)) }
            else { text(9.5pt, fill: title-col, t.title) }),
          align(horizon, tag-chip(t.tag)))
        if t.note != none {
          v(2.5pt)
          text(7pt, fill: grey-mid)[#text(fill: pc)[>>] #t.note]
        }
      },
      align(horizon, stack(dir: ltr, spacing: 7pt,
        text(8pt, weight: 700,
          fill: if t.done { grey-dim } else if t.pri == 1 { red-hot } else { blue-ice },
          (if t.done { "LOG " } else { "DUE " }) + t.due),
        status-chip(t.status))))
  })
}

#let stat(label, value, col, sub) = rect(width: 100%, height: 22mm,
  fill: gradient.linear(surface-2, surface, angle: 180deg),
  stroke: (top: 2pt + col, rest: 0.6pt + line-col),
  radius: (bottom: 2pt, top: 0pt), inset: (x: 8pt, y: 6pt),
  stack(dir: ttb, spacing: 4pt,
    text(6.5pt, tracking: 1.8pt, fill: grey-mid, label),
    text(20pt, weight: 700, fill: col, value),
    text(6pt, tracking: 0.8pt, fill: grey-dim, sub)))

#let spark = {
  let hs = (4, 6, 5, 8, 7, 10, 9, 12, 8, 11, 7, 9)
  let mx = calc.max(..hs)
  stack(dir: ltr, spacing: 2pt, ..hs.map(h =>
    box(width: 3pt, height: 13pt,
      place(bottom + left, rect(width: 3pt, height: h * 1pt,
        fill: if h == mx { red-hot } else { blue-elec })))))
}

#let progress-bar = box(width: 100%, height: 5pt, {
  place(top + left, rect(width: 100%, height: 5pt, fill: rgb("#0B0E13"), stroke: 0.6pt + line-col))
  place(top + left, rect(width: pct * 1%, height: 5pt,
    fill: gradient.linear(blue-deep, blue-elec, blue-ice, angle: 90deg)))
  place(top + left, box(width: 100%, height: 5pt,
    grid(columns: (1fr, 1fr, 1fr, 1fr), rows: 5pt,
      ..(0, 1, 2).map(i => rect(width: 100%, height: 5pt, fill: none,
        stroke: (right: 0.6pt + ink, rest: none))), [])))
})

#let tl-row(i, e) = {
  let n = timeline.len()
  let col = if e.now { red-hot } else if e.col == "red" { red-hot }
    else if e.col == "blue" { blue-elec } else { grey-mid }
  (
    align(horizon + right, text(7.5pt, weight: 700, fill: col, e.t)),
    box(width: 12pt, height: 8.2mm, {
      if i == 0 {
        place(center + top, dy: 4.1mm, line(start: (0pt, 0pt), end: (0pt, 4.1mm), stroke: 0.6pt + line-col))
      } else if i == n - 1 {
        place(center + top, line(start: (0pt, 0pt), end: (0pt, 4.1mm), stroke: 0.6pt + line-col))
      } else {
        place(center + top, line(start: (0pt, 0pt), end: (0pt, 8.2mm), stroke: 0.6pt + line-col))
      }
      if e.now {
        place(center + horizon, circle(radius: 3pt, fill: ink, stroke: 1.1pt + red-hot))
        place(center + horizon, circle(radius: 1.1pt, fill: red-hot))
      } else {
        place(center + horizon, circle(radius: 2.2pt, fill: col, stroke: 0.6pt + ink))
      }
    }),
    align(horizon, if e.now {
      box(fill: red-deep, stroke: 0.6pt + red-hot, radius: 1.5pt, inset: (x: 5pt, y: 2.5pt),
        text(6.5pt, weight: 700, tracking: 1.2pt, fill: red-hot)[NOW · T+09:41])
    } else { text(7.5pt, fill: grey-hi, e.label) }),
  )
}

#let timeline-panel = rect(width: 100%, height: 68mm, fill: surface,
  stroke: 0.6pt + line-col, radius: 2pt, inset: 8pt, {
  grid(columns: (auto, 1fr, auto), column-gutter: 7pt, rows: 5mm,
    align(horizon, text(7.5pt, weight: 700, tracking: 1.8pt)[#text(fill: blue-elec)[//] TIMELINE]),
    align(horizon, line(length: 100%, stroke: 0.6pt + line-col)),
    align(horizon, text(6pt, tracking: 1.2pt, fill: grey-dim)[NEXT 12H]))
  v(2mm)
  grid(columns: (30pt, 12pt, 1fr), column-gutter: 5pt, row-gutter: 0pt, rows: 8.2mm,
    ..timeline.enumerate().map(((i, e)) => tl-row(i, e)).flatten())
})

#let screw = circle(radius: 1.6pt, fill: surface, stroke: 0.6pt + grey-dim)

#let notes-panel = rect(width: 100%, height: 68mm, fill: dot-note,
  stroke: 0.6pt + line-col, radius: 2pt, inset: 9pt, {
  grid(columns: (auto, 1fr, auto), column-gutter: 7pt, rows: 5mm,
    align(horizon, text(7.5pt, weight: 700, tracking: 1.8pt)[#text(fill: red-hot)[//] FIELD NOTES]),
    align(horizon, line(length: 100%, stroke: 0.6pt + line-col)),
    align(horizon, text(6pt, tracking: 1.2pt, fill: grey-dim)[LOG 03]))
  v(3mm)
  stack(dir: ttb, spacing: 7pt,
    text(7.5pt)[#text(fill: grey-dim)[08:52] #text(fill: blue-elec)[>>] #text(fill: grey-mid)[clamp 7 drift +0.1°/cycle]],
    text(7.5pt)[#text(fill: grey-dim)[09:05] #text(fill: blue-elec)[>>] #text(fill: grey-mid)[P1 work needs dual sign-off]],
    text(7.5pt)[#text(fill: grey-dim)[09:27] #text(fill: blue-elec)[>>] #text(fill: grey-mid)[spare cells in locker B-12]])
  place(bottom + right, dx: -1pt, dy: -2pt, rotate(-8deg,
    box(stroke: 1.1pt + red-hot, radius: 2pt, inset: (x: 6pt, y: 3.5pt),
      text(7.5pt, weight: 700, tracking: 1.8pt, fill: red-hot)[REV.C · CLEARED])))
  place(top + left, dx: -5pt, dy: -5pt, screw)
  place(top + right, dx: 5pt, dy: -5pt, screw)
  place(bottom + left, dx: -5pt, dy: 5pt, screw)
  place(bottom + right, dx: 5pt, dy: 5pt, screw)
})

#let section-head(title, note, accent) = grid(columns: (auto, auto, 1fr, auto),
  column-gutter: 7pt, rows: 6mm,
  align(horizon, rect(width: 3pt, height: 11pt, fill: accent)),
  align(horizon, text(9pt, weight: 700, tracking: 2pt, title)),
  align(horizon, line(length: 100%, stroke: 0.6pt + line-col)),
  align(horizon, text(6.5pt, tracking: 1.4pt, fill: grey-dim, note)))

#let legend-item(col, label) = grid(columns: (auto, auto), column-gutter: 5pt, rows: 12pt,
  align(horizon, rect(width: 6pt, height: 6pt, fill: col)),
  align(horizon, text(6.5pt, tracking: 1.2pt, fill: grey-mid, label)))

#let microbar(mode, manual: false) = grid(columns: (1fr, auto), rows: 8pt,
  grid(columns: (auto, auto), column-gutter: 7pt, rows: 8pt,
    align(horizon, rect(width: 5pt, height: 5pt, fill: red-hot)),
    align(horizon, text(6.5pt, tracking: 2pt, fill: grey-mid)[SYS.454 // #mode])),
  grid(columns: (auto, auto, auto, auto), column-gutter: 10pt, rows: 8pt,
    led(red-hot, "PWR"),
    led(if manual { grey-dim } else { blue-elec }, if manual { "INPUT" } else { "NET" }),
    led(grey-dim, "SYNC"),
    align(horizon, text(6.5pt, tracking: 1pt, fill: grey-mid)[THU 2026.12.17 · 09:41 UTC])))

#let chrome() = {
  place(top + left, dx: -9mm, dy: -8mm,
    square(size: 7mm, fill: none, stroke: (top: 1pt + red-hot, left: 1pt + red-hot, rest: none)))
  place(top + right, dx: 9mm, dy: -8mm,
    square(size: 7mm, fill: none, stroke: (top: 1pt + grey-dim, right: 1pt + grey-dim, rest: none)))
  place(top + left, dx: -9mm, dy: 272mm,
    square(size: 7mm, fill: none, stroke: (bottom: 1pt + grey-dim, left: 1pt + grey-dim, rest: none)))
  place(top + right, dx: 9mm, dy: 272mm,
    square(size: 7mm, fill: none, stroke: (bottom: 1pt + blue-elec, right: 1pt + blue-elec, rest: none)))
  place(top + right, dx: 10.5mm, dy: 60mm,
    rotate(90deg, text(6pt, tracking: 3pt, fill: grey-dim)[SECTOR 7G // RING C]))
  place(top + left, dx: -7.5mm, dy: 120mm,
    stack(dir: ttb, spacing: 4pt,
      rect(width: 3pt, height: 1.2pt, fill: red-hot),
      rect(width: 3pt, height: 1.2pt, fill: line-col),
      rect(width: 3pt, height: 1.2pt, fill: line-col)))
}

#let footer-bar() = grid(columns: (auto, 1fr, auto), column-gutter: 12pt, rows: 12pt,
  grid(columns: (auto, auto), column-gutter: 7pt, rows: 12pt,
    align(horizon, barcode(h: 7pt, s: 0.8)),
    align(horizon, text(6pt, fill: grey-dim)[UID 454-77-C51])),
  grid(columns: (1fr, auto, 1fr), column-gutter: 9pt, rows: 12pt,
    align(horizon, line(length: 100%, stroke: 0.6pt + line-col)),
    align(horizon, text(6pt, tracking: 3pt, fill: grey-dim)[END OF LINE]),
    align(horizon, line(length: 100%, stroke: 0.6pt + line-col))),
  align(horizon, context text(6.5pt, fill: grey-mid)[PAGE #text(fill: blue-elec, counter(page).display("01 / 02", both: true))]))

#let pri-dot(col, label) = grid(columns: (auto, auto), column-gutter: 2.5pt, rows: 10pt,
  align(horizon, circle(radius: 2.6pt, fill: none, stroke: 0.8pt + col)),
  align(horizon, text(5.5pt, fill: grey-dim, label)))

#let blank-slot(n) = rect(width: 100%, height: 10mm, fill: surface,
  stroke: (left: 2.5pt + line-col, rest: 0.6pt + line-col),
  radius: (right: 2pt, left: 0pt), inset: (x: 8pt, y: 0pt),
  align(horizon, grid(columns: (14pt, 30pt, 1fr, 78pt, 42pt), column-gutter: 8pt,
    align(horizon, check-box(false, grey-dim)),
    align(horizon, text(7.5pt, fill: grey-dim, "T-0" + str(n))),
    align(horizon, line(length: 100%, stroke: (paint: grey-dim, thickness: 0.8pt, dash: "dotted"))),
    align(horizon, stack(dir: ltr, spacing: 7pt,
      pri-dot(red-hot, "P1"), pri-dot(blue-elec, "P2"), pri-dot(grey-mid, "P3"))),
    align(horizon, text(6.5pt, fill: grey-dim)[DUE #text(fill: grey-mid)[\_\_:\_\_]]))))

#let sketch-panel = rect(width: 100%, height: 70mm, fill: dot-sketch,
  stroke: 0.6pt + line-col, radius: 2pt, inset: 9pt, {
  place(top + left, box(fill: surface, stroke: 0.6pt + line-col, radius: 1.5pt,
    inset: (x: 5pt, y: 2.5pt), text(6.5pt, tracking: 1.4pt, fill: grey-mid)[SKETCH / DIAGRAM]))
  place(bottom + right, text(6pt, tracking: 1pt, fill: grey-dim)[GRID 14PT · FREE SCALE])
  place(center + horizon, circle(radius: 7pt, fill: none,
    stroke: (paint: grey-dim, thickness: 0.6pt, dash: "dashed")))
  place(center + horizon, line(length: 20pt, stroke: 0.6pt + grey-dim))
  place(center + horizon, line(start: (0pt, -10pt), end: (0pt, 10pt), stroke: 0.6pt + grey-dim))
  place(top + left, dx: -4pt, dy: -4pt,
    square(size: 5mm, fill: none, stroke: (top: 0.9pt + blue-elec, left: 0.9pt + blue-elec, rest: none)))
  place(top + right, dx: 4pt, dy: -4pt,
    square(size: 5mm, fill: none, stroke: (top: 0.9pt + blue-elec, right: 0.9pt + blue-elec, rest: none)))
  place(bottom + left, dx: -4pt, dy: 4pt,
    square(size: 5mm, fill: none, stroke: (bottom: 0.9pt + blue-elec, left: 0.9pt + blue-elec, rest: none)))
  place(bottom + right, dx: 4pt, dy: 4pt,
    square(size: 5mm, fill: none, stroke: (bottom: 0.9pt + blue-elec, right: 0.9pt + blue-elec, rest: none)))
})

#let sign-box(label) = rect(width: 100%, height: 14mm, fill: surface,
  stroke: 0.6pt + line-col, radius: 2pt, inset: 7pt, {
  text(6pt, tracking: 1.6pt, fill: grey-mid, label)
  place(bottom + left, line(length: 100%, stroke: (paint: grey-dim, thickness: 0.8pt, dash: "dotted")))
})

// ============================================================
//  PAGE 01 — OPS DASHBOARD
// ============================================================
#chrome()
#microbar("OPS-CONSOLE")
#v(3mm)
#grid(columns: (auto, 1fr, auto), column-gutter: 9pt,
  align(horizon, dotmark),
  stack(dir: ttb, spacing: 5pt,
    text(30pt, weight: 700)[TASK#text(fill: blue-elec)[/]DECK#h(5pt)#box(width: 8pt, height: 21pt, fill: red-hot)],
    text(7pt, tracking: 2.2pt, fill: grey-mid)[ORBITAL OPS CONSOLE · CYCLE 51 · SECTOR 7G]),
  align(horizon, stack(dir: ttb, spacing: 4pt,
    align(right, barcode(h: 14pt)),
    align(right, text(6pt, fill: grey-dim)[UID 454-77-C51 · REV C]))))
#v(3mm)
#rect(width: 100%, height: 2.5pt, fill: gradient.linear(blue-elec, red-hot, angle: 90deg))
#v(1.5pt)
#rect(width: 100%, height: 0.6pt, fill: line-col)
#v(4mm)
#grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 4mm,
  stat("TOTAL", pad(total), grey-hi, "IN QUEUE"),
  stat("CRITICAL", pad(crit), red-hot, "P1 · OPEN"),
  stat("ACTIVE", pad(active), blue-elec, "P2+P3 · OPEN"),
  stat("CLEARED", pad(cleared), grey-mid, "ARCHIVED"))
#v(3mm)
#rect(width: 100%, height: 11mm, fill: surface, stroke: 0.6pt + line-col, radius: 2pt,
  inset: (x: 9pt, y: 0pt), align(horizon, grid(columns: (auto, 1fr, auto), column-gutter: 12pt,
    grid(columns: (auto, auto), column-gutter: 7pt, rows: 16pt,
      align(horizon, text(6.5pt, tracking: 1.6pt, fill: grey-mid)[COMPLETION]),
      align(horizon, text(13pt, weight: 700, fill: blue-elec, str(pct) + "%"))),
    align(horizon, progress-bar),
    grid(columns: (auto, auto), column-gutter: 7pt, rows: 16pt,
      align(horizon, spark),
      align(horizon, text(6pt, tracking: 1pt, fill: grey-dim)[LOAD/12H])))))
#v(4mm)
#grid(columns: (auto, auto, auto, 1fr, auto), column-gutter: 12pt, rows: 12pt,
  legend-item(red-hot, "P1 CRITICAL"),
  legend-item(blue-elec, "P2 ACTIVE"),
  legend-item(grey-mid, "P3 STANDBY"),
  align(horizon, line(length: 100%, stroke: 0.6pt + line-col)),
  grid(columns: (auto, auto, auto, auto), column-gutter: 5pt, rows: 12pt,
    align(horizon, check-box(true, blue-elec, s: 9pt)),
    align(horizon, text(6.5pt, tracking: 1pt, fill: grey-mid)[CLEARED]),
    align(horizon, check-box(false, grey-dim, s: 9pt)),
    align(horizon, text(6.5pt, tracking: 1pt, fill: grey-mid)[OPEN])))
#v(4mm)
#section-head([#text(fill: red-hot)[//] TASK QUEUE],
  [#pad(total) ENTRIES · #pad(cleared) CLEARED], red-hot)
#v(2.5mm)
#stack(dir: ttb, spacing: 1.6mm, ..tasks.map(t => task-row(t)))
#v(5mm)
#grid(columns: (1.15fr, 1fr), column-gutter: 5mm, timeline-panel, notes-panel)
#v(1fr)
#footer-bar()

// ============================================================
//  PAGE 02 — MANUAL FIELD SHEET
// ============================================================
#pagebreak()
#chrome()
#microbar("FIELD-SHEET", manual: true)
#v(3mm)
#grid(columns: (auto, 1fr, auto), column-gutter: 9pt,
  align(horizon, dotmark),
  stack(dir: ttb, spacing: 5pt,
    text(24pt, weight: 700)[MANUAL ENTRY#h(5pt)#box(width: 7pt, height: 17pt, fill: red-hot)],
    text(7pt, tracking: 2.2pt, fill: grey-mid)[WRITE-IN QUEUE · CYCLE 52 · BLOCK CAPS PLEASE]),
  align(horizon, stack(dir: ttb, spacing: 4pt,
    align(right, barcode(h: 12pt)),
    align(right, text(6pt, fill: grey-dim)[SHEET 02 · FIELD]))))
#v(3mm)
#rect(width: 100%, height: 2.5pt, fill: gradient.linear(blue-elec, red-hot, angle: 90deg))
#v(1.5pt)
#rect(width: 100%, height: 0.6pt, fill: line-col)
#v(4mm)
#section-head([#text(fill: blue-elec)[//] OPEN SLOTS],
  [T-017 >> T-026 · CIRCLE PRIORITY], blue-elec)
#v(2.5mm)
#stack(dir: ttb, spacing: 1.4mm, ..range(17, 27).map(n => blank-slot(n)))
#v(5mm)
#sketch-panel
#v(5mm)
#grid(columns: (1fr, 1fr, auto), column-gutter: 5mm,
  sign-box("OPERATOR SIGN-OFF"),
  sign-box("SUPERVISOR SIGN-OFF"),
  rect(height: 14mm, fill: red-deep, stroke: 0.9pt + red-hot, radius: 2pt,
    inset: (x: 10pt, y: 0pt), align(horizon, stack(dir: ttb, spacing: 3pt,
      text(7.5pt, weight: 700, tracking: 1.6pt, fill: red-hot)[PENDING REVIEW],
      text(5.5pt, tracking: 1pt, fill: grey-mid)[STAMP ON COMPLETION]))))
#v(1fr)
#footer-bar()
