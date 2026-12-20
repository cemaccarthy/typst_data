// ─────────────────────────────────────────────────────────────
//  The Fourth Leg — an essay on Aram Saroyan's four-legged "m"
//  Compile with:  typst compile four-legged-m.typ
//  Requires Typst 0.12+ (the glyph is drawn with `curve`, so no
//  external image files are needed).
// ─────────────────────────────────────────────────────────────

#let red    = rgb("#D7263D")
#let blue   = rgb("#1B4E9B")
#let orange = rgb("#F28C28")
#let ink    = rgb("#1A1D24")
#let muted  = rgb("#6B7280")
#let paper  = rgb("#FBFAF7")

// ── THE GLYPH ────────────────────────────────────────────────
// A schematic drawing of Saroyan's m: four legs, three arches.
// `legs: 3` draws an ordinary m; `accent` recolors the last arch
// and leg (the "fourth leg"); `feet` adds typewriter-style serifs.

#let m-path(h, w, a, first, last, stem: true) = {
  let k = 0.5523
  let parts = ()
  if stem {
    parts += (curve.move((first * w, h)), curve.line((first * w, a)))
  } else {
    parts += (curve.move((first * w, a)),)
  }
  for i in range(first, last) {
    parts += (
      curve.cubic((i * w, a * (1.0 - k)), ((i + 0.5 - k / 2.0) * w, 0pt), ((i + 0.5) * w, 0pt)),
      curve.cubic(((i + 0.5 + k / 2.0) * w, 0pt), ((i + 1.0) * w, a * (1.0 - k)), ((i + 1.0) * w, a)),
      curve.line(((i + 1.0) * w, h)),
    )
    if i + 1 < last { parts += (curve.move(((i + 1.0) * w, a)),) }
  }
  parts
}

#let leg-m(x-height: 24pt, color: ink, accent: none, legs: 4, weight: 0.13, feet: false) = {
  let h = x-height
  let w = 0.62 * h
  let a = 0.52 * h
  let t = weight * h
  let pad = t / 2.0
  let shift = if feet { 0.18 * w } else { 0pt }
  let foot(x) = (curve.move((x - 0.18 * w, h)), curve.line((x + 0.18 * w, h)))
  let gw = (legs - 1) * w + t + 2.0 * shift
  let gh = h + t
  let s = (paint: color, thickness: t, cap: "round", join: "round")
  let base = m-path(h, w, a, 0, legs - 1)
  if feet { for i in range(legs) { base += foot(i * w) } }
  if accent == none {
    box(width: gw, height: gh, place(top + left, dx: pad, dy: pad, curve(stroke: s, ..base)))
  } else {
    let extra = m-path(h, w, a, legs - 2, legs - 1, stem: false)
    if feet { extra += foot((legs - 1) * w) }
    box(width: gw, height: gh)[
      #place(top + left, dx: pad, dy: pad, curve(stroke: s, ..base))
      #place(top + left, dx: pad + shift, dy: pad,
        curve(stroke: (paint: accent, thickness: t, cap: "round", join: "round"), ..extra))
    ]
  }
}

// Inline four-legged m, sized to the surrounding text.
#let im(fill: ink) = context {
  let fs = measure(rect(width: 1em, height: 1em)).width
  let h = 0.54 * fs
  box(baseline: 0.08 * h, leg-m(x-height: h, color: fill, weight: 0.16))
}

// The glyph with its legs numbered 1–4 (the fourth in accent).
#let counted-m(x-height: 56pt, color: ink, accent: red, label: muted, accent-label: red) = context {
  let h = x-height
  let w = 0.62 * h
  let t = 0.13 * h
  let g = leg-m(x-height: h, color: color, accent: accent)
  let labels = ()
  for i in range(4) {
    let s = text(size: 9pt, weight: "bold", fill: if i == 3 { accent-label } else { label })[#(i + 1)]
    labels.push(place(top + left, dx: t / 2.0 + i * w - measure(s).width / 2.0, dy: h + t + 5pt, s))
  }
  box(width: measure(g).width, height: h + t + 18pt)[
    #place(top + left, g)
    #labels.join()
  ]
}

