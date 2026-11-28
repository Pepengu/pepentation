# Configuration

[← Documentation](../README.md) · [Reference](api.md)

Every deck is configured once with `setup-presentation`, applied as a show rule
at the top of the file:

```typst
#import "@preview/pepentation:0.4.0": *

#show: setup-presentation.with(
  title-slide: (
    enable: true,
    title: "Presentation title",
    authors: ("Presenter One", "Presenter Two"),
    institute: "Example organization",
  ),
  footer: (
    enable: true,
    title: "Short title",
    authors: ("Presenter One", "Presenter Two"),
    institute: "Example org.",
  ),
  table-of-contents: "detailed",
  header: true,
  locale: "EN",
)

= Introduction
== First slide
```

## Top-level options

| Option | Type | Default | Description |
| - | - | - | - |
| `title-slide` | dictionary or `none` | `(enable: false, title: none, authors: (), institute: none)` | Title-slide configuration. |
| `footer` | dictionary or `none` | Disabled footer with the defaults below | Footer configuration. |
| `theme` | dictionary or `none` | The default theme | Color and layout theme. See [Themes](../guide/themes.md). |
| `height` | length | `12cm` | Slide height. The width follows the fixed 16:10 aspect ratio. |
| `table-of-contents` | `"none"`, `"detailed"`, or `"simple"` | `"detailed"` | Table-of-contents style. |
| `header` | boolean | `true` | Show the navigation header. |
| `tracker` | boolean | `true` | Draw the progress dots in the header. |
| `locale` | `"EN"` or `"RU"` | `"EN"` | Locale for the table-of-contents title and default footer date. |
| `speaker-notes` | boolean | `false` | Collect speaker notes into the pdfpc payload. |

## Title slide

| Option | Type | Default | Description |
| - | - | - | - |
| `enable` | boolean | `false` | Show the title slide. |
| `title` | string or content | `none` | Full title. |
| `authors` | array | `()` | Presenter names, joined with commas. |
| `institute` | string or content | `none` | Organization name. |

The title slide has no header and no footer, and uses a wider page margin than
content slides.

## Footer

| Option | Type | Default | Description |
| - | - | - | - |
| `enable` | boolean | `false` | Show the footer. |
| `title` | string or content | `none` | Short title in the centre block. |
| `authors` | array | `()` | Presenter names in the left block. |
| `institute` | string or content | `none` | Organization name in the left block. |
| `date` | string, content, or `none` | Current month and year | Date in the right block. |
| `text-size` | length | `9pt` | Size of the presenters and title. |
| `secondary-size` | length | `7.5pt` | Size of the organization, date, and page number. |
| `min-text-size` | length | `7pt` | Smallest size before the footer may wrap. |
| `line-height` | length | `13pt` | Height of one footer row. |
| `max-lines` | integer | `2` | Rows the footer may use before the build fails. Also the room reserved on every content page. |

The footer never truncates. It shrinks text to `min-text-size`, then wraps up to
`max-lines` rows, and fails the build if the labels still do not fit. See
[Header and footer](../guide/header-footer.md#footer) for the layout details.

A disabled footer reserves no page margin. An enabled footer reserves
`max-lines` rows on every content page, even when a particular page needs fewer.

## Strict keys

Configuration dictionaries are validated:

- `title-slide`, `footer`, and `theme` reject unknown top-level keys.
- Nested dictionaries such as `theme.blocks` reject unknown keys and report the
  dotted path.
- The error message names the invalid key and lists the valid ones.

This catches typos that would otherwise be ignored:

```text
pepentation: unknown key "titel" in title-slide; valid keys: enable, title, authors, institute
```

## Examples

A minimal deck with a title slide and no footer:

```typst
#show: setup-presentation.with(
  title-slide: (
    enable: true,
    title: "Presentation title",
    authors: ("Presenter One",),
  ),
)
```

A deck with a footer and a custom theme:

```typst
#show: setup-presentation.with(
  footer: (
    enable: true,
    title: "Short title",
    authors: ("Presenter One", "Presenter Two"),
    institute: "Example org.",
  ),
  theme: (
    ..themes.theme-forest-canopy,
    primary: rgb("#166534"),
  ),
  table-of-contents: "simple",
  tracker: false,
)
```
