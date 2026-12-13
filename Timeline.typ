#import "@preview/zeitline:0.1.1": timeline

#let events = (
  (date: "Dec 2", desc: "First Dr. Jalal Appointment"),
  (date: "Dec 12", desc: "First Dexedrine IR Refil"),
  (date: "Dec 16", desc: "Second Dexedrine ER"),
)

#timeline(events)