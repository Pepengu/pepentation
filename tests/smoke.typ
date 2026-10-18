// Compiles the library from source, exercising the content blocks and the
// `card-grid` layout branches the template does not reach.
#import "../lib.typ": *

#show: setup-presentation.with(
  title-slide: (enable: true, title: "Smoke test", authors: ("Author",), institute: "Institute"),
  footer: (enable: true, title: "Smoke test", institute: "Institute", authors: ("Author",)),
  table-of-contents: "detailed",
  header: true,
  tracker: true,
  locale: "EN",
)

= Content blocks

== Every block

#definition[*Definition.* A definition.]
#warning[*Warning.* A caution.]
#remark[*Remark.* A note.]
#hint[*Hint.* A tip.]
#info[*Info.* A fact.]
#example[*Example.* A demonstration.]
#quote[*Quote.* A citation.]
#success[*Success.* A positive result.]
#failure[*Failure.* A negative result.]

= Cards

== A single card

#card("Title", [Body with inline `code`.], accent: "blocks.info-color")

#card("No bar", [Body.], edge: none)

== Placement

A cell may span columns or rows, skip a slot, or name its own coordinates.

#card-grid(
  columns: 3,
  numbered: true,
  edge: (left, top, top, right),
  ("One", [first]),
  (: title: [Spanner], body: [spans two columns], colspan: 2),
  none,
  ("Two", [third]),
  (title: [Row span], body: [over two rows], rowspan: 2),
  ("Three", [body]),
  (: title: [Placed], body: [at an explicit cell], x: 0, y: 3),
)

== Passthrough

A caller's own `grid.cell` keeps its coordinates, and an `hline` is passed
through to `grid`.

#card-grid(
  columns: 2,
  ("One", [first]),
  grid.cell(x: 1, y: 0)[own cell],
  ("Two", [starts row two]),
)

#card-grid(
  columns: 2,
  ("Above", [first]),
  grid.hline(),
  ("Below", [second]),
)
