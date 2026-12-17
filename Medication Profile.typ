// ============================================================================
//  MEDICATION PROFILE POSTER — companion to the monthly calendar
//  Font: Space Mono (Regular + Bold)        Page: Tabloid 11 × 17 in, portrait
//  Structures: drawn from SMILES with the typed-smiles package
//  Compile:  typst compile medication-poster.typ     (needs Typst 0.15+)
// ============================================================================

#import "@preview/typed-smiles:0.14.0": smiles

// ---- SECTION 1 · PHARMACOLOGY (in the order given) ---------------------------
#let meds = (
  (
    name: "Escitalopram",
    tag: none,
    therapeutic: "Antidepressant; anxiolytic",
    pharm: "Selective serotonin reuptake inhibitor (SSRI)",
    moa: "Blocks the serotonin transporter (SERT), raising synaptic serotonin. The pure S-enantiomer of citalopram; also binds an allosteric site on SERT.",
    metab: "Hepatic: CYP2C19, CYP3A4, CYP2D6 → S-desmethylcitalopram. t½ ≈ 27–32 h.",
    smiles: "CN(C)CCC[C@@]1(c2ccc(F)cc2)OCc2cc(C#N)ccc21",
  ),
  (
    name: "Aripiprazole",
    tag: none,
    therapeutic: "Atypical antipsychotic; adjunct in depression",
    pharm: "Dopamine D2 partial agonist (third-generation)",
    moa: "Partial agonist at D2 and 5-HT1A, antagonist at 5-HT2A; stabilizes dopamine signalling rather than fully blocking it.",
    metab: "Hepatic: CYP2D6, CYP3A4 → dehydro-aripiprazole (active). t½ ≈ 75 h.",
    smiles: "Clc1cccc(N2CCN(CCCCOc3ccc4CCC(=O)Nc4c3)CC2)c1Cl",
  ),
  (
    name: "Pregabalin",
    tag: none,
    therapeutic: "Anxiolytic; anticonvulsant; neuropathic pain",
    pharm: "Gabapentinoid (α2δ ligand)",
    moa: "Binds the α2δ-1 subunit of voltage-gated calcium channels, reducing calcium influx and release of glutamate, norepinephrine and substance P.",
    metab: "Negligible (< 2 %); excreted unchanged by the kidneys. t½ ≈ 6 h.",
    smiles: "CC(C)C[C@H](CN)CC(=O)O",
  ),
  (
    name: "Propranolol",
    tag: none,
    therapeutic: "Antihypertensive; physical symptoms of anxiety",
    pharm: "Non-selective β-adrenergic blocker",
    moa: "Competitively blocks β1 and β2 receptors, blunting adrenaline-driven racing heart, tremor and sweating.",
    metab: "Extensive hepatic first-pass: CYP2D6, CYP1A2, glucuronidation. t½ ≈ 3–6 h.",
    smiles: "CC(C)NCC(O)COc1cccc2ccccc12",
  ),
  (
    name: "Atomoxetine",
    tag: none,
    therapeutic: "ADHD treatment (non-stimulant)",
    pharm: "Selective norepinephrine reuptake inhibitor (NRI)",
    moa: "Inhibits the norepinephrine transporter (NET), raising norepinephrine and dopamine in the prefrontal cortex.",
    metab: "Hepatic: CYP2D6 → 4-hydroxyatomoxetine. t½ ≈ 5 h (≈ 20 h in CYP2D6 poor metabolizers).",
    smiles: "CNCC[C@@H](Oc1ccccc1C)c1ccccc1",
  ),
  (
    name: "Dextroamphetamine",
    tag: "ER · IR",
    therapeutic: "CNS stimulant for ADHD",
    pharm: "Amphetamine (phenethylamine sympathomimetic)",
    moa: "Enters neurons via DAT/NET, disrupts VMAT2 storage and reverses the transporters, releasing dopamine and norepinephrine; TAAR1 agonist.",
    metab: "Hepatic (CYP2D6); much excreted unchanged in urine. t½ ≈ 10–12 h.",
    smiles: "C[C@H](N)Cc1ccccc1",
  ),
  (
    name: "Finasteride",
    tag: none,
    therapeutic: "Androgenetic hair loss; BPH",
    pharm: "5α-reductase inhibitor (4-azasteroid)",
    moa: "Inhibits type II 5α-reductase, blocking conversion of testosterone to dihydrotestosterone (DHT).",
    metab: "Hepatic: CYP3A4. t½ ≈ 5–6 h.",
    smiles: "CC(C)(C)NC(=O)[C@H]1CC[C@H]2[C@@H]3CC[C@H]4NC(=O)C=C[C@]4(C)[C@H]3CC[C@]12C",
  ),
  (
    name: "Tretinoin",
    tag: "TOPICAL",
    therapeutic: "Acne; photoaging",
    pharm: "Retinoid (all-trans retinoic acid)",
    moa: "Activates nuclear retinoic acid receptors (RAR-α/β/γ), normalizing follicular keratinization and speeding skin-cell turnover.",
    metab: "Minimal systemic absorption when applied to skin; absorbed drug is oxidized by CYP26 (and CYP2C8).",
    smiles: "CC1=C(C(C)(C)CCC1)/C=C/C(C)=C/C=C/C(C)=C/C(=O)O",
  ),
  (
    name: "Clonazepam",
    tag: "PRN",
    therapeutic: "Anxiolytic (panic); anticonvulsant",
    pharm: "Benzodiazepine",
    moa: "Positive allosteric modulator of GABA-A receptors, increasing how often the chloride channel opens.",
    metab: "Hepatic: CYP3A4 nitroreduction → 7-aminoclonazepam, then N-acetylation. t½ ≈ 30–40 h.",
    smiles: "O=C1CN=C(c2ccccc2Cl)c2cc([N+](=O)[O-])ccc2N1",
  ),
)

