// Melodic contour graph of "test 2" by Christopher MacCarthy
// Same pitch-over-time model as the "In Walked Bud" graph:
// vertical axis = every chromatic pitch, horizontal axis = time,
// each note is a horizontal step whose length equals its written duration.

#set page(paper: "a4", flipped: true, margin: (x: 1.6cm, y: 1.4cm))
#import "@preview/typed-scores:0.7.0": score
#set text(font: "Space Mono", size: 9pt)

// Highlight colours: phrase A (bars 1-4) blue, phrase B (bars 5-8) orange
#let blue = rgb("#2563eb")
#let blue-hl = rgb("#dbeafe")
#let orange = rgb("#ea580c")
#let orange-hl = rgb("#ffedd5")
#let phrase-color(bar) = if bar < 4 { blue } else { orange }

// ---------- Melody data ----------
// (MIDI pitch, duration in sixteenth notes). Key: E major, 2/2, half note = 100.
// Enharmonic spellings are graphed at sounding pitch: C𝄪5 = D5, F𝄪5 = G5.
#let bars = (
  ((64, 4), (71, 4), (68, 3), (64, 1), (66, 4)),           // 1  E  B  G#. E  F#
  ((68, 3), (71, 1), (73, 3), (76, 1), (73, 4), (71, 4)),  // 2  G#. B  C#. E  C#  B
  ((73, 4), (73, 4), (71, 3), (76, 1), (73, 4)),           // 3  C#  C#  B. E  C#
  ((76, 3), (80, 1), (76, 3), (75, 1), (73, 4), (71, 4)),  // 4  E. G#  E. D#  C#  B
  ((64, 4), (71, 4), (68, 3), (64, 1), (66, 4)),           // 5  E  B  G#. E  F#
  ((67, 3), (69, 1), (71, 3), (74, 1), (79, 4), (73, 4)),  // 6  G♮. A  B. C𝄪  F𝄪  C#
  ((76, 4), (76, 4), (74, 3), (81, 1), (79, 4)),           // 7  E  E  D♮. A  G♮
  ((80, 3), (78, 1), (75, 3), (81, 1), (83, 4), (80, 4)),  // 8  G#. F#  D#. A  B  G#
)
#let notes = bars.flatten().chunks(2)

// ---------- Graph geometry ----------
#let low = 62            // D4  (bottom label)
#let high = 85           // C#6 (top label)
#let row = 0.36cm        // one semitone
#let unit = 0.185cm      // one sixteenth note
#let steps-per-bar = 16
#let total = bars.len() * steps-per-bar
#let names = ("C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B")

#let gx = 1.0cm          // room for pitch labels
#let gw = total * unit
#let gh = (high - low) * row
#let y(p) = (high - p) * row
#let x(t) = gx + t * unit
#let stroke-w = 1.6pt

// ---------- Title ----------
#text(size: 20pt, weight: "bold", tracking: 0.12em)[TEST 2]
#h(0.5em)
#text(size: 11pt, style: "italic")[by Christopher MacCarthy]
#h(1fr)
#box(fill: blue-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: blue, size: 8pt, weight: "bold")[A · bars 1–4])
#h(4pt)
#box(fill: orange-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: orange, size: 8pt, weight: "bold")[B · bars 5–8])
#v(0.2cm)

#box(width: gx + gw + 0.6cm, height: gh + 0.9cm, {
  // Phrase highlight bands behind the graph
  place(dx: x(0), rect(width: 4 * steps-per-bar * unit, height: gh, fill: blue-hl, stroke: none))
  place(dx: x(4 * steps-per-bar), rect(width: 4 * steps-per-bar * unit, height: gh, fill: orange-hl, stroke: none))

  // Vertical (pitch) axis with a tick and name for every semitone
  place(line(start: (gx, 0pt), end: (gx, gh), stroke: 0.6pt))
  for p in range(low, high + 1) {
    place(line(start: (gx - 0.08cm, y(p)), end: (gx + 0.08cm, y(p)), stroke: 0.5pt))
    place(dx: 0pt, dy: y(p) - 0.17cm,
      box(width: gx - 0.15cm, align(right, text(size: 6.5pt, names.at(calc.rem(p, 12))))))
  }

  // Horizontal (time) axis: small tick per sixteenth, medium per beat, tall per bar
  let ay = gh + 0.25cm
  place(line(start: (gx, ay), end: (gx + gw + 0.3cm, ay), stroke: 0.6pt))
  for t in range(0, total + 1) {
    let h = if calc.rem(t, steps-per-bar) == 0 { 0.34cm }
            else if calc.rem(t, 4) == 0 { 0.16cm } else { 0.08cm }
    place(line(start: (x(t), ay - h), end: (x(t), ay + 0.06cm), stroke: 0.5pt))
  }
  for b in range(bars.len()) {
    place(dx: x(b * steps-per-bar + 8) - 0.1cm, dy: ay + 0.1cm, text(size: 7pt, weight: "bold", fill: phrase-color(b), str(b + 1)))
  }

  // Contour: horizontal step per note, vertical connector between notes
  let t = 0
  let prev = none
  for (p, d) in notes {
    let c = phrase-color(calc.floor(t / steps-per-bar))
    if prev != none {
      if prev != p {
        place(line(start: (x(t), y(prev)), end: (x(t), y(p)), stroke: stroke-w + c))
      } else {
        // repeated pitch: short tick marks the new attack
        place(line(start: (x(t), y(p) - 0.12cm), end: (x(t), y(p) + 0.12cm), stroke: 0.7pt + c))
      }
    }
    place(line(start: (x(t), y(p)), end: (x(t + d), y(p)), stroke: stroke-w + c))
    prev = p
    t += d
  }
})

