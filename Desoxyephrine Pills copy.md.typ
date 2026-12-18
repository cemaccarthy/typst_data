// Prescription label template — wide-mouth amber reagent bottle
// Pure black on white for label printers. Space Mono throughout.
//
// Pick your bottle size below. Label sizes leave a few mm free on each side
// of the wrap so the ends don't overlap and peel.
//   "30ml"  -> bottle ~38 mm wide x 77 mm tall  -> label 85 x 30 mm
//   "60ml"  -> bottle ~46 mm wide x 85 mm tall  -> label 100 x 35 mm
//   "120ml" -> bottle 52 mm wide x 100 mm tall  -> label 120 x 45 mm  (4 oz packer)

#let bottle = "120ml"

#let rx = (
  drug:       "Oxycodone HCl",
  strength:   "5 mg",
  form:       "Tablets",
  directions: "Take 1-3 tablets by mouth as needed.",
  patient:    "Christopher MacCarthy",
  rx-number:  "292734",
  din:        "02319977",
  filled:     "2026.12.17",
  quantity:   "30",
  refills:    "2",
  prescriber: "Christopher MacCarthy",
  use-by:     "2027.12",
  pharmacy:   "MacCarthy Pharmaceuticals",
  address:    "26909 33 Avenue · Aldergrove, BC",
  phone:      "604-308-3634",
  note:       "Keep out of reach of children. Store at room temperature. May cause drowsiness. Do not operate motor vehicles after taking this medication.",
  warning:    "May cause dependence and addiction",   // set to none to hide the box
)

// ---------------------------------------------------------------------------

#let sizes = (
  "30ml":  (w: 85mm,  h: 30mm),
  "60ml":  (w: 100mm, h: 35mm),
  "120ml": (w: 120mm, h: 45mm),
)
#let dim = sizes.at(bottle)
#let k = dim.h / 35mm          // scale every size from the 35 mm design
#let pt(n) = n * k * 1pt
#let mm(n) = n * k * 1mm

#let ink = black

#set page(width: dim.w, height: dim.h, margin: (x: mm(2.6), y: mm(2.2)),
  fill: white, numbering: none, footer: none)
#set text(font: "Space Mono", size: pt(5.6), fill: ink)
#set par(leading: 0.35em, spacing: 0pt)
#set block(spacing: 0pt)

#let lbl(body) = text(size: pt(4), weight: "bold", tracking: 0.12em, upper(body))
#let meta(body) = text(size: pt(4.2), tracking: 0.26em, upper(body))
#let field(label, value) = stack(spacing: mm(0.7), lbl(label), text(size: pt(5.6), value))
#let sep = [#h(0.55em)\/\/#h(0.55em)]

// Warning box width; also reserves room on the right of the title
#let warn-w = if rx.warning == none { 0mm } else { mm(22) }

// Warning box, top right corner
#if rx.warning != none {
  place(top + right, block(
    width: warn-w,
    stroke: pt(0.3) + ink,
    inset: (x: mm(1.1), y: mm(0.9)),
    {
      set par(leading: 0.3em)
      block(fill: ink, inset: (x: mm(0.7), y: mm(0.4)),
        grid(columns: 2, column-gutter: mm(0.8), align: horizon,
          box(width: mm(1.9), height: mm(1.7), {
            polygon(fill: white, stroke: none,
              (0mm, mm(1.7)), (mm(0.95), 0mm), (mm(1.9), mm(1.7)))
            place(top + left, dx: mm(0.83), dy: mm(0.52),
              rect(width: mm(0.24), height: mm(0.64), fill: ink, stroke: none))
            place(top + left, dx: mm(0.83), dy: mm(1.27),
              rect(width: mm(0.24), height: mm(0.22), fill: ink, stroke: none))
          }),
          text(size: pt(4), weight: "bold", tracking: 0.14em, fill: white)[WARNING]))
      v(mm(0.7))
      align(right, text(size: pt(4), weight: "bold", upper(rx.warning)))
    },
  ))
}

// Top meta line: Rx number, fill date, DIN
#meta[Rx #rx.rx-number #sep #rx.filled #sep DIN #rx.din]
#v(mm(1.3))

// Title: bold drug + regular strength/form.
// Starts at title-max and shrinks automatically to fit long names on one line;
// below title-min it stops shrinking and wraps to a second line instead.
#let title-max = pt(9)
#let title-min = pt(6)
#let title(sz) = text(size: sz, weight: "bold", tracking: -0.02em, rx.drug) + h(0.3em) + text(size: sz, rx.strength + " " + rx.form)
#layout(size => {
  let avail = size.width - warn-w - mm(1.5)
  let w = measure(title(title-max)).width
  let sz = if w > avail { calc.max(title-max * (avail / w) * 0.98, title-min) } else { title-max }
  block(width: avail, title(sz))
})
#v(mm(1))

// Thick-then-thin rule, stopping short of the warning box
#grid(
  columns: (38%, 1fr, warn-w + mm(1.5)),
  align: horizon,
  rect(width: 100%, height: mm(0.75), fill: ink, stroke: none),
  line(length: 100%, stroke: pt(0.25) + ink),
  [],
)
#v(mm(2.3))

// Card header bar: patient
#block(width: 100%, fill: ink, inset: (x: mm(1.3), y: mm(1)), {
  set text(fill: white)
  grid(
    columns: (1fr, auto),
    align: horizon,
    column-gutter: mm(1.2),
    text(size: pt(5), weight: "bold", tracking: 0.2em, upper(rx.patient)),
    box(stroke: pt(0.4) + white, inset: (x: mm(0.7), y: mm(0.35)),
      text(size: pt(3.8), weight: "bold", tracking: 0.12em)[RX ONLY]),
  )
})

// Card body
#block(
  width: 100%,
  stroke: (left: pt(0.3) + ink, right: pt(0.3) + ink, bottom: pt(0.3) + ink),
  inset: (x: mm(1.3), top: mm(1.5), bottom: mm(1.3)),
  {
    // Directions get the most space
    text(size: pt(6.2), weight: "bold", rx.directions)
    v(mm(1.9))
    grid(
      columns: (0.7fr, 0.7fr, 1.3fr, 0.9fr),
      column-gutter: mm(1.5),
      field("Qty", rx.quantity),
      field("Refills", rx.refills),
      field("Prescriber", rx.prescriber),
      field("Use by", rx.use-by),
    )
    v(mm(1.5))
    line(length: 100%, stroke: (paint: ink, thickness: pt(0.3), dash: "loosely-dotted"))
    v(mm(1.2))
    text(size: pt(3.9), rx.note)
    v(mm(0.9))
    text(size: pt(3.9), weight: "bold", tracking: 0.06em,
      upper(rx.pharmacy) + sep + rx.address + sep + rx.phone)
  },
)