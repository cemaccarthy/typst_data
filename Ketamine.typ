// Nasal spray bottle label (10 ml glass bottle, 18 mm neck)
// Wrap-around size: 65 x 25 mm. Pure black on white for label printers.

#let med = (
  name:      "Ketamine",        // generic name, e.g. "Fluticasone"
  form:      "HCl",             // shown in the lighter weight after the name
  strength:  "20 mg / spray",
  dose:      "6 sprays / nostril",
  frequency: "Once Weekly",
  volume:    "10 ml",
  filled:    "2026.12",
  tag:       "NASAL",             // small box on the right of the bar, e.g. "PRN"
  note:      "Adminster 2 sprays, then wait ten minutes. Repeat 2 more times. May Cause Drowsiness and dissociation. Do not operate a motor vehcile while under the effects.",
  warning:   "May cause dependence and addiction",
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

// Warning box, top right corner
#place(top + right, block(
  width: 19mm,
  stroke: 0.3pt + ink,
  inset: (x: 1mm, y: 0.8mm),
  {
    set par(leading: 0.3em)
    block(fill: ink, inset: (x: 0.6mm, y: 0.35mm),
      grid(columns: 2, column-gutter: 0.7mm, align: horizon,
        box(width: 1.7mm, height: 1.5mm, {
          polygon(fill: white, stroke: none,
            (0mm, 1.5mm), (0.85mm, 0mm), (1.7mm, 1.5mm))
          // exclamation mark: bar + dot
          place(top + left, dx: 0.74mm, dy: 0.45mm,
            rect(width: 0.22mm, height: 0.58mm, fill: ink, stroke: none))
          place(top + left, dx: 0.74mm, dy: 1.13mm,
            rect(width: 0.22mm, height: 0.2mm, fill: ink, stroke: none))
        }),
        text(size: 3.6pt, weight: "bold", tracking: 0.14em, fill: white)[WARNING]))
    v(0.6mm)
    text(size: 3.6pt, weight: "bold", upper(med.warning))
  },
))

// Top meta line
#meta[#med.filled #h(0.6em) \/\/ #h(0.6em) #med.volume #h(0.6em) \/\/ #h(0.6em) Intranasal]
#v(1.2mm)

// Title: bold name + regular form, like "Medication Profile"
#text(size: 11pt, weight: "bold", tracking: -0.02em, med.name)#h(0.3em)#text(size: 11pt, med.form)
#v(0.9mm)

// Thick-then-thin rule, as under the poster title (stops short of the warning box)
#grid(
  columns: (38%, 1fr, 20.5mm),
  align: horizon,
  rect(width: 100%, height: 0.7mm, fill: ink, stroke: none),
  line(length: 100%, stroke: 0.25pt + ink),
  [],
)
#v(1.8mm)

// Card header bar
#block(width: 100%, fill: ink, inset: (x: 1.2mm, y: 0.95mm), {
  set text(fill: white)
  grid(
    columns: (1fr, auto),
    align: horizon,
    column-gutter: 1.2mm,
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