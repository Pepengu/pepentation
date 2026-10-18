// Compiles every configuration shape the strict merge accepts: a preset spread
// with an override, a fully spelled out footer, and a partial theme resolved up
// front. A regression in the unknown-key check that is too lenient shows up as a
// compile failure here only if it rejects a valid key.
#import "../lib.typ": *

#let my-theme = resolve-theme((..themes.theme-crimson-dawn, secondary: rgb("#000000")))

#show: setup-presentation.with(
  title-slide: (enable: true, title: "Config", authors: ("A",), institute: "I"),
  footer: (
    enable: true,
    title: "Config",
    authors: ("A",),
    institute: "I",
    date: "2026",
    text-size: 9pt,
    secondary-size: 7.5pt,
    min-text-size: 7pt,
    line-height: 13pt,
    max-lines: 2,
  ),
  theme: (..themes.theme-azure-breeze, primary: rgb("#ff0000")),
  table-of-contents: "simple",
  header: true,
  tracker: false,
  locale: "EN",
)

= Section

== Slide

#card-grid(columns: 2, ("One", [a]), ("Two", [b]))

#rect(fill: my-theme.secondary, width: 2em)

#context rect(fill: theme-color("primary"), width: 2em)

#with-theme(t => rect(fill: t.primary, width: 2em))

#context rect(fill: theme-block-code-background("info"), width: 2em)

#context rect(fill: theme-card-code-background(), width: 2em)

#context text(fill: theme-header-dim-color())[dim]
