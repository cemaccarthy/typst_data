// RENT BUDGET - A4
// Change the numbers here and everything on the page recalculates.
#let monthly-income = 2662   // fixed income per month
#let hourly-wage    = 18.25  // before deductions
#let hours-per-week = 30
#let rent           = 1774   // one bedroom, Surrey

// Monthly living costs for two (page 2)
#let food-utilities = (
  ("Groceries", 650),
  ("Hydro", 60, "With electric heat"),
  ("Internet", 11),
  ("Phones", 70, "Two basic plans"),
)
#let household = (
  ("Toiletries", 75, "+ cleaning supplies"),
  ("Tenant insurance", 30),
  ("Laundry", 30),
)

// ---------- Sums ----------
#let job = hourly-wage * hours-per-week * 52 / 12
// Estimated CPP (5.75% above $3,500/year) and EI (1.64%), 2027 rates
#let cpp-ei = calc.round(calc.max(0, job - 3500 / 12) * 0.0575 + job * 0.0164)
#let gross = monthly-income + job
#let take-home = gross - cpp-ei
#let left-over = take-home - rent
#let food-total = food-utilities.map(x => x.at(1)).sum()
#let costs = food-total + household.map(x => x.at(1)).sum()
#let final = left-over - costs

// ---------- Colours ----------
#let navy = rgb("#1D3557")
#let steel = rgb("#2C4F7F")
#let ink = rgb("#2B2F36")
#let body = rgb("#3A3F47")
#let muted = rgb("#6F7785")
#let rule = rgb("#CDD3DE")
#let red = (bar: rgb("#9B1C1C"), tint: rgb("#F3E4E4"), text: rgb("#8F1D1D"))
#let blue = (bar: rgb("#2338B5"), tint: rgb("#E6E9F6"), text: rgb("#27399C"))
#let orange = (bar: rgb("#B8560F"), tint: rgb("#F6E9DD"), text: rgb("#8A400B"))
#let green = (bar: rgb("#1C6B3C"), tint: rgb("#E2EFE6"), text: rgb("#1B5A34"))

// ---------- Helpers ----------
#let money(n) = {
  let s = str(calc.abs(calc.round(n)))
  let out = ""
  for (i, c) in s.clusters().enumerate() {
    if i > 0 and calc.rem(s.len() - i, 3) == 0 { out += "," }
    out += c
  }
  (if n < 0 { "−" } else { "" }) + "$" + out
}
#let pct(n) = str(calc.round(n * 100)) + "%"
#let chip(c, t) = box(
  fill: c.tint, stroke: (left: 2.4pt + c.bar), radius: (right: 2pt),
  inset: (left: 6pt, right: 7pt), outset: (y: 4pt),
  text(fill: c.text, weight: "bold", t),
)
#let key(c, t) = box[#box(baseline: 1pt, width: 11pt, height: 8pt, fill: c.tint, stroke: (left: 3pt + c.bar))#h(5pt)#t]
#let dots = tiling(size: (9pt, 9pt), {
  place(rect(width: 9pt, height: 9pt, fill: white))
  place(dx: 4pt, dy: 4pt, circle(radius: .3pt, fill: rule))
})
#let mesh = tiling(size: (9pt, 9pt), {
  place(rect(width: 9pt, height: 9pt, fill: rgb("#F3F5F9")))
  place(line(length: 9pt, stroke: .8pt + white))
  place(line(length: 9pt, angle: 90deg, stroke: .8pt + white))
})
#let head(..t) = table.header(..t.pos().map(x =>
  table.cell(fill: steel, text(fill: white, weight: "bold", size: 8pt, tracking: 1pt, upper(x)))))
#let title(t) = block(above: 28pt, below: 11pt, text(size: 13pt, weight: "bold", fill: navy, t))
#let total(..c) = c.pos().map(x => table.cell(fill: mesh, text(weight: "bold", fill: navy, x)))

// ---------- Page ----------
#set document(title: "Rent Budget")
#set page(paper: "a4", margin: (x: 15mm, top: 15mm, bottom: 13mm))
#set text(font: "Space Mono", size: 10.5pt, fill: body)
#set par(leading: .5em)
#set table(stroke: .6pt + rule, inset: (x: 8pt, y: 11.5pt), fill: (x, y) => if y > 0 { dots })

#let masthead(kicker, bold, light, ..keys) = [
  #text(size: 8pt, tracking: 1.4pt, fill: muted, kicker)
  #v(-5pt)
  #text(size: 30pt, fill: navy, weight: "bold", bold) #text(size: 30pt, fill: steel, light)
  #v(-13pt)
  #align(right, text(size: 8pt, fill: muted, keys.pos().map(k => key(..k)).join(h(14pt))))
  #v(-3pt)
  #line(length: 100%, stroke: .6pt + navy)
  #v(-9.6pt)
  #line(length: 22%, stroke: 2.4pt + steel)
]

#masthead([SURREY, BC \/\/ ONE BEDROOM \/\/ ALL AMOUNTS IN CAD], "Rent", "Budget",
  (green, "Income"), (orange, "Deductions"), (red, "Rent"), (blue, "Left after rent"))

