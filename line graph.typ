#import "@preview/lilaq:0.6.0" as lq

#let months = ([Dec], [Feb], [Mar], [Apr], [May], [Jun],
               [Jul], [Aug], [Sep], [Oct], [Nov], [Dec])

#lq.diagram(
  title: [Saving for iPad Air M5 (2027)],
  xlabel: [Month], ylabel: [km],
  lq.plot((December, 2, 3, 4), (12, 18, 15, 22)),
)