// The glyph as a seam: an m (blue) and an n (orange) sharing one stroke.
#let seam-m(x-height: 44pt) = context {
  let h = x-height
  let w = 0.62 * h
  let a = 0.52 * h
  let t = 0.13 * h
  let pad = t / 2.0
  let s(c) = (paint: c, thickness: t, cap: "round", join: "round")
  let lm = text(size: 9pt, weight: "bold", fill: blue)[m]
  let ln = text(size: 9pt, weight: "bold", fill: orange)[n]
  box(width: 3.0 * w + t, height: h + t + 18pt)[
    #place(top + left, dx: pad, dy: pad, curve(stroke: s(blue), ..m-path(h, w, a, 0, 2)))
    #place(top + left, dx: pad, dy: pad, curve(stroke: s(orange), ..m-path(h, w, a, 2, 3)))
    #place(top + left, dx: pad, dy: pad, curve(stroke: s(ink),
      curve.move((2.0 * w, a)), curve.line((2.0 * w, h))))
    #place(top + left, dx: pad + w - measure(lm).width / 2.0, dy: h + t + 5pt, lm)
    #place(top + left, dx: pad + 2.5 * w - measure(ln).width / 2.0, dy: h + t + 5pt, ln)
  ]
}

// A framed plate for the drawings.
#let plate(kicker, drawing, caption) = block(
  width: 100%,
  inset: (x: 14pt, y: 14pt),
  stroke: 0.8pt + muted.lighten(55%),
  radius: 4pt,
  fill: white,
  breakable: false,
  above: 1.5em, below: 1.5em,
)[
  #align(center)[
    #text(size: 8pt, weight: "bold", fill: red, tracking: 0.14em)[#upper(kicker)]
    #v(10pt)
    #drawing
    #v(6pt)
    #text(size: 8.5pt, fill: muted, style: "italic")[#caption]
  ]
]

#set document(title: "The Fourth Leg", author: "An Essay on Aram Saroyan")
#set page(
  paper: "us-letter",
  margin: (x: 1.05in, top: 1in, bottom: 1in),
  fill: paper,
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: muted, tracking: 0.08em)
      #upper[The Fourth Leg] #h(1fr) #upper[Aram Saroyan ·] #h(3pt)
      #box(baseline: 0.5pt, leg-m(x-height: 6.5pt, color: muted, weight: 0.15))
      #v(-6pt)
      #line(length: 100%, stroke: 0.4pt + muted.lighten(50%))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8pt, fill: muted)
      #box(width: 6pt, height: 6pt, fill: red)
      #h(2pt)
      #box(width: 6pt, height: 6pt, fill: orange)
      #h(2pt)
      #box(width: 6pt, height: 6pt, fill: blue)
      #h(1fr)
      #counter(page).display()
    ]
  },
)

#set text(font: "Inter", size: 10.5pt, fill: ink, lang: "en")
#set par(justify: true, leading: 0.78em, spacing: 1.15em)

#show heading.where(level: 1): it => {
  v(1.4em)
  block(below: 0.9em)[
    #set text(size: 9pt, weight: "bold", fill: red, tracking: 0.14em)
    #upper[Part #counter(heading).display("I")]
    #v(-4pt)
    #set text(size: 20pt, weight: "bold", fill: ink, tracking: -0.01em)
    #it.body
    #v(-8pt)
    #box(width: 36pt, height: 3pt, fill: orange)
  ]
}
#set heading(numbering: "I")

#let pull(body, color: blue) = block(
  width: 100%,
  inset: (left: 16pt, y: 6pt),
  stroke: (left: 3pt + color),
  breakable: false,
  above: 1.4em, below: 1.4em,
)[
  #set text(size: 14pt, weight: "medium", fill: color, style: "italic")
  #set par(justify: false, leading: 0.6em)
  #body
]

