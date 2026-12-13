#set page(
  paper: "us-letter",
  margin: (top: 1in, bottom: 1in, left: 1.25in, right: 1.25in),
)

#set text(
  font: "Times New Roman",
  size: 12pt,
)

#set par(
  justify: true,
  first-line-indent: 0.5in,
  leading: 0.5em,
)

= Introduction
This is where you start writing your document. Typst makes it very easy to set up pages without the verbosity of LaTeX. 

== Subheading
You can use a single equals sign `=` for main headings, and double equals signs `==` for subheadings. 

Here is a new paragraph. Because we set `first-line-indent` in the paragraph settings above, this paragraph will automatically be indented, and the text will be justified to the margins.