#v(0.3cm)

// ---------- Score (engraved with typed-scores, no images) ----------
// Background: top half blue (bars 1-4), bottom half orange (bars 5-8)
#let split = gradient.linear((blue-hl, 0%), (blue-hl, 50%), (orange-hl, 50%), (orange-hl, 100%), angle: 90deg)

#block(fill: split, inset: (x: 8pt, y: 6pt), radius: 4pt, width: 100%,
  score(
    clef: "treble",
    key: "E",
    time: "2/2",
    tempo: (beat: "half", bpm: 100),
    beams: true,
    width: 118,
    scale: 0.75,
    ragged-right: false,
    bars: (
      (notes: "e4:q[stacc] b4[stacc] g#4:e.[s1(] e4:s[stacc s1)] f#4:q[stacc]"),
      (notes: "g#4:e.[s1(] b4:s c#5:e. e5:s[s1)] c#5:q[stacc] b4[stacc]"),
      (notes: "c#5:q[stacc] c#5[stacc] b4:e.[s1(] e5:s[s1)] c#5:q[stacc]"),
      (notes: "e5:e.[s1(] g#5:s e5:e. d#5:s[s1)] c#5:q[stacc] b4[stacc]"),
      (notes: "e4:q[stacc] b4[stacc] g#4:e.[s1(] e4:s[stacc s1)] f#4:q[stacc]"),
      (notes: "g4:e.[s1(] a4:s b4:e. c##5:s[s1)] f##5:q[stacc] c#5[stacc]"),
      (notes: "e5:q[stacc] e5[stacc] d5:e.[s1(] a5:s[s1)] g5:q[stacc]"),
      (barline: (right: "repeat-end"),
       notes: "g#5:e.[s1(] f#5:s d#5:e. a5:s[s1)] b5:q[stacc] g#5[stacc]"),
    ),
  ),
)// Melodic contour graph of "test 2" by Christopher MacCarthy
// Same pitch-over-time model as the "In Walked Bud" graph:
// vertical axis = every chromatic pitch, horizontal axis = time,
// each note is a horizontal step whose length equals its written duration.

#set page(paper: "a4", flipped: true, margin: (x: 1.6cm, y: 1.4cm))
#import "@preview/typed-scores:0.7.0": score
#set text(font: "Space Mono", size: 9pt)

// Highlight colours: phrase A (bars 1-4) blue, phrase B (bars 5-8) orange
#let blue = rgb("#2563eb")
#let blue-hl = rgb("#dbeafe")
#let orange = rgb("#ea580c")
#let orange-hl = rgb("#ffedd5")
#let phrase-color(bar) = if bar < 4 { blue } else { orange }

// ---------- Melody data ----------
// (MIDI pitch, duration in sixteenth notes). Key: E major, 2/2, half note = 100.
// Enharmonic spellings are graphed at sounding pitch: C𝄪5 = D5, F𝄪5 = G5.
#let bars = (
  ((64, 4), (71, 4), (68, 3), (64, 1), (66, 4)),           // 1  E  B  G#. E  F#
  ((68, 3), (71, 1), (73, 3), (76, 1), (73, 4), (71, 4)),  // 2  G#. B  C#. E  C#  B
  ((73, 4), (73, 4), (71, 3), (76, 1), (73, 4)),           // 3  C#  C#  B. E  C#
  ((76, 3), (80, 1), (76, 3), (75, 1), (73, 4), (71, 4)),  // 4  E. G#  E. D#  C#  B
  ((64, 4), (71, 4), (68, 3), (64, 1), (66, 4)),           // 5  E  B  G#. E  F#
  ((67, 3), (69, 1), (71, 3), (74, 1), (79, 4), (73, 4)),  // 6  G♮. A  B. C𝄪  F𝄪  C#
  ((76, 4), (76, 4), (74, 3), (81, 1), (79, 4)),           // 7  E  E  D♮. A  G♮
  ((80, 3), (78, 1), (75, 3), (81, 1), (83, 4), (80, 4)),  // 8  G#. F#  D#. A  B  G#
)
#let notes = bars.flatten().chunks(2)

// ---------- Graph geometry ----------
#let low = 62            // D4  (bottom label)
#let high = 85           // C#6 (top label)
#let row = 0.36cm        // one semitone
#let unit = 0.185cm      // one sixteenth note
#let steps-per-bar = 16
#let total = bars.len() * steps-per-bar
#let names = ("C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B")

