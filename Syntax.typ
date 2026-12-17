 #set text(
  font: "Libertinus Serif",
  size: 11pt,
)

#title[
  How to Write Using the Typset "Typst"
]

== 1. Writing in Typst

Let's start by writing the introduction. All we need to do is start writing the text into the first line of our editor.

```typst
Here is our introduction for our article on writing with the typset language known as "Typst". Typst is very useful for formatting documents, writing mathematical formulae, and writing academic papers.
```

Our introduction will render as:
#box(stroke: 0.7pt, inset: 7pt)[Here is our introduction for our article on writing with the typset language known as "Typst". Typst is very useful for formatting documents, writing mathematical formulae, and writing academic papers.]

Next, we'll insert a heading into our document. Most of Typst uses basic markup formatting. To add a heading, enter the = character and to emphasize some text with italics, enclose it in \_underscores\_.

```typst
= Here is Our Heading

Here is our introduction for our article on writing with the typset language known as "Typst". Typst is very useful for formatting documents, writing mathematical formulae, and writing academic papers.
```

_which will render as:_

#box(stroke: 0.7pt, inset: 7pt)[= 
  Here is Our Heading

  Here is our introduction for our article on writing with the typset language known as "Typst". Typst is     very useful for formatting documents, writing mathematical formulae, and writing academic papers.
]

To add a new paragraph, just add a blank line in between two lines of text. If that paragraph needs a subheading, produce it by typing == instead of =. The number of = characters determines the nesting level of the heading.

Now we'll add a a numbered list to our document. For each item of the list, we type a + character at the beginning of the line. Typst will automatically number the items.

```typst
+ this is the first entry within our list
+ this is the second entry
+ this is our last entry
```

_which will render as:_

#box(stroke: 0.7pt, inset: 7pt)[
  + this is the first entry within our list
  + this is the second entry
  + this is our last entry
]

If we wanted to add a bulleted list, we would use the - character instead of the + character. We can also nest lists: For example, we can add a sub-list to the first item of the list above by indenting it.

```typst
+ point 1
  - indent A
  - indent B
+ point 2
+ point 3
```

_which will render as:_

#box(stroke: 0.7pt, inset: 7pt)[
  + point 1
    - indent A
    - indent B
  + point 2
  + point 3
]
