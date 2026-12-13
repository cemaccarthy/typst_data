#import "@preview/lilaq:0.6.0" as lq

#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May],
               [Jun])
#let saved = (200, 600, 1000, 1400, 1800, 2000,
              2400)


#lq.diagram(
  width: 12cm,
  title: [My savings],
  xlabel: [Month], ylabel: [Savings (\$)],
  xaxis: (ticks: range(1, 8).zip(months)),
  yaxis: (ticks: range(0, 2501, 500).map(v => (v, [\$#v]))),
  lq.plot(range(1, 8), saved, mark: "o"),
)