#let gx = 1.0cm          // room for pitch labels
#let gw = total * unit
#let gh = (high - low) * row
#let y(p) = (high - p) * row
#let x(t) = gx + t * unit
#let stroke-w = 1.6pt

// ---------- Title ----------
#text(size: 20pt, weight: "bold", tracking: 0.12em)[TEST 2]
#h(0.5em)
#text(size: 11pt, style: "italic")[by Christopher MacCarthy]
#h(1fr)
#box(fill: blue-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: blue, size: 8pt, weight: "bold")[A · bars 1–4])
#h(4pt)
#box(fill: orange-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: orange, size: 8pt, weight: "bold")[B · bars 5–8])
#v(0.2cm)

#box(width: gx + gw + 0.6cm, height: gh + 0.9cm, {
  // Phrase highlight bands behind the graph
  place(dx: x(0), rect(width: 4 * steps-per-bar * unit, height: gh, fill: blue-hl, stroke: none))
  place(dx: x(4 * steps-per-bar), rect(width: 4 * steps-per-bar * unit, height: gh, fill: orange-hl, stroke: none))

  // Vertical (pitch) axis with a tick and name for every semitone
  place(line(start: (gx, 0pt), end: (gx, gh), stroke: 0.6pt))
  for p in range(low, high + 1) {
    place(line(start: (gx - 0.08cm, y(p)), end: (gx + 0.08cm, y(p)), stroke: 0.5pt))
    place(dx: 0pt, dy: y(p) - 0.17cm,
      box(width: gx - 0.15cm, align(right, text(size: 6.5pt, names.at(calc.rem(p, 12))))))
  }

  // Horizontal (time) axis: small tick per sixteenth, medium per beat, tall per bar
  let ay = gh + 0.25cm
  place(line(start: (gx, ay), end: (gx + gw + 0.3cm, ay), stroke: 0.6pt))
  for t in range(0, total + 1) {
    let h = if calc.rem(t, steps-per-bar) == 0 { 0.34cm }
            else if calc.rem(t, 4) == 0 { 0.16cm } else { 0.08cm }
    place(line(start: (x(t), ay - h), end: (x(t), ay + 0.06cm), stroke: 0.5pt))
  }
  for b in range(bars.len()) {
    place(dx: x(b * steps-per-bar + 8) - 0.1cm, dy: ay + 0.1cm, text(size: 7pt, weight: "bold", fill: phrase-color(b), str(b + 1)))
  }

  // Contour: horizontal step per note, vertical connector between notes
  let t = 0
  let prev = none
  for (p, d) in notes {
    let c = phrase-color(calc.floor(t / steps-per-bar))
    if prev != none {
      if prev != p {
        place(line(start: (x(t), y(prev)), end: (x(t), y(p)), stroke: stroke-w + c))
      } else {
        // repeated pitch: short tick marks the new attack
        place(line(start: (x(t), y(p) - 0.12cm), end: (x(t), y(p) + 0.12cm), stroke: 0.7pt + c))
      }
    }
    place(line(start: (x(t), y(p)), end: (x(t + d), y(p)), stroke: stroke-w + c))
    prev = p
    t += d
  }
})

#v(0.3cm)

// ---------- Score (engraved with typed-scores, no images) ----------
// Background: top half blue (bars 1-4), bottom half orange (bars 5-8)
#let split = gradient.linear((blue-hl, 0%), (blue-hl, 50%), (orange-hl, 50%), (orange-hl, 100%), angle: 90deg)

#block(fill: split, inset: (x: 8pt, y: 6pt), radius: 4pt, width: 100%,
  score(
    clef: "treble",
    key: "E",
    time: "2/2",
    tempo: (beat: "half", bpm: 100),
    beams: true,
    width: 118,
    scale: 0.75,
    ragged-right: false,
    bars: (
      (notes: "e4:q[stacc] b4[stacc] g#4:e.[s1(] e4:s[stacc s1)] f#4:q[stacc]"),
      (notes: "g#4:e.[s1(] b4:s c#5:e. e5:s[s1)] c#5:q[stacc] b4[stacc]"),
      (notes: "c#5:q[stacc] c#5[stacc] b4:e.[s1(] e5:s[s1)] c#5:q[stacc]"),
      (notes: "e5:e.[s1(] g#5:s e5:e. d#5:s[s1)] c#5:q[stacc] b4[stacc]"),
      (notes: "e4:q[stacc] b4[stacc] g#4:e.[s1(] e4:s[stacc s1)] f#4:q[stacc]"),
      (notes: "g4:e.[s1(] a4:s b4:e. c##5:s[s1)] f##5:q[stacc] c#5[stacc]"),
      (notes: "e5:q[stacc] e5[stacc] d5:e.[s1(] a5:s[s1)] g5:q[stacc]"),
      (barline: (right: "repeat-end"),
       notes: "g#5:e.[s1(] f#5:s d#5:e. a5:s[s1)] b5:q[stacc] g#5[stacc]"),
    ),
  ),
)