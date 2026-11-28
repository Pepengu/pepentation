# API reference

[← Documentation](../README.md) · [Reference](configuration.md)

Importing the package brings the documented API and the `themes` presets into
scope:

```typst
#import "@preview/pepentation:0.4.0": *
```

The internal modules (`utils`, `layout`, `blocks`, `cards`, `notes`, `toc`) are
not part of the public surface.

## Setup and structure

### `setup-presentation`

```typst
#let setup-presentation(
  title-slide: none,
  footer: none,
  theme: none,
  height: 12cm,
  table-of-contents: "detailed",
  header: true,
  tracker: true,
  locale: "EN",
  speaker-notes: false,
  content,
)
```

Applies the presentation layout as a show rule. See
[Configuration](configuration.md) for every option and default.

### `section-slide`

```typst
#section-slide(title: none, subtitle: none)
```

Creates a level-one heading for a section slide. `title` is required. The section
appears in the header and table of contents. Equivalent to writing
`= Title #metadata((subtitle: ..))`.

## Content blocks

Each block takes one content argument and returns a styled box. All nine share
the same signature:

```typst
#let definition(content)
#let warning(content)
#let remark(content)
#let hint(content)
#let info(content)
#let example(content)
#let quote(content)
#let success(content)
#let failure(content)
```

Their colors come from the theme's `blocks` dictionary. See
[Content blocks](../guide/blocks.md).

## Cards

### `card`

```typst
#let card(
  title,
  body,
  num: none,
  accent: none,
  edge: left,
  fill: none,
  width: 100%,
  height: auto,
)
```

Draws one card. `accent` and `fill` accept a color or a theme key. `edge` accepts
`left`, `right`, `top`, `bottom`, or `none`. See [Cards](../guide/cards.md#a-single-card).

### `card-grid`

```typst
#let card-grid(
  columns: 2,
  gutter: 10pt,
  row-gutter: none,
  edge: left,
  accent: none,
  numbered: false,
  fill: none,
  ..cells,
)
```

Draws a grid whose cells are cards. A cell can be a `(title, body)` pair, a
dictionary of card options, plain body content, `none` for a skip, or a `grid`
element passed through. See [Cards](../guide/cards.md#a-grid-of-cards).

## Themes

```typst
#let resolve-theme(theme)
#let active-theme()
#let theme-color(key, fallback: none)
#let theme-text(key, fallback: none, body)
#let theme-box(key, fallback: none, radius: 1em, inset: 1em, body)
#let with-theme(body)
#let theme-block-code-background(block-type)
#let theme-card-code-background()
#let theme-header-dim-color()
```

| Function | Context required | Returns |
| - | - | - |
| `resolve-theme(theme)` | No | A complete theme dictionary of plain values. |
| `active-theme()` | Yes | The resolved theme of the current presentation. |
| `theme-color(key, fallback: none)` | Yes | The color at a top-level or dotted key. |
| `theme-text(key, fallback: none, body)` | No | The body styled with a theme color. |
| `theme-box(key, fallback: none, radius: 1em, inset: 1em, body)` | No | The body in a box filled with a theme color. |
| `with-theme(body)` | No | Calls `body` with the resolved theme. |
| `theme-block-code-background(block-type)` | Yes | The inline-code background for a block type such as `"warning"`. |
| `theme-card-code-background()` | Yes | The inline-code background for a card. |
| `theme-header-dim-color()` | Yes | The dimmed header color for inactive sections. |

`theme-color`, `theme-block-code-background`, `theme-card-code-background`, and
`theme-header-dim-color` read the live state, so they need a `context` block.
`theme-text`, `theme-box`, and `with-theme` supply that context themselves.

The `themes` module exports the presets and `default-theme`:

```typst
#show: setup-presentation.with(theme: themes.theme-azure-breeze)
```

See [Themes](../guide/themes.md) for the preset list and every theme key.

## Speaker notes

### `speaker-note`

```typst
#speaker-note(body)
```

Attaches an invisible note to the current slide. A `raw` block is kept verbatim
as Markdown; any other content is flattened to plain text. Requires
`speaker-notes: true` in `setup-presentation` to be collected.

### `pdfpc-bundle-assets`

```typst
#pdfpc-bundle-assets(pretty: true)
```

Writes the `.pdfpc` sidecar of every PDF document with a payload in a bundle
export next to that PDF. Call it at the top level, outside every `#document(..)`.
Outside a bundle export it does nothing. `pretty: false` writes compact JSON.

See [Speaker notes](../guide/speaker-notes.md) for the bundle entrypoint and the
`typst eval` fallback.
