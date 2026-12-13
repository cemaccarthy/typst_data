#import "@preview/calendaring:0.1.0": month-grid

#set page(paper: "a4")

= December 2026

#month-grid(2026, 12, week-start: "mon")

#let notes = (
  "5":  [5k run],
  "12": [Rest ☕],
  "19": [Long run \ 20 km],
)

#month-grid(2026, 12, cell-content: date => [
  *#date.day()* \
  #notes.at(str(date.day()), default: [])
])

#pagebreak()

= Janurary 2027

#month-grid(2027, 1, week-start: "mon")

= Custom cell content (datetime callback)

#let rotation = ("KB-S&C", "KB-cond", "Cardio", "Gym", "Hyrox", "rest", "rest")

#month-grid(2026, 6, cell-height: 2.2cm, cell-content: date => [
  #text(8pt, weight: "bold")[#date.day()]
  #v(2pt)
  #text(7pt, fill: luma(120))[#rotation.at(date.weekday() - 1)]
])