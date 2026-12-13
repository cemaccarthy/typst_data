#import "@preview/lilaq:0.6.0" as lq

#let months = ([Dec], [Jan], [Feb], [Mar], [Apr], [May],
               [Jun])
#let saved = (200, 600, 900, 1200, 1400, 1600,
              1800, 2100, 2300, 2650, 2900, 3200)


#lq.diagram(
  title: [Saving for iPad Air M5 (2027)],
  xlabel: [Month], ylabel: [km],
  lq.plot((December, 2, 3, 4), (12, 18, 15, 22)),
)