#title[Monthly budget]
#table(
  columns: (28pt, 1.3fr, 1.6fr, 80pt, 84pt),
  align: (x, y) => horizon + if x == 0 { center } else if x > 2 { right } else { left },
  head("#", "Item", "How it works out", "Month", "Year"),
  [01], chip(green)[Monthly income], [Fixed amount], money(monthly-income), money(monthly-income * 12),
  [02], chip(green)[Job pay], [#hours-per-week h/week × \$#hourly-wage], money(job), money(job * 12),
  [03], chip(orange)[CPP and EI], [Estimate, off job pay], money(-cpp-ei), money(-cpp-ei * 12),
  ..total([04], [Take-home], [01 + 02 − 03], money(take-home), money(take-home * 12)),
  [05], chip(red)[Rent], [One bedroom, Surrey], money(-rent), money(-rent * 12),
  ..total([06], chip(blue)[Left after rent], [04 − 05], money(left-over), money(left-over * 12)),
)

#title[Where take-home goes]
#let seg(c, t, n) = block(width: 100%, height: 42pt, fill: c.tint, stroke: (left: 3pt + c.bar), inset: (x: 9pt),
  align(horizon, text(fill: c.text)[*#t* #h(1fr) #money(n) #h(4pt) *#pct(n / take-home)*]))
#pad(left: 1.5pt, grid(columns: (rent * 1fr, left-over * 1fr), column-gutter: 3pt, seg(red, "Rent", rent), seg(blue, "Left after rent", left-over)))

#title[How much rent can we afford?]
#let shares = (.3, .4, .6)
#let row(share) = ([#pct(share) of take-home], money(take-home * share), money(take-home * (1 - share)), money(take-home * (1 - share) * 12 / 52))
#table(
  columns: (1.6fr, 1fr, 1fr, 1fr),
  align: (x, y) => horizon + if x > 0 { right } else { left },
  head("Rent share", "Rent", "Left / month", "Left / week"),
  ..shares.filter(s => s <= rent / take-home).map(row).flatten(),
  ..(chip(red)[Our estimate, #pct(rent / take-home)], money(rent), money(left-over), money(left-over * 12 / 52)).map(x => table.cell(fill: mesh, text(weight: "bold", fill: navy, x))),
  ..shares.filter(s => s > rent / take-home).map(row).flatten(),
)

#title[Left after rent, split up]
#let stat(t, n) = block(width: 100%, stroke: .6pt + rule, fill: dots, inset: 10pt)[
  #text(size: 8pt, fill: muted, t) \
  #v(-1pt)
  #text(size: 20pt, weight: "bold", fill: steel, money(n))]
#grid(columns: (1fr,) * 3, gutter: 8pt,
  stat("Each person, per month", left-over / 2), stat("Both, per week", left-over * 12 / 52), stat("Each person, per week", left-over * 6 / 52))

#v(1fr)
#text(size: 8pt, fill: muted)[A month is counted as 52 ÷ 12 weeks. Amounts are rounded to the nearest dollar.]

// ---------- Page 2 ----------
#pagebreak()
#masthead([TWO PEOPLE \/\/ ESTIMATES \/\/ ALL AMOUNTS IN CAD], "Living", "Costs",
  (orange, "Food and utilities"), (green, "Household"), (blue, "Left over"))

#let n2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let item(c, n, x) = (n2(n), chip(c, x.at(0)), x.at(2, default: ""), money(x.at(1)), money(x.at(1) * 12))
#let f = food-utilities.len()
#let t = f + household.len()

#title[Monthly cost for two]
#table(
  columns: (28pt, 1.4fr, 1.5fr, 80pt, 84pt),
  align: (x, y) => horizon + if x == 0 { center } else if x > 2 { right } else { left },
  head("#", "Item", "Details", "Month", "Year"),
  ..food-utilities.enumerate(start: 1).map(((i, x)) => item(orange, i, x)).flatten(),
  ..total(n2(f + 1), "Food and utilities", "01 to " + n2(f), money(food-total), money(food-total * 12)),
  ..household.enumerate(start: f + 2).map(((i, x)) => item(green, i, x)).flatten(),
  ..total(n2(t + 2), "Total", n2(f + 1) + " to " + n2(t + 1), money(costs), money(costs * 12)),
  ..total(n2(t + 3), chip(blue)[Left over], money(left-over) + " − " + n2(t + 2), money(final), money(final * 12)),
)

#title[Where all the take-home goes]
#let seg3(c, t, n) = block(width: 100%, fill: c.tint, stroke: (left: 3pt + c.bar), inset: (x: 9pt, y: 11pt),
  text(fill: c.text)[*#t* \ #money(n) #h(3pt) *#pct(n / take-home)*])
#pad(left: 1.5pt, grid(columns: (rent * 1fr, costs * 1fr, final * 1fr), column-gutter: 3pt,
  seg3(red, "Rent", rent), seg3(orange, "Living costs", costs), seg3(blue, "Left over", final)))

#title[Left over, split up]
#grid(columns: (1fr,) * 3, gutter: 8pt,
  stat("Each person, per month", final / 2), stat("Both, per week", final * 12 / 52), stat("Each person, per week", final * 6 / 52))

#v(1fr)
#text(size: 8pt, fill: muted)[Left over is what remains of #money(take-home) take-home pay after rent and living costs.]