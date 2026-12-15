#import "@preview/typed-scores:0.7.0": *

#box[
  #score(
    time: "4/4",
    bars: (
      (notes: "a4:e - b4 - c5 - d5 e5 - d5 - c5 - b4",
       lyrics: "_ [X] _ [X] _ [X] _ [X]"),
      (notes: "a4:q. g4:e f4 - g4 - a4 - f4",
       lyrics: "_ [X] _ [X] _ _"),
      (notes: "g4:e - d4 r:q r:h"),
    ),
  )
  #place(top + left, dx: 2.35cm, dy: -0.24cm,
    text(13pt, weight: "bold")[Am])
  #place(top + left, dx: 10.15cm, dy: -0.24cm,
    text(13pt, weight: "bold")[D7])
  #place(top + left, dx: 16.88cm, dy: -0.24cm,
    text(13pt, weight: "bold")[G])
]