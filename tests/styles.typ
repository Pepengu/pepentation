// Compiles the alternate table-of-contents style and the header/tracker and
// locale switches the template does not exercise.
#import "../lib.typ": *

#show: setup-presentation.with(
  footer: (enable: true, title: "Заголовок", authors: ("А. Один",), institute: "Институт"),
  table-of-contents: "simple",
  header: true,
  tracker: false,
  locale: "RU",
)

= Раздел без слайда #metadata((header: "Раздел", section-slide: false))

== Первый слайд

#card-grid(
  columns: 2,
  ("Один", [первый]),
  (: title: [Два], body: [второй], y: 0),
  ("Три", [третий]),
)

= Второй раздел #metadata((header: "Второй", subtitle: "Подзаголовок"))

== Слайд с подзаголовком

#card-grid(
  columns: 2,
  ("Один", [первый]),
  (: title: [Два], body: [второй], x: 0, y: 1),
  (: title: [Три], body: [третий], rowspan: 2),
  none,
)
