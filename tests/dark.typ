// Compiles the dark theme branch: Ferris Dark exercises dark block and card
// code chips, which no other test deck reaches.
#import "../lib.typ": *

#show: setup-presentation.with(
  title-slide: (enable: true, title: "Dark", authors: ("Author",), institute: "Institute"),
  footer: (enable: true, title: "Dark", institute: "Institute", authors: ("Author",)),
  theme: themes.theme-ferris-dark,
  table-of-contents: "detailed",
  header: true,
  locale: "EN",
)

= Dark

== Blocks

#definition[*Definition.* A definition.]
#warning[*Warning.* A caution.]
#remark[*Remark.* A note.]
#hint[*Hint.* A tip.]
#info[*Info.* A fact.]
#example[*Example.* A demonstration.]
#quote[*Quote.* A citation.]
#success[*Success.* A positive result.]
#failure[*Failure.* A negative result.]

== Cards and code

#card-grid(
  columns: 2,
  numbered: true,
  ("One", [inline `code`]),
  ("Two", [more inline `code`]),
)

#context rect(fill: theme-block-code-background("info"), width: 2em)
#context rect(fill: theme-card-code-background(), width: 2em)
#context text(fill: theme-header-dim-color())[dim]