// ---- SECTION 2 · SCHEDULE (in the order given) --------------------------------
#let times = ("08:00", "14:00", "16:00", "20:00", "21:00")

// doses: one entry per time above (none = not taken then); prn: as-needed dose
#let schedule = (
  (name: "Escitalopram",      note: none,     dose: "20 mg",   route: "Oral",    doses: ("20 mg", none, none, none, none),      prn: none,   total: "20 mg"),
  (name: "Aripiprazole",      note: none,     dose: "4 mg",    route: "Oral",    doses: ("4 mg", none, none, none, none),       prn: none,   total: "4 mg"),
  (name: "Pregabalin",        note: none,     dose: "150 mg",  route: "Oral",    doses: ("150 mg", none, none, "150 mg", none), prn: none,   total: "300 mg"),
  (name: "Propranolol",       note: none,     dose: "20 mg",   route: "Oral",    doses: ("20 mg", "20 mg", none, none, none),   prn: none,   total: "40 mg"),
  (name: "Atomoxetine",       note: none,     dose: "50 mg",   route: "Oral",    doses: ("50 mg", none, none, none, none),      prn: none,   total: "50 mg"),
  (name: "Dextroamphetamine", note: "ER",     dose: "30 mg",   route: "Oral",    doses: ("30 mg", none, none, none, none),      prn: none,   total: "30 mg"),
  (name: "Dextroamphetamine", note: "IR",     dose: "20 mg",   route: "Oral",    doses: (none, none, "20 mg", none, none),      prn: none,   total: "20 mg"),
  (name: "Finasteride",       note: none,     dose: "1.25 mg", route: "Oral",    doses: ("1.25 mg", none, none, none, none),    prn: none,   total: "1.25 mg"),
  (name: "Tretinoin",         note: "0.05 %", dose: "0.05 %",  route: "Topical", doses: (none, none, none, none, "Apply"),      prn: none,   total: "1 application"),
  (name: "Clonazepam",        note: "PRN",    dose: "1 mg",    route: "Oral",    doses: (none, none, none, none, none),         prn: "1 mg", total: "As needed"),
)

