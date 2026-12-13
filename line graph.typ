#import "@preview/lilaq:0.6.0" as lq
#set page(flipped: true)
#set text(size: 16pt)

#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May], [Jun])
#let saved  = (200, 600, 1000, 1400, 1800, 2000, 2400)

#let n = months.len()
#let step = 500
#let top = calc.ceil(calc.max(..saved) / step) * step

#lq.diagram(
  width: 100%,
  height: 100%,
  title: [My savings],
  xlabel: [Month],
  ylabel: [Savings (\$)],
  ylim: (0, top),
  xaxis: (ticks: range(1, n + 1).zip(months)),
  yaxis: (ticks: range(0, top + 1, step: step).map(v => (v, [\$#v]))),
  lq.plot(range(1, n + 1), saved, mark: "o", stroke: 2pt, mark-size: 8pt),
)