// Melodic contour graph of "MI" by Christopher MacCarthy
// Same pitch-over-time model as the "In Walked Bud" graph:
// vertical axis = every chromatic pitch, horizontal axis = time,
// each note is a horizontal step whose length equals its written duration.

#import "@preview/typed-scores:0.7.0": score
#set page(paper: "a3", margin: (x: 1.5cm, y: 1.5cm))
#set text(font: "Space Mono", size: 9pt)

// Accent colours: bars 1-16 red, bars 17-32 blue
#let red = rgb("#dc2626")
#let red-hl = rgb("#fee2e2")
#let blue = rgb("#2563eb")
#let blue-hl = rgb("#dbeafe")

// ---------- Melody data ----------
// Each note is (MIDI pitch, length in sixteenths), or (MIDI pitch, length, "~")
// when it is tied into the next note. Rests use `none` for the pitch.
// Key: A-flat major, 4/4. Bars 16 and 23 are short in the score
// (2 and 3 beats), so their real lengths are kept.
#let r = none
#let bars = (
  ((72, 8), (71, 2), (72, 4), (72, 2, "~")),                // 1  C  B♮ C  C~
  ((72, 16),),                                              // 2  C
  ((75, 8), (71, 8)),                                       // 3  Eb B♮
  ((72, 16),),                                              // 4  C
  ((72, 8), (71, 2), (72, 4), (72, 2, "~")),                // 5  C  B♮ C  C~
  ((72, 16),),                                              // 6  C
  ((71, 2), (71, 4), (69, 2, "~"), (69, 4), (68, 4)),       // 7  B♮ B♮ A♮~A G#
  ((67, 8), (65, 3), (66, 1), (67, 4)),                     // 8  G  F. F# G
  ((r, 4), (68, 4), (68, 4), (67, 4)),                      // 9  –  Ab Ab G
  ((r, 4), (75, 4, "~"), (75, 2), (77, 2), (75, 4)),        // 10 –  Eb~Eb F Eb
  ((73, 8), (73, 4), (73, 4)),                              // 11 Db Db Db
  ((70, 12), (71, 4)),                                      // 12 Bb. B♮
  ((72, 8), (71, 2), (72, 4), (72, 2, "~")),                // 13 C  B♮ C  C~
  ((72, 16),),                                              // 14 C
  ((75, 8), (71, 8)),                                       // 15 Eb B♮
  ((72, 8),),                                               // 16 C              (2 beats)
  ((r, 4), (63, 3), (64, 1), (65, 6), (64, 2)),             // 17 –  Eb. E♮ F. E♮
  ((61, 2), (72, 2), (71, 2), (70, 2, "~"), (70, 8)),       // 18 Db C  Cb Bb~Bb
  ((72, 3), (70, 1), (68, 3), (65, 1), (67, 4), (70, 4)),   // 19 C. Bb Ab. F G Bb
  ((63, 16),),                                              // 20 Eb
  ((r, 4), (63, 3), (64, 1), (65, 6), (63, 2)),             // 21 –  Eb. E♮ F. Eb
  ((62, 2), (72, 2), (71, 2), (70, 2, "~"), (70, 8)),       // 22 D♮ C  Cb Bb~Bb
  ((72, 3), (71, 1), (72, 2), (71, 4), (70, 2, "~")),       // 23 C. B♮ C B♮ Bb~ (3 beats)
  ((70, 16),),                                              // 24 Bb
  ((r, 3), (68, 1), (70, 3), (63, 1), (68, 2), (70, 4), (63, 2)), // 25
  ((68, 2), (70, 2), (63, 2), (68, 2, "~"), (68, 8)),       // 26 Ab Bb Eb Ab~Ab
  ((r, 3), (68, 1), (70, 3), (68, 1), (71, 6), (68, 2)),    // 27 –  Ab Bb. Ab Cb. Ab
  ((71, 2), (68, 2), (70, 2), (68, 2, "~"), (68, 2), (64, 4), (63, 2, "~")), // 28 Cb Ab Bb Ab~Ab Fb Eb~
  ((63, 4), (63, 3), (64, 1), (65, 6), (63, 2)),            // 29 Eb Eb. E♮ F. Eb
  ((62, 2), (72, 2), (71, 2), (70, 2, "~"), (70, 8)),       // 30 D♮ C  Cb Bb~Bb
  ((72, 3), (70, 1), (68, 3), (65, 1), (67, 4), (70, 4)),   // 31 C. Bb Ab. F G Bb
  ((68, 8), (r, 8)),                                        // 32 Ab –
)

