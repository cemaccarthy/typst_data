#import "@preview/songb:0.1.0": song, chorus, verse, chord

#show: doc => song(
  title: "First Song",
  singer: "Sing",
  doc,
)

#chorus[
  #chord[Am]First line,#chord[G][ ]of the chorus\
  #chord[Am]Second line,#chord[G][ ]of the chorus.
]


#verse[
  #chord[Em]First verse\
  With multiple\
  #chord[C]Lines
]

If there is #chord[D][a] bridge\
you can write it directly