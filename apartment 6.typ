// RENT BUDGET - A4
// Change the numbers here and everything on the page recalculates.
#let monthly-income = 2662   // fixed income per month
#let hourly-wage    = 18.25  // before deductions
#let hours-per-week = 28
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
#set table(stroke: .6pt + rule, inset: (x: 8pt, y: 11.5pt), fill: (x, y) => if y > 0 {