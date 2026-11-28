// Exercises speaker notes: the payload builder is reached with `speaker-notes`
// enabled, and CI extracts `<pepentation-pdfpc>` with `typst query` to check the
// note text survives.
#import "../lib.typ": *

#show: setup-presentation.with(
  title-slide: (enable: true, title: "Notes", authors: ("Author",), institute: "Institute"),
  footer: (enable: true, title: "Notes", institute: "Institute", authors: ("Author",)),
  table-of-contents: "simple",
  header: true,
  locale: "EN",
  speaker-notes: true,
)

= Notes

== First slide

#speaker-note[plain note for the first slide]

#speaker-note(```md
## Markdown note
- one
- two
```)

Body text.

== Second slide

#speaker-note[A second slide note.]

Body text.
