// HOURS COMPARED - A4
// Change the numbers here and every chart redraws.
#let hour-options   = (8, 12, 16, 20, 24, 28, 30)  // keep seven
#let pwd            = 2662   // PWD for both of us, per month
#let hourly-wage    = 18.25  // before deductions
#let rent           = 1774   // one bedroom, Surrey
#let living         = 926    // food, utilities, household
#let pwd-limit      = 32400  // yearly earnings limit, both on PWD (2026)
#let rent-options   = (1500, 1650, 1774, 1900, 2050, 2200)

// ---------- Sums ----------
#let costs = rent + living
#let calc-for(h) = {
  let job = hourly-wage * h * 52 / 12
  // CPP (5.75% above $3,500/year) and EI (1.64%), 2027 rates
  let ded = calc.round(calc.max(0, job - 3500 / 12) * 0.0575 + job * 0.0164)
  (h: h, job: job, ded: ded, net: job - ded, total: pwd + job,
   take: pwd + job - ded, extra: pwd + job - ded - costs)
}
#let data = hour-options.map(calc-for)
#let first = data.first()
#let last = data.last()

// ---------- Colours ----------
#let navy = rgb("#1D3557")
#let steel = rgb("#2C4F7F")
#let body = rgb("#3A3F47")
#let muted = rgb("#6F7785")
#let rule = rgb("#CDD3DE")
#let red = rgb("#9B1C1C")
#let blue = rgb("#2338B5")
#let orange = rgb("#B8560F")
#let green = rgb("#1C6B3C")
#let grey = rgb("#9AA3B2")
#let ramp = gradient.linear(rgb("#9DB4D3"), rgb("#2C4F7F"), rgb("#14263F"))
#let shade(i) = ramp.sample(100% * i / (data.len() - 1))

// ---------- Helpers ----------
#let money(n) = {
  let s = str(calc.abs(calc.round(n)))
  let out = ""
  for (i, c) in s.clusters().enumerate() {
    if i > 0 and calc.rem(s.len() - i, 3) == 0 { out += "," }
    out += c
  }
  (if calc.round(n) < 0 { "−" } else { "" }) + "$" + out
}
#let pct(n) = str(calc.round(n * 100)) + "%"
#let dots = tiling(size: (9pt, 9pt), {
  place(rect(width: 9pt, height: 9pt, fill: white))
  place(dx: 4pt, dy: 4pt, circle(radius: .3pt, fill: rule))
})
#let mesh = tiling(size: (9pt, 9pt), {
  place(rect(width: 9pt, height: 9pt, fill: rgb("#F3F5F9")))
  place(line(length: 9pt, stroke: .8pt + white))
  place(line(length: 9pt, angle: 90deg, stroke: .8pt + white))
})
#let small(c, t, w: "regular") = text(size: 8pt, fill: c, weight: w, t)
#let key(c, t) = box[#box(baseline: 1pt, width: 11pt, height: 8pt, fill: c.lighten(86%), stroke: (left: 4pt + c))#h(5pt)#small(muted, t)]
#let keys(..k) = block(above: 0pt, below: 10pt, k.pos().map(x => key(..x)).join(h(14pt)))
#let title(t, note) = block(above: 24pt, below: 10pt)[
  #text(size: 13pt, weight: "bold", fill: navy, t)
  #v(-5pt)
  #text(size: 9pt, note)]
#let head(..t) = table.header(..t.pos().map(x =>
  table.cell(fill: steel, text(fill: white, weight: "bold", size: 8pt, tracking: .6pt, upper(x)))))