// ============================================================================
//  DESIGN TOKENS (sampled from the monthly calendar)
// ============================================================================
#let navy       = rgb("#1f355a")
#let blue       = rgb("#2c4f7f")
#let ink        = rgb("#2b2f36")
#let body-ink   = rgb("#4a4f57")
#let muted      = rgb("#9aa3b0")
#let grid-line  = rgb("#cdd3de")
#let dot        = rgb("#d3d8e1")
#let tint-bg    = rgb("#f4f6fa")
#let hol-bar    = rgb("#9b1c1c")
#let hol-bg     = rgb("#f3e4e4")
#let hol-ink    = rgb("#922424")
#let ev-bar     = rgb("#2338b5")
#let ev-bg      = rgb("#e6e9f6")
#let ev-ink     = rgb("#3647a3")

#let dots = tiling(size: (10pt, 10pt))[
  #place(dx: 5pt, dy: 5pt, circle(radius: 0.4pt, fill: dot))
]

// ============================================================================
//  LAYOUT
// ============================================================================
#set page(width: 11in, height: 17in, margin: (x: 0.55in, top: 0.5in, bottom: 0.45in))
#set text(font: "Space Mono", size: 8pt, fill: ink)
#set par(leading: 0.45em)

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }
#let spaced(s, amount: 0.14em) = text(tracking: amount, s)

#let tag(bar, bg, content, width: 100%) = block(
  width: width, fill: bg, radius: (right: 2pt), spacing: 0pt,
  stroke: (left: 2.4pt + bar),
  inset: (left: 5pt, right: 4pt, y: 3pt),
  content,
)

#let dotted(body, inset: 8pt) = block(width: 100%, height: 100%, inset: inset, {
  place(top + left, dx: -inset, dy: -inset,
    rect(width: 100% + 2 * inset, height: 100% + 2 * inset, fill: dots, stroke: none))
  body
})

// Fit a structure into a fixed box, scaling down only if needed
#let structure(s, w, h) = context {
  let mol = smiles(s, style: "acs", fg: navy, font: "Space Mono", undepicted-stereo: "omit")
  let m = measure(mol)
  let f = calc.min(w / m.width, h / m.height, 1.0)
  box(width: w, height: h, align(center + horizon, scale(f * 100%, reflow: true, mol)))
}

// ---- Header -------------------------------------------------------------------
#let legend-swatch(bar, bg) = box(baseline: 0.5pt, {
  box(width: 2.4pt, height: 8pt, fill: bar)
  box(width: 7pt, height: 8pt, fill: bg)
})

#let header = {
  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    {
      text(size: 8pt, fill: muted, spaced(amount: 0.2em,
        "2026.12  //  " + str(meds.len()) + " MEDICATIONS  //  " + str(times.len()) + " DOSING TIMES + PRN"))
      v(-2pt)
      text(size: 40pt, weight: "bold", fill: navy, "Medication")
      h(14pt)
      text(size: 40pt, fill: blue, "Profile")
    },
    box(inset: (bottom: 8pt), text(fill: muted, size: 8.5pt, {
      legend-swatch(ev-bar, ev-bg); h(5pt); [Scheduled]; h(16pt)
      legend-swatch(hol-bar, hol-bg); h(5pt); [As needed]
    })),
  )
  v(6pt)
  block(width: 100%, height: 4pt, {
    place(top, line(length: 100%, stroke: 0.7pt + blue))
    place(top + left, dy: 0.35pt, rect(width: 22%, height: 3pt, fill: blue))
  })
}

#let section-title(n, s) = block(width: 100%, above: 0pt, below: 8pt, {
  text(size: 9pt, weight: "bold", fill: blue, spaced(amount: 0.2em, pad2(n) + "  //  " + s))
  v(-3pt)
  line(length: 100%, stroke: 0.5pt + grid-line)
})

// ---- Section 1: medication cards ------------------------------------------------
#let field(label, value) = block(spacing: 0pt, below: 9pt, {
  text(size: 6.2pt, weight: "bold", fill: blue, spaced(amount: 0.16em, label))
  v(4pt, weak: true)
  text(fill: body-ink, value)
})