#let note(title, body, color: orange) = block(
  width: 100%,
  fill: color.lighten(88%),
  inset: 12pt,
  radius: 3pt,
  breakable: false,
  above: 1.3em, below: 1.3em,
)[
  #text(size: 8pt, weight: "bold", fill: color.darken(15%), tracking: 0.12em)[#upper(title)]
  #v(-2pt)
  #set text(size: 9.5pt)
  #body
]

// ── COVER ────────────────────────────────────────────────────
#page(header: none, footer: none, margin: 0pt, fill: ink)[
  #place(top + left, rect(width: 100%, height: 10pt, fill: red))
  #place(top + left, dy: 10pt, rect(width: 62%, height: 6pt, fill: orange))
  #place(top + left, dy: 10pt, dx: 62%, rect(width: 38%, height: 6pt, fill: blue))

  #pad(x: 1.05in, top: 1.3in)[
    #set text(fill: white)
    #text(size: 9pt, weight: "bold", tracking: 0.2em, fill: orange)[A CLOSE READING]
    #v(10pt)
    #text(size: 46pt, weight: "black", tracking: -0.03em)[The Fourth Leg]
    #v(-14pt)
    #text(size: 17pt, weight: "light", fill: white.darken(20%))[
      Why Aram Saroyan's one-letter poem is \ some of the greatest writing in poetry
    ]
  ]

  // Saroyan's m itself: three arches, four legs, the fourth leg in red.
  #place(top + center, dy: 4.5in,
    counted-m(x-height: 118pt, color: orange, accent: red,
      label: white.darken(35%), accent-label: red))
  #place(top + center, dy: 6.9in)[
    #set align(center)
    #set text(size: 9pt, fill: white.darken(35%))
    An ordinary _m_ has two arches and three legs. \
    Saroyan's adds one more — the fourth leg, in red — and with it, everything.
  ]

  #place(bottom + left, dx: 1.05in, dy: -0.8in)[
    #set text(size: 8.5pt, fill: white.darken(40%), tracking: 0.1em)
    #upper[On "m" · from _Complete Minimal Poems_]
  ]
  #place(bottom + left, rect(width: 100%, height: 6pt, fill: blue))
]

// ── OPENING ──────────────────────────────────────────────────
#block(below: 1.6em)[
  #set text(size: 13.5pt, weight: "light", fill: ink)
  #set par(leading: 0.7em, justify: false)
  There is a poem with no words in it. It has no line, no stanza, no rhyme, and no sound
  anyone can say out loud. It is one letter, and the letter is wrong. It may be the most
  perfectly made object in modern American poetry.
]

Aram Saroyan, born in New York in 1943 and the son of the novelist and playwright William Saroyan, became in the
1960s the most radical of the American minimalists. He is best known for _lighght_, a single
misspelled word alone on a page that once provoked a public row over arts funding. But his
smallest poem is smaller still: a lowercase _m_ with one extra leg. Three arches where there
should be two. Four downstrokes where there should be three. The Guinness Book of Records is
widely cited as having named it the shortest poem in the world, a claim that is hard to confirm
with Guinness directly and that has followed the poem around ever since like a carnival sign.

That label is the least interesting thing about it. "Shortest" makes the poem sound like a stunt,
a record set by subtraction. This essay argues the opposite. The four-legged #im() is not what is
left when you take everything away from a poem. It is what you find when you push a poem all the
way down to the point where language begins, and hold it there.

= The Object

Before interpretation, description. The poem as it appears in _Complete Minimal Poems_ (Ugly
Duckling Presse, 2007), and as the Poetry Foundation reproduces it, is a typewritten lowercase
_m_ with an extra leg. Nothing else sits on the page. There is no title in the body of the work;
the poem is generally referred to simply as "m."

#plate("Fig. 1 · The mark",
  counted-m(x-height: 56pt),
  [Three arches, four downstrokes. A schematic drawing — the original is typewritten.])

Three facts about this object matter enormously, and we will return to each.

+ *It is typewritten.* It comes from a machine with a fixed set of keys, a machine that has an
  _m_ key and no key for this. The letter is not drawn; it is made by the same instrument that
  makes every ordinary letter, which means it is an ordinary letter that has gone slightly too far.