#let masthead(kicker, bold, light) = [
  #text(size: 8pt, tracking: 1.4pt, fill: muted, kicker)
  #v(-5pt)
  #text(size: 30pt, fill: navy, weight: "bold", bold) #text(size: 30pt, fill: steel, light)
  #v(-3pt)
  #line(length: 100%, stroke: .6pt + navy)
  #v(-9.6pt)
  #line(length: 22%, stroke: 2.4pt + steel)
  #v(-4pt)
]
// Text centred on (x, y), or starting/ending there
#let at(x, y, t, a: center) = {
  let w = 160pt
  let dx = if a == center { x - w / 2 } else if a == right { x - w } else { x }
  place(dx: dx, dy: y - 8pt, box(width: w, height: 16pt, align(a + horizon, t)))
}
#let W = 510pt   // chart width
#let L = 42pt    // room for the $ labels

// Plot frame: background, gridlines, $ labels. Returns content.
#let frame(w, h, top, step) = {
  place(dx: L, rect(width: w, height: h, fill: dots, stroke: .6pt + rule))
  for v in range(0, int(top) + 1, step: step) {
    let y = h - h * v / top
    place(line(start: (L, y), end: (L + w, y), stroke: .5pt + rule))
    at(L - 6pt, y, small(muted, money(v)), a: right)
  }
}
#let path(pts, c, t: 2pt, dash: none) = place(curve(
  stroke: (paint: c, thickness: t, dash: dash, cap: "round", join: "round"),
  curve.move(pts.first()), ..pts.slice(1).map(p => curve.line(p))))
#let dot(p, c) = place(dx: p.at(0) - 3.2pt, dy: p.at(1) - 3.2pt, circle(radius: 3.2pt, fill: c, stroke: 1.2pt + white))

// ---------- Page setup ----------
#set document(title: "Hours Compared")
#set page(paper: "a4", margin: (x: 15mm, top: 15mm, bottom: 15mm),
  footer: context small(muted)[Estimates in CAD. Income tax not included. #h(1fr) #counter(page).display() / #counter(page).final().first()])
#set text(font: "Space Mono", size: 10pt, fill: body)
#set par(leading: .5em)
#set table(stroke: .6pt + rule, inset: (x: 7pt, y: 8.5pt), fill: (x, y) => if y > 0 { dots })

// ==================== 1. OVERVIEW ====================
#masthead([#first.h TO #last.h HOURS A WEEK \/\/ PER MONTH \/\/ CAD], "Hours", "Compared")

#title[All the options][Each extra 4 hours a week adds about *#money((last.extra - first.extra) / (last.h - first.h) * 4)* a month after CPP and EI.]
#table(
  columns: (1fr,) * 7,
  align: (x, y) => horizon + if x == 0 { center } else { right },
  head("Hours", "Job pay", "CPP + EI", "PWD", "Take-home", "Costs", "Extra"),
  ..data.map(d => (
    table.cell(fill: mesh, text(weight: "bold", fill: navy, str(d.h))),
    money(d.job), money(-d.ded), money(pwd), money(d.take), money(-costs),
    table.cell(fill: blue.lighten(88%), text(weight: "bold", fill: blue, money(d.extra))),
  )).flatten())

