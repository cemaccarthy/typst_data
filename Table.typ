#set page(margin: 2cm, numbering: none)
#set text(font: "Questrial", size: 14pt)

// ---- Edit only these two lists ----
#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May], [Jun])
#let saved  = (200, 500, 900, 1300, 1800, 2400, 3000)
// -----------------------------------

#let n = months.len()
#let added = range(n).map(i => if i == 0 { saved.at(0) } else { saved.at(i) - saved.at(i - 1) })

#align(center)[
  #text(fill: rgb("#8b0000"), size: 24pt, weight: "bold")[Savings by month]
  #v(1em)
  #table(
    columns: (4cm, 5.5cm, 5.5cm),
    inset: 10pt,
    align: (left, right, right),
    stroke: 1pt,
    fill: (_, y) => if y == 0 { rgb("#8b0000") } else if calc.even(y) { luma(240) },
    table.header(
      text(fill: white, weight: "bold")[Month],
      text(fill: white, weight: "bold")[Added this month],
      text(fill: white, weight: "bold")[Total saved],
    ),
    ..range(n).map(i => (months.at(i), [\$#added.at(i)], [\$#saved.at(i)])).flatten(),
  )
]