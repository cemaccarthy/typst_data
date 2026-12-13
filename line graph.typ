#import "@preview/lilaq:0.6.0" as lq
#set page(flipped: true, margin: 1cm, numbering: none, footer: none)
#set text(font: "Questrial", size: 14pt)
#show: lq.set-spine(stroke: 1.2pt)

#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May], [Jun])
#let saved  = (200, 500, 900, 1300, 1800, 2400, 3000)

#let n = months.len()
#let added = range(n).map(i => if i == 0 { saved.at(0) } else { saved.at(i) - saved.at(i - 1) })
#let step = 500
#let ceiling = calc.ceil(calc.max(..saved) / step) * step + step

#lq.diagram(
  width: 23cm,
  height: 15.5cm,
  title: lq.title(text(fill: rgb("#073A67"), size: 21pt, weight: "bold")[\$3,000 CAD Savings Goal for iPad Pro Set-Up _(iPad Pro M6 (2027))_], pad: 1.5em),
  xlabel: text(fill: rgb("#6C8361"), size: 17pt)[*Month*],
  ylabel: text(fill: rgb("#6C8361"), size: 17pt)[*Savings (\$)*],
  ylim: (0, ceiling),
  xaxis: (ticks: range(1, n + 1).zip(months)),
  yaxis: (ticks: range(0, ceiling + 1, step: step).map(v => (v, [\$#v]))),
  legend: (position: left + top),
  lq.plot(range(1, n + 1), saved, mark: "o", stroke: 3.5pt, mark-size: 10pt, label: [Total Saved So Far], color: rgb("#616C83")),
lq.plot(range(1, n + 1), added, mark: "s", stroke: 3.5pt, mark-size: 10pt, label: [Amount Added This Month to Savings], color: rgb("#83616C")),
)