#title[Income against rent and living costs][The shaded gap is your extra money, and the blue line shows it growing. It sits right on your job pay because PWD (#money(pwd)) covers all but #money(costs - pwd) of your costs.]
#let line-chart = {
  let (h, top) = (315pt, 5400)
  let w = W - L - 112pt
  let X(d) = L + 24pt + (w - 52pt) * (d.h - first.h) / (last.h - first.h)
  let Y(v) = h - h * v / top
  box(width: W, height: h + 34pt, {
    frame(w, h, top, 1000)
    let up = data.map(d => (X(d), Y(d.take)))
    place(polygon(fill: blue.transparentize(90%), ..up, (X(last), Y(costs)), (X(first), Y(costs))))
    for (v, c, dash, t) in ((costs, navy, "dashed", "Rent + living"), (rent, red, none, "Rent"), (living, orange, none, "Living costs")) {
      place(line(start: (L, Y(v)), end: (L + w, Y(v)), stroke: (paint: c, thickness: 1.8pt, dash: dash)))
      at(L + w + 6pt, Y(v), small(c, w: "bold", t + " " + money(v)), a: left)
    }
    let extra = data.map(d => (X(d), Y(d.extra)))
    path(data.map(d => (X(d), Y(d.net))), green.lighten(55%), t: 8pt)
    path(up, steel, t: 2.4pt)
    path(extra, blue, t: 2.4pt)
    for (i, d) in data.enumerate() {
      // labels lean apart when two points are close together
      let close(j) = j >= 0 and j < data.len() and calc.abs((X(data.at(j)) - X(d)) / 1pt) < 36
      let (side, dx) = if close(i + 1) { (right, 6pt) } else if close(i - 1) { (left, -8pt) } else { (center, 0pt) }
      dot(up.at(i), steel)
      dot(extra.at(i), blue)
      at(X(d) + dx, Y(d.take) - 13pt, small(steel, w: "bold", money(d.take)), a: side)
      // above the line, unless a cost line is in the way
      let ly = Y(d.extra) - 15pt
      if (rent, living, costs).any(v => calc.abs((ly - Y(v)) / 1pt) < 9) { ly = Y(d.extra) + 14pt }
      at(X(d) + dx, ly, small(blue, w: "bold", box(fill: white, outset: 1pt, money(d.extra))), a: side)
      at(X(d), h + 11pt, small(navy, w: "bold", str(d.h) + " h"))
    }
    at(L + w + 6pt, Y(last.take), small(steel, w: "bold", "Take-home"), a: left)
    at(L + w + 6pt, Y(last.extra) - 11pt, small(green, w: "bold", "Job, after CPP/EI"), a: left)
    at(L + w + 6pt, Y(last.extra) + 1pt, small(blue, w: "bold", "Extra money"), a: left)
    at(L + w / 2, h + 26pt, small(muted, "Hours worked per week"))
  })
}
#line-chart

// ==================== 2. PIE CHARTS ====================
#pagebreak()
#masthead([SHARE OF THE MONTH \/\/ DOLLARS IN BRACKETS], "Money", "Out")

#let pie(r, parts) = box(width: 2 * r, height: 2 * r, {
  let sum = parts.map(p => p.at(0)).sum()
  let a = -90deg
  for (v, c) in parts {
    let s = 360deg * v / sum
    let n = calc.max(2, calc.ceil(s / 2deg))
    let pts = range(n + 1).map(k => (r + r * calc.cos(a + s * k / n), r + r * calc.sin(a + s * k / n)))
    place(polygon(fill: c, stroke: 1pt + white, (r, r), ..pts))
    if v / sum >= .08 {
      let m = a + s / 2
      at(r + .62 * r * calc.cos(m), r + .62 * r * calc.sin(m), {
        set par(leading: .3em)
        text(size: 8.5pt, fill: white, weight: "bold")[#pct(v / sum) \ (#money(v))]
      })
    }
    a += s
  }
})
#let pie-grid(parts, note, summary) = grid(columns: (1fr,) * 3, row-gutter: 17pt, align: center + horizon,
  ..data.map(d => [
    #text(weight: "bold", fill: navy)[#d.h hours]
    #v(-4pt)
    #pie(70pt, parts(d))
    #v(-5pt)
    #note(d)]),
  grid.cell(colspan: 2, summary))
#let share-table(..cols) = pad(left: 12pt, {
  set text(size: 9pt)
  table(columns: (1fr,) * (cols.pos().len() + 1), inset: (x: 6pt, y: 5.5pt), align: center + horizon,
    head("Hours", ..cols.pos().map(c => c.at(0))),
    ..data.map(d => (text(weight: "bold", fill: navy, str(d.h)),
      ..cols.pos().map(c => text(fill: c.at(1), weight: "bold", pct((c.at(2))(d) / d.total))))).flatten())
})