+ *It is lowercase.* Not the monumental capital _M_ of signage and initials, but the small,
  running _m_ of the middle of words. It is a working letter, caught off duty.
+ *It is alone.* An extra leg inside a word would look like a typo. On a blank page, the same
  mark becomes a decision.

#pull[The poem is not what is left when you take everything away from a poem. It is what you find when you push a poem down to where language begins.]

= Reading Without Reading

Saroyan called pieces like this "instant" poems, and he was precise about what that means. In
remarks quoted by the Poetry Foundation, he points out that even a five-word poem has a beginning,
a middle and an end, but a one-word poem does not: the whole thing arrives at once. There is no
reading _process_, only seeing.

This is the first great achievement of the poem, and it is easy to miss because it looks like an
absence. Every other poem you have ever read was a sequence. Your eye went left to right, line to
line, and meaning built up in time, the way music does. Saroyan's #im() removes time from the
experience of a poem. You do not get to the end of it. You are always already at the end of it,
and also at the beginning.

What replaces sequence is _attention_. Because there is nothing to move on to, the eye stays.
And when the eye stays on a single letter long enough, the letter starts to come apart. Anyone
who has repeated a word until it turned strange knows this effect. Saroyan builds a poem out of
it. The four-legged #im() is pre-estranged: it arrives already strange, and it rewards the stare
with more strangeness.

#note("A note on looking")[
  Try it. Write an ordinary _m_ and look at it for thirty seconds. Then picture the same letter
  with a third arch. Notice that the extra arch does not feel _added_; it makes the first two
  look suddenly provisional, as if the ordinary _m_ had always been a version that stopped early.
]

= The Arithmetic of Arches

Here is something the alphabet does that we never notice. In most typefaces, a handful of
lowercase letters form a counting sequence of downstrokes:

#v(0.6em)
#align(center)[
  #let cell(glyph, n, color, dashed: false) = box(width: 72pt)[
    #align(center)[
      #box(
        width: 60pt, height: 70pt,
        stroke: if dashed { (paint: color, thickness: 1.2pt, dash: "dashed") } else { 0.8pt + color.lighten(40%) },
        radius: 4pt,
        fill: color.lighten(92%),
      )[
        #align(center + horizon)[#text(size: 40pt, fill: color, weight: "medium")[#glyph]]
      ]
      #v(-4pt)
      #text(size: 8pt, weight: "bold", fill: color, tracking: 0.1em)[#n #if n == "1" [LEG] else [LEGS]]
    ]
  ]
  #cell("ı", "1", blue)
  #cell("n", "2", blue)
  #cell("m", "3", orange)
  #cell(
    box(width: 46pt, height: 48pt)[
      #place(bottom + left, dx: 1.3pt, dy: -8pt, leg-m(x-height: 21.6pt, color: red, weight: 0.15))
    ],
    "4", red, dashed: true,
  )
]
#v(0.4em)
#align(center)[#text(size: 8.5pt, fill: muted, style: "italic")[The alphabet counts to three and stops. The poem takes the next step.]]
#v(0.6em)

One stroke. Two strokes joined by an arch. Three strokes joined by two arches. And then the
alphabet simply stops, as if it ran out of breath. Nothing in the letters we inherited says it
has to stop there; it is a historical accident that it does.

Saroyan's poem takes the next step in a series the alphabet started and abandoned. That is why
the poem feels inevitable rather than arbitrary. It is not a random deformation. It is the
_fourth term_ of a sequence, the answer to a question no one realized the alphabet was asking.
Seen this way, the poem is a tiny piece of speculative fiction about writing itself: a glimpse
of a letter from an alphabet that kept counting.

#pull(color: red)[It is the fourth term of a sequence: the answer to a question no one realized the alphabet was asking.]

= An Alphabet Being Born

The most famous reading of the poem belongs to the critic and poet Bob Grumman, who saw in it
the formation of the alphabet, as though _m_ and _n_ were caught in the middle of separating from
one another. Others have extended the image into biology, describing the poem as a close-up of
an alphabet being born, its letters still dividing like cells.

