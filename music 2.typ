#import "@preview/scorify:0.3.0": score

#score(
  title: "Ode to Joy",
  composer: "L. van Beethoven",
  key: "D",
  time: "4/4",
  staves: (
    (
      clef: "treble",
      brace-start: true,
      music: "f#4 g a b | a g f# e | d2 e2 | f#1",
    ),
    (
      clef: "bass",
      brace-end: true,
      music: "d,2 a, | d,2 a, | d,1 | a,1",
    ),
  ),
)