#let card(i, m) = grid(
  columns: 1fr,
  rows: (18pt, 1fr),
  stroke: (x, y) => if y == 0 { none } else { 0.5pt + grid-line },
  fill: (x, y) => if y == 0 { blue } else { white },
  inset: 0pt,
  // name bar — same as the calendar's day-of-week bar
  block(width: 100%, height: 100%, inset: (x: 8pt), align(horizon,
    grid(columns: (auto, 1fr, auto), align: horizon, column-gutter: 7pt,
      text(size: 7pt, fill: rgb("#a9bad3"), pad2(i + 1)),
      text(size: 8pt, weight: "bold", fill: white, spaced(upper(m.name))),
      if m.tag != none {
        box(fill: if m.tag == "PRN" { hol-bg } else { ev-bg }, radius: 1.5pt, inset: (x: 3pt, y: 1.8pt),
          text(size: 6pt, weight: "bold", fill: if m.tag == "PRN" { hol-ink } else { ev-ink }, m.tag))
      },
    ))),
  dotted(inset: 9pt, grid(
    rows: (1fr, auto),
    {
      field("THERAPEUTIC CLASS", m.therapeutic)
      field("PHARMACOLOGICAL CLASS", m.pharm)
      field("MECHANISM OF ACTION", m.moa)
      field("METABOLISM", m.metab)
    },
    {
      line(length: 100%, stroke: (paint: grid-line, thickness: 0.5pt, dash: "dotted"))
      v(5pt)
      layout(size => structure(m.smiles, size.width, 0.94in))
    },
  )),
)

#let cards(card-h) = grid(
  columns: (1fr,) * 3,
  rows: card-h,
  column-gutter: 9pt,
  row-gutter: 9pt,
  ..meds.enumerate().map(((i, m)) => card(i, m)),
)

// ---- Section 2: schedule table ----------------------------------------------------
#let dose-chip(d, prn: false) = tag(width: auto,
  if prn { hol-bar } else { ev-bar },
  if prn { hol-bg } else { ev-bg },
  text(size: 7.5pt, weight: "bold", fill: if prn { hol-ink } else { ev-ink }, d),
)

#let schedule-table = {
  let head(s, align-to: left) = block(width: 100%, height: 100%, inset: (x: 7pt),
    align(align-to + horizon, text(size: 7pt, weight: "bold", fill: white, spaced(s))))
  let cell(body) = block(width: 100%, height: 100%, inset: (x: 6pt),
    align(horizon, body))
  grid(
    columns: (1.7in, 0.7in, 0.7in) + (1fr,) * times.len() + (0.72in, 1.12in),
    rows: (20pt,) + (21pt,) * schedule.len(),
    inset: 0pt,
    stroke: (x, y) => if y == 0 { (x: 0.5pt + rgb("#5b77a0")) } else { 0.5pt + grid-line },
    fill: (x, y) => if y == 0 { blue }
                    else if x >= 3 and x < 3 + times.len() and calc.even(x) { tint-bg }
                    else { white },
    head("MEDICATION"), head("DOSE"), head("ROUTE"),
    ..times.map(t => head(t, align-to: center)),
    head("PRN", align-to: center), head("DAILY TOTAL"),
    ..schedule.map(r => (
      cell({
        text(weight: "bold", fill: ink, r.name)
        if r.note != none { h(5pt); text(size: 6.5pt, fill: muted, r.note) }
      }),
      cell(text(fill: body-ink, r.dose)),
      cell(text(fill: body-ink, r.route)),
      ..r.doses.map(d => cell(if d != none { dose-chip(d) })),
      cell(if r.prn != none { dose-chip(r.prn, prn: true) }),
      cell(text(weight: "bold", fill: if r.prn != none { hol-ink } else { navy }, r.total)),
    )).flatten(),
  )
}

// ============================================================================
//  PAGE
// ============================================================================
#header
#v(12pt)
#section-title(1, "PHARMACOLOGY")
#cards(3.53in)
#v(16pt)
#section-title(2, "DAILY SCHEDULE")
#schedule-table
#v(1fr)
#align(right, text(size: 6.5pt, fill: muted,
  "Personal reference only. Follow the directions from your prescriber and pharmacist."))