This is a genuinely profound idea, and the poem earns it. Look again at those four legs and you
can see the seam: an _m_ on the left, an _n_ on the right, sharing a middle stroke the way two
cells share a membrane in the instant before they split. The poem freezes a moment that, in the
real history of writing, took thousands of years: the moment when continuous mark-making
resolved into discrete, separable signs.

#plate("Fig. 2 · The seam",
  seam-m(x-height: 44pt),
  [An _m_ (blue) and an _n_ (orange), sharing one stroke (dark) the instant before they split.])

There is a second birth hidden here, too. Children learning to write produce exactly this
letter. Anyone who has watched a five-year-old form an _m_ has seen the hand keep going,
arch after arch, because the rule for when to stop has not yet settled in. Saroyan's poem is the
letter in the hand of someone still learning what letters are. It belongs to the threshold of
literacy, both the species' and the individual's.

= The Hum

Now consider the sound, or rather the sound the poem does not make.

Of all the letters, _m_ is the most bodily. It is the sound you make with your mouth closed. It is
the first consonant many infants produce, which is why so many languages build their word for
mother around it. It is the sound of eating, of agreement, of pleasure, of thinking: _mmm_. It is
the hum underneath chant and prayer. It is, in short, the sound language makes before it opens
its mouth.

Saroyan's extra leg extends that sound. If an ordinary _m_ is a hum, the four-legged #im() is a
hum held a beat too long: a lingering, a hesitation, a stammer on the edge of speech. And yet,
crucially, the poem cannot actually be pronounced. There is no phoneme for it. It is a silence
shaped exactly like a sound.

#plate("Fig. 3 · The hum, held",
  stack(dir: ltr, spacing: 30pt,
    stack(spacing: 6pt,
      align(center, leg-m(x-height: 34pt, legs: 3, color: muted)),
      align(center, text(size: 8.5pt, fill: muted)[_mmm_])),
    stack(spacing: 6pt,
      align(center, leg-m(x-height: 34pt, legs: 4, color: orange)),
      align(center, text(size: 8.5pt, fill: muted)[_mmmm…_])),
  ),
  [The extra arch lengthens a sound the poem never actually makes.])

#pull(color: orange)[The poem is a silence shaped exactly like a sound: the closed-mouth hum of language, held one beat too long.]

That paradox is where the poem turns from clever to moving. It gives you the shape of the most
primal sound a human makes and then withholds the sound. You are left with the mouth closed,
about to speak, unable to. Every poet who has ever stared at a blank page knows that state. The
four-legged #im() is a portrait of it, made out of the very material it is about.

= The Machine and the Mistake

Return to the first fact: the poem is typewritten.

A typewriter is a machine for preventing invention at the level of the letter. Its whole purpose
is that every _m_ is identical to every other _m_. To make a letter the machine has no key for,
on that machine, is a small act of rebellion against standardization, done with the tools of
standardization. The poem does not escape the typewriter; it makes the typewriter say something
it was never built to say.

#plate("Fig. 4 · The machine's output",
  stack(dir: ltr, spacing: 16pt,
    leg-m(x-height: 30pt, legs: 3, color: muted, feet: true),
    leg-m(x-height: 30pt, legs: 3, color: muted, feet: true),
    leg-m(x-height: 30pt, legs: 3, color: muted, feet: true),
    h(6pt),
    leg-m(x-height: 30pt, legs: 4, color: ink, accent: red, feet: true),
  ),
  [Every _m_ the machine makes is identical — until one isn't.])

And the result looks, at first glance, like an error, the kind of slip a typist would correct
with a dab of white-out. This is the poem's quiet ethic. It finds meaning precisely in the place
where a working writer would see only a mistake to be fixed. It asks us to stop correcting for
a moment and look at what the error contains. Here is a mark nobody intended in the history of
the alphabet, and it turns out to be full.

#note("Context", color: blue)[
  Saroyan's minimal poems emerged alongside concrete poetry, where the visual arrangement of
  letters on the page carries meaning. Much concrete poetry is large and busy, spelling images
  out of hundreds of characters. Saroyan went the other way, toward the single sign. The
  four-legged #im() is concrete poetry's limit case: the smallest possible concrete poem.
]

