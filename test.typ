#set document(title: "Report", author: "Me")
#set page(paper: "a4", margin: 2.5cm, numbering: "1")
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true)
#set heading(numbering: "1.1")
#show link: set text(blue)

#align(center, text(20pt, weight: "bold")[Report Title])
#align(center)[Me · #datetime.today().display()]

#outline()

= Introduction <intro>
Some text with math $x^2$ and a citation @key.

$ integral_0^1 x dif x = 1/2 $

#figure(rect(width: 4cm, height: 2cm), caption: [A box.]) <fig:box>
See @fig:box and @intro.