// Bar lengths and start times (in sixteenths)
#let bar-len = bars.map(b => b.map(n => n.at(1)).sum())
#let bar-start = range(bars.len()).map(i => bar-len.slice(0, i).sum(default: 0))

// ---------- Graph geometry ----------
#let low = 60            // C4  (bottom label)
#let high = 78           // F#5 (top label)
#let row = 0.46cm        // one semitone
#let graph-w = 25.3cm     // width of each graph panel
#let names = ("C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B")
#let gx = 1.0cm
#let gh = (high - low) * row
#let y(p) = (high - p) * row
#let stroke-w = 1.6pt

// Last sounding pitch before bar index b (0-based), or none
#let last-pitch-before(b) = {
  let found = none
  for bar in bars.slice(0, b) { for n in bar { if n.at(0) != none { found = n.at(0) } } }
  found
}

// One graph panel for bars first..last (1-based, inclusive)
#let panel(first, last, c, hl) = {
  let t0 = bar-start.at(first - 1)
  let t1 = bar-start.at(last - 1) + bar-len.at(last - 1)
  let unit = graph-w / (t1 - t0)   // one sixteenth note
  let x(t) = gx + (t - t0) * unit
  let gw = graph-w
  box(width: gx + gw + 0.4cm, height: gh + 0.85cm, {
    place(dx: gx, rect(width: gw, height: gh, fill: hl, stroke: none))

    // Pitch axis
    place(line(start: (gx, 0pt), end: (gx, gh), stroke: 0.6pt))
    for p in range(low, high + 1) {
      place(line(start: (gx - 0.08cm, y(p)), end: (gx + 0.08cm, y(p)), stroke: 0.5pt))
      place(dy: y(p) - 0.17cm,
        box(width: gx - 0.15cm, align(right, text(size: 6.5pt, names.at(calc.rem(p, 12))))))
    }

    // Time axis: small tick per eighth, medium per beat, tall per bar
    let ay = gh + 0.25cm
    place(line(start: (gx, ay), end: (gx + gw + 0.2cm, ay), stroke: 0.6pt))
    for b in range(first - 1, last) {
      let s = bar-start.at(b)
      for k in range(0, bar-len.at(b), step: 2) {
        let h = if k == 0 { 0.34cm } else if calc.rem(k, 4) == 0 { 0.16cm } else { 0.08cm }
        place(line(start: (x(s + k), ay - h), end: (x(s + k), ay + 0.06cm), stroke: 0.5pt))
      }
      place(dx: x(s + bar-len.at(b) / 2) - 0.1cm, dy: ay + 0.1cm,
        text(size: 7pt, weight: "bold", fill: c, str(b + 1)))
    }
    place(line(start: (x(t1), ay - 0.34cm), end: (x(t1), ay + 0.06cm), stroke: 0.5pt))

    // Contour: one continuous line. A rest is a dotted line held at the
    // last pitch, and the line carries on from panel 1 into panel 2.
    let prev = last-pitch-before(first - 1)
    let tied = false
    for b in range(first - 1, last) {
      let t = bar-start.at(b)
      for n in bars.at(b) {
        let (p, d) = (n.at(0), n.at(1))
        if p == none {
          if prev != none {
            place(line(start: (x(t), y(prev)), end: (x(t + d), y(prev)),
              stroke: (paint: c, thickness: 1.2pt, dash: "dotted")))
          }
          tied = false
        } else {
          if prev != none and prev != p {
            place(line(start: (x(t), y(prev)), end: (x(t), y(p)), stroke: stroke-w + c))
          } else if prev == p and not tied {
            // repeated pitch: short tick marks the new attack
            place(line(start: (x(t), y(p) - 0.12cm), end: (x(t), y(p) + 0.12cm), stroke: 0.8pt + c))
          }
          place(line(start: (x(t), y(p)), end: (x(t + d), y(p)), stroke: stroke-w + c))
          prev = p
          tied = n.len() > 2
        }
        t += d
      }
    }
  })
}