= The Objection: "That Isn't a Poem"

Every account of this work has to meet the objection head-on, because the poem invites it. Some
argue it belongs to visual art rather than poetry. Others dismiss it because it is not a real
letter and cannot be spoken. A newspaper columnist once joked that, by this standard, a lone
exclamation mark would win the title.

The objection is worth taking seriously, because answering it shows what the poem is doing.

*It is not "just" visual art,* because its entire charge depends on literacy. A person who could
not read would see a squiggle. Only a reader feels the jolt of the wrong letter, the extra arch,
the counting sequence pushed past its end. The poem operates inside the reading mind. It is made
of the alphabet, and it is _about_ the alphabet. That makes it literature in the most literal
sense of the word, which comes from the Latin for "letter."

*It is not unspeakable by failure, but by design.* Its silence is the point, as the previous
section argued. Poems have always worked at the edge of what language can say; this one simply
stands on that edge instead of gesturing toward it.

*And the exclamation-mark joke misses the target.* A lone punctuation mark is an existing sign
placed on a page. Saroyan's #im() is a sign that did not exist until he made it. That is the
difference between pointing at something and inventing it.

= Why It Is Great Writing

Measured by the things we actually value in poems, the four-legged #im() does extraordinarily well.

*Compression.* We praise poems for saying much in little. Here the ratio is almost infinite: an
entire meditation on the origin of writing, the body, silence and error, carried in a single
mark.

*Inevitability.* The greatest lines feel as if they could not have been otherwise. Once you see
the _ı · n · m_ sequence, the fourth leg #im(fill: red) feels exactly that way: not chosen, but
discovered.

*Defamiliarization.* The Russian critic Viktor Shklovsky said art exists to make the stone
stony, to give back the strangeness of things worn smooth by habit. Nothing is more worn smooth
than the letters we read thousands of times a day. Saroyan makes one of them strange again, and
by extension all of them.

*Generosity.* A long poem tells you what to think. This one hands the work to you. Every reader
completes it differently: as a birth, as a stammer, as a hum, as a joke. It is a poem that
assumes its reader is intelligent, and it is rarely wrong.

*Wit and depth at once.* The poem is funny. It is also unexpectedly tender, and genuinely
philosophical. Very few works hold all three registers in the same instant, and this one holds
them in a quarter-inch.

#v(0.8em)
#block(
  width: 100%,
  fill: ink,
  inset: (x: 22pt, y: 20pt),
  radius: 3pt,
)[
  #set text(fill: white)
  #text(size: 8pt, weight: "bold", tracking: 0.16em, fill: orange)[CODA]
  #h(1fr)
  #box(baseline: 1pt, leg-m(x-height: 15pt, color: white, accent: orange))
  #v(2pt)
  #set text(size: 12.5pt, weight: "light")
  #set par(leading: 0.72em)
  Most poems ask us to listen. Saroyan's asks us to look at the place where listening starts.
  It takes the smallest unit of the written world and shows that it was never small, only
  familiar. Four legs, three arches, one letter that should not exist. It stands on the page
  like something newly born, not sure yet whether it is a sound, a picture or a word, and that
  uncertainty is exactly what it has to teach.
  #v(8pt)
  #box(width: 18pt, height: 3pt, fill: red)
  #box(width: 18pt, height: 3pt, fill: orange)
  #box(width: 18pt, height: 3pt, fill: blue)
]

#v(1.2em)
#text(size: 8pt, fill: muted)[
  *A note on the poem itself.* Saroyan's "m" is a copyrighted work. The drawings in this essay
  are schematic reconstructions made for commentary, not reproductions of the typewritten
  original, which can be seen at the Poetry Foundation and in _Complete Minimal Poems_ (Ugly
  Duckling Presse, 2007).
]
