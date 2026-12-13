#import "@preview/lilaq:0.6.0" as lq
#set page(flipped: true, margin: 2cm)
#set text(size: 16pt)

// ---- Edit only these two lists ----
#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May], [Jun])
#let saved  = (200, 500, 900, 1300, 1800, 2100, 2500)
// -----------------------------------

#let n = months.len()
#let step = 500
#let top = calc.ceil(calc.max(..saved) / step) * step

#lq.diagram(
  width: 23cm,
  height: 15.5cm,
  title: [My savings],
  xlabel: [Month],
  ylabel: [Savings (\$)],
  ylim: (0, top),
  xaxis: (ticks: range(1, n + 1).zip(months)),
  yaxis: (ticks: range(0, top + 1, step: step).map(v => (v, [\$#v]))),
  lq.plot(range(1, n + 1), saved, mark: "o", stroke: 2pt, mark-size: 8pt),
)