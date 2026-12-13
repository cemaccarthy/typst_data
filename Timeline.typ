#import "@preview/zeitline:0.1.1": timeline

#let events = (
  (date: "Nov ", desc: "First event description"),
  (date: "Jan 2", desc: "Second event description"),
  (date: "Jan 3", desc: "Third event description"),
)

#timeline(events)