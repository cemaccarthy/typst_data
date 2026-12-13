#align(center)[
  #text(fill: rgb("#8b0000"), size: 24pt, weight: "bold")[Savings by month]
  #v(1em)
  #table(
    columns: (5cm, 6.5cm, 6.5cm),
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