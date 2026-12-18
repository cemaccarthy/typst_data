// Nasal spray bottle label (10 ml glass bottle, 18 mm neck)
// Wrap-around size: 65 x 25 mm. Pure black on white for label printers.
// Edit the values below, then compile:
//   typst compile --font-path fonts nasal-spray-label.typ

#let med = (
  number:    "10",
  name:      "2-CB",        // generic name, e.g. "Fluticasone"
  form:      "Spray",             // shown in the lighter weight after the name
  strength:  "10 mg / spray",
  dose:      "1 spray / nostril",
  frequency: "PRN · ad lib",
  volume:    "10 ml",
  filled:    "2026.12",
  tag:       "NASAL",             // small box on the right of the bar, e.g. "PRN"
  note:      "Shake well. May trigger mania or psychosis in certain individuals. May cause seziures if taken with lithum. Do not operate a motor vehicle while under the effects.",
)

#let ink = black

#set page(width: 65mm, height: 25mm, margin: (x: 2.2mm, y: 1.8mm), fill: white, numbering: none, footer: none)
#set text(font: "Space Mono", size: 5pt, fill: ink)
#set par(leading: 0.35em, spacing: 0pt)
#set block(spacing: 0pt)

// Tracked small-caps label, as in the poster's field labels
#let lbl(body) = text(size: 3.6pt, weight: "bold", tracking: 0.12em, upper(body))
// Wide-tracked meta line, as in the poster's top line
#let meta(body) = text(size: 3.8pt, tracking: 0.28em, upper(body))

#let field(label, value) = stack(spacing: 0.55mm, lbl(label), text(size: 5pt, value))

// Top meta line
#meta[#med.filled #h(0.6em) \/\/ #h(0.6em) #med.volume #h(0.6em) \/\/ #h(0.6em) Intranasal]
#v(1.2mm)

// Title: bold name + regular form, like "Medication Profile"
#text(size: 11pt, weight: "bold", tracking: -0.02em, med.name)#h(0.3em)#text(size: 11pt, med.form)
#v(0.9mm)

// Thick-then-thin rule, as under the poster title
#grid(
  columns: (38%, 1fr),
  align: horizon,
  rect(width: 100%, height: 0.7mm, fill: ink, stroke: none),
  line(length: 100%, stroke: 0.25pt + ink),
)
#v(1.8mm)

// Card header bar
#block(width: 100%, fill: ink, inset: (x: 1.2mm, y: 0.95mm), {
  set text(fill: white)
  grid(
    columns: (auto, 1fr, auto),
    align: horizon,
    column-gutter: 1.2mm,
    text(size: 4pt, med.number),
    text(size: 4.6pt, weight: "bold", tracking: 0.22em, upper(med.name)),
    box(stroke: 0.4pt + white, inset: (x: 0.6mm, y: 0.3mm),
      text(size: 3.4pt, weight: "bold", tracking: 0.12em, med.tag)),
  )
})

// Card body
#block(
  width: 100%,
  stroke: (left: 0.3pt + ink, right: 0.3pt + ink, bottom: 0.3pt + ink),
  inset: (x: 1.2mm, top: 1.1mm, bottom: 1.0mm),
  {
    grid(
      columns: (1fr, 1fr, 0.8fr),
      column-gutter: 1.5mm,
      field("Dose", med.dose),
      field("Frequency", med.frequency),
      field("Strength", med.strength),
    )
    v(1.0mm)
    line(length: 100%, stroke: (paint: ink, thickness: 0.3pt, dash: "loosely-dotted"))
    v(0.9mm)
    text(size: 3.8pt, med.note)
  },
)