#title[Where the money goes][Share of PWD and job pay together. The extra slice grows from #pct(first.extra / first.total) to #pct(last.extra / last.total).]
#keys((red, "Rent"), (orange, "Living costs"), (grey, "CPP and EI"), (blue, "Extra money"))
#pie-grid(d => ((rent, red), (living, orange), (d.ded, grey), (d.extra, blue)),
  d => small(muted)[CPP and EI #pct(d.ded / d.total) (#money(d.ded))],
  share-table(("Rent", red, d => rent), ("Living", orange, d => living), ("CPP/EI", muted, d => d.ded), ("Extra", blue, d => d.extra)))

#pagebreak()
#masthead([SHARE OF THE MONTH \/\/ DOLLARS IN BRACKETS], "Money", "In")
#title[Where the money comes from][PWD stays the same while job pay grows from #pct(first.job / first.total) to #pct(last.job / last.total) of your income.]
#keys((steel, "PWD"), (green, "Job pay, before CPP and EI"))
#pie-grid(d => ((pwd, steel), (d.job, green)), d => small(muted, "Total " + money(d.total)),
  share-table(("PWD", steel, d => pwd), ("Job pay", green, d => d.job)))

// ==================== 3. BAR CHARTS ====================
#pagebreak()
#masthead([MONTHLY TOTALS \/\/ SIDE BY SIDE], "Bar", "Charts")

#let columns-chart(h, top, step, parts, label, under: none) = {
  let w = W - L
  let slot = w / data.len()
  let bw = 46pt
  box(width: W, height: h + if under == none { 22pt } else { 36pt }, {
    frame(w, h, top, step)
    for (i, d) in data.enumerate() {
      let x = L + slot * (i + .5)
      let y = h
      for (v, c) in parts(d) {
        let bh = h * v / top
        y -= bh
        place(dx: x - bw / 2, dy: y, rect(width: bw, height: bh, fill: c, stroke: (top: 1pt + white)))
        if bh > 14pt { at(x, y + bh / 2, small(white, w: "bold", money(v))) }
      }
      at(x, y - 9pt, small(navy, w: "bold", label(d)))
      at(x, h + 11pt, small(navy, w: "bold", str(d.h) + " h"))
      if under != none { at(x, h + 25pt, small(muted, under(d))) }
    }
  })
}
#title[Every dollar, stacked][Rent and living costs stay fixed, so nearly all the growth is extra money.]
#keys((red, "Rent"), (orange, "Living costs"), (grey, "CPP and EI"), (blue, "Extra money"))
#columns-chart(195pt, 5600, 1000, d => ((rent, red), (living, orange), (d.ded, grey), (d.extra, blue)), d => money(d.total))

#title[Extra money each month][What is left after rent and living costs, with the weekly amount underneath.]
#columns-chart(104pt, 2500, 500, d => ((d.extra, blue),), d => "", under: d => money(d.extra * 12 / 52) + "/wk")

#title[How much of the rent could job pay cover?][Job pay after CPP and EI, as a share of the #money(rent) rent. The line marks all of it.]
#let hbars(vals, top, c, label, mark: ()) = {
  let (rh, lw) = (19pt, 38pt)
  let w = W - lw - 70pt
  box(width: W, height: rh * data.len(), {
    for (i, d) in data.enumerate() {
      let y = rh * i + 2pt
      place(dx: lw, dy: y, rect(width: w, height: rh - 5pt, fill: mesh))
      place(dx: lw, dy: y, rect(width: w * calc.min(1, vals(d) / top), height: rh - 5pt, fill: c))
      at(0pt, y + rh / 2 - 2.5pt, small(navy, w: "bold", str(d.h) + " h"), a: left)
      at(lw + w + 6pt, y + rh / 2 - 2.5pt, small(navy, w: "bold", label(d)), a: left)
    }
    for (v, mc, dash) in mark {
      place(line(start: (lw + w * v / top, -2pt), end: (lw + w * v / top, rh * data.len()), stroke: (paint: mc, thickness: 1.6pt, dash: dash)))
    }
  })
}
#hbars(d => d.net / rent, 1.3, green, d => pct(d.net / rent), mark: ((1, red, none),))