// ---------- Graph ----------
#text(size: 20pt, weight: "bold", tracking: 0.12em)[MI]
#h(0.5em)
#text(size: 11pt, style: "italic")[by Christopher MacCarthy]
#h(1fr)
#box(fill: red-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: red, size: 8pt, weight: "bold")[bars 1–16])
#h(4pt)
#box(fill: blue-hl, inset: (x: 6pt, y: 3pt), radius: 3pt, text(fill: blue, size: 8pt, weight: "bold")[bars 17–32])
#v(0.3cm)

#panel(1, 16, red, red-hl)
#v(0.5cm)
#panel(17, 32, blue, blue-hl)
#v(0.8cm)

// ---------- Score (engraved with typed-scores, no images) ----------

#let notation(first, bars-in) = score(
  clef: "treble",
  key: "Ab",
  time: "4/4",
  beams: true,
  width: 112,
  scale: 0.85,
  ragged-right: false,
  first-bar-number: first,
  bars: bars-in,
)

#block(fill: red-hl, inset: (x: 8pt, y: 6pt), radius: 4pt, width: 100%, notation(1, (
  (notes: "c5:h b4:e c5:q c5:e ~"),
  (barline: (right: "double"), notes: "c5:w"),
  (notes: "eb5:h b4:h"),
  (notes: "c5:w"),
  (notes: "c5:h b4:e c5:q c5:e ~"),
  (notes: "c5:w"),
  (notes: "b4:e b4:q a4:e ~ a4:q g#4:q"),
  (notes: "g4:h f4:e. f#4:s g4:q"),
  (notes: "r:q ab4 ab4 g4"),
  (notes: "r:q eb5 ~ eb5:e f5 eb5:q"),
  (notes: "db5:h db5:q db5"),
  (notes: "bb4:h. b4:q"),
  (notes: "c5:h b4:e c5:q c5:e ~"),
  (notes: "c5:w"),
  (notes: "eb5:h b4:h"),
  (partial: "2/4", notes: "c5:h"),
)))
#v(-0.1cm)
#block(fill: blue-hl, inset: (x: 8pt, y: 6pt), radius: 4pt, width: 100%, notation(17, (
  (notes: "r:q eb4:e. e4:s f4:q. e4:e"),
  (notes: "db4:e - c5 - cb5 - bb4 ~ bb4:h"),
  (notes: "c5:e. bb4:s ab4:e. f4:s g4:q bb4"),
  (notes: "eb4:w"),
  (notes: "r:q eb4:e. e4:s f4:q. eb4:e"),
  (notes: "d4:e - c5 - cb5 - bb4 ~ bb4:h"),
  (partial: "3/4", notes: "c5:e. b4:s c5:e b4:q bb4:e ~"),
  (notes: "bb4:w"),
  (notes: "r:e. ab4:s bb4:e. eb4:s ab4:e bb4:q eb4:e"),
  (notes: "ab4:e - bb4 - eb4 - ab4 ~ ab4:h"),
  (notes: "r:e. ab4:s bb4:e. ab4:s cb5:q. ab4:e"),
  (notes: "cb5:e - ab4 - bb4 - ab4 ~ ab4 fb4:q eb4:e ~"),
  (notes: "eb4:q eb4:e. e4:s f4:q. eb4:e"),
  (notes: "d4:e - c5 - cb5 - bb4 ~ bb4:h"),
  (notes: "c5:e. bb4:s ab4:e. f4:s g4:q bb4"),
  (barline: (right: "double"), notes: "ab4:h r:h"),
)))