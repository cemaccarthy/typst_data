#import "@preview/typsidian:0.0.3": *
#show: typsidian.with(
  theme: "light",
  title: "My Document",
  course: "My Course",
  show-index: true,
  index-entry-list: (
    (
      key: "example",
      short: "An example index entry"
    ),
  )
)