// ==================== 4. SAVINGS ====================
#pagebreak()
#masthead([IF YOU SAVED ALL THE EXTRA MONEY], "Savings", "Growth")

#title[Savings over 12 months][A year at #last.h hours could save #money(last.extra * 12), against #money(first.extra * 12) at #first.h hours.]
#let savings = {
  let (h, top) = (300pt, 30000)
  let w = W - L - 88pt
  let X(m) = L + w * m / 12
  let Y(v) = h - h * v / top
  box(width: W, height: h + 34pt, {
    frame(w, h, top, 5000)
    for m in range(0, 13, step: 2) { at(X(m), h + 11pt, small(navy, w: "bold", str(m))) }
    for (i, d) in data.enumerate() {
      path(((X(0), Y(0)), (X(12), Y(d.extra * 12))), shade(i), t: 2.2pt)
      dot((X(12), Y(d.extra * 12)), shade(i))
      at(X(12) + 8pt, Y(d.extra * 12), small(navy, w: "bold", str(d.h) + " h " + money(d.extra * 12)), a: left)
    }
    at(L + w / 2, h + 26pt, small(muted, "Months"))
  })
}
#savings

#title[Months to reach a goal][Rounded up to full months.]
#let goals = (
  ("First month + deposit", rent * 1.5),
  ("$5,000 cushion", 5000),
  ("3 months of all costs", costs * 3),
  ("$10,000", 10000),
)
#let heat(v, lo, hi, t) = {
  let k = calc.clamp((v - lo) / (hi - lo), 0, 1)
  table.cell(fill: gradient.linear(rgb("#EEF2F8"), rgb("#8FA9CC"), steel).sample(k * 100%),
    text(weight: "bold", fill: if k > .68 { white } else { rgb("#14263F") }, t))
}
#table(
  columns: (1.9fr, .9fr) + (.62fr,) * data.len(),
  align: (x, y) => horizon + if x == 0 { left } else if x == 1 { right } else { center },
  head("Goal", "Amount", ..data.map(d => str(d.h) + " h")),
  ..goals.map(((t, g)) => (text(size: 9pt, t), money(g),
    ..data.map(d => { let m = calc.ceil(g / d.extra); heat(20 - m, 0, 20, str(m)) }))).flatten())
#v(-4pt)
#small(muted)[Darker means faster. The deposit is counted as half a month's rent, the most a B.C. landlord can ask for.]

// ==================== 5. WHAT IF ====================
#pagebreak()
#masthead([DIFFERENT RENTS \/\/ YOUR TIME], "What", "If")

#title[What if the rent is different?][Extra money each month for each rent and number of hours. Your estimate is marked in red.]
#table(
  columns: (1.1fr,) + (1fr,) * data.len(),
  inset: (y: 11pt),
  align: center + horizon,
  head("Rent", ..data.map(d => str(d.h) + " h")),
  ..rent-options.map(r => (
    table.cell(fill: if r == rent { red.lighten(88%) } else { mesh }, stroke: if r == rent { (left: 3pt + red) } else { .6pt + rule },
      text(weight: "bold", fill: if r == rent { red } else { navy }, money(r))),
    ..data.map(d => heat(d.take - r - living, 0, 2500, money(d.take - r - living))))).flatten())

#title[How much of your week is work?][Share of 112 waking hours, counting 8 hours of sleep a night. Travel time is not included.]
#hbars(d => d.h / 112, 1, steel, d => pct(d.h / 112))

#title[Pay for each step up][Extra money a month compared with working #first.h hours.]
#let steps = {
  let h = 128pt
  let w = W - L
  let slot = w / (data.len() - 1)
  box(width: W, height: h + 22pt, {
    frame(w, h, 1900, 400)
    for (i, d) in data.slice(1).enumerate() {
      let x = L + slot * (i + .5)
      let (a, b) = (data.at(i).extra - first.extra, d.extra - first.extra)
      place(dx: x - 26pt, dy: h - h * a / 1900, rect(width: 52pt, height: h * a / 1900, fill: green.lighten(75%)))
      place(dx: x - 26pt, dy: h - h * b / 1900, rect(width: 52pt, height: h * (b - a) / 1900, fill: green))
      at(x, h - h * b / 1900 - 8pt, small(navy, w: "bold", "+" + money(b)))
      at(x, h + 11pt, small(navy, w: "bold", str(d.h) + " h"))
    }
  })
}
#steps
#v(-6pt)
#small(muted)[Dark green is what that step adds. The last step, #data.at(-2).h to #last.h hours, is only #(last.h - data.at(-2).h) hours.]

// ==================== 6. PWD LIMIT ====================
#pagebreak()
#masthead([YEARLY EARNINGS \/\/ BOTH PARTNERS ON PWD], "PWD", "Limit")
#let max-hours = calc.floor(pwd-limit / 52 / hourly-wage)

#title[Would working more reduce your PWD?][#if last.job * 12 <= pwd-limit [Not at any of these hours, if your job is the only earnings.] else [Some of these options go over the limit.] The limit is #money(pwd-limit) a year for both of you together.]
#keys((green, "Job pay in a year"), (orange, "75%: reminder letter"), (red, "Yearly limit"))
#let limit = {
  let (h, top) = (270pt, 36000)
  let w = W - L
  let slot = w / data.len()
  let Y(v) = h - h * v / top
  box(width: W, height: h + 22pt, {
    frame(w, h, top, 6000)
    for (i, d) in data.enumerate() {
      let x = L + slot * (i + .5)
      let v = d.job * 12
      place(dx: x - 23pt, dy: Y(v), rect(width: 46pt, height: h - Y(v), fill: green))
      at(x, Y(v) + 11pt, small(white, w: "bold", money(v)))
      at(x, h + 11pt, small(navy, w: "bold", str(d.h) + " h"))
    }
    place(line(start: (L, Y(pwd-limit * .75)), end: (L + w, Y(pwd-limit * .75)), stroke: (paint: orange, thickness: 1.6pt, dash: "dashed")))
    place(line(start: (L, Y(pwd-limit)), end: (L + w, Y(pwd-limit)), stroke: 2pt + red))
    at(L + 6pt, Y(pwd-limit) - 9pt, small(red, w: "bold", "Limit " + money(pwd-limit)), a: left)
    at(L + 6pt, Y(pwd-limit * .75) - 9pt, small(orange, w: "bold", "75% " + money(pwd-limit * .75)), a: left)
  })
}
#limit

#title[Room left under the limit][What your partner could also earn in a year before PWD is reduced.]
#table(
  columns: (1.5fr,) + (1fr,) * data.len(),
  align: (x, y) => horizon + if x == 0 { left } else { center },
  head("", ..data.map(d => str(d.h) + " h")),
  [Limit used], ..data.map(d => pct(d.job * 12 / pwd-limit)),
  [Room left], ..data.map(d => text(weight: "bold", fill: green, money(pwd-limit - d.job * 12))))

#block(above: 24pt, below: 12pt, text(size: 13pt, weight: "bold", fill: navy)[Good to know])
#set text(size: 9.5pt)
#set list(marker: text(fill: steel, weight: "bold", "//"), spacing: 9pt)
- At #("$" + str(hourly-wage)) an hour, you could work up to about *#max-hours hours a week* all year before reaching the limit.
- Past the limit, PWD goes down by the amount you go over.
- Report your pay every month by the 5th, even when it is the same.
- The limit resets every January. This uses the 2026 amount, so check it for 2027.