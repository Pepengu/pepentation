# Pepentation documentation

Pepentation is a Typst template for clean presentation slides. It is built for
talks and technical presentations that need structure: sections, navigation, a
table of contents, content blocks, cards, and speaker notes.

**Requirements:** Typst 0.15 or newer.

## Installation

Import the published package:

```typst
#import "@preview/pepentation:0.4.0": *
```

Or start a new project from the template:

```sh
typst init @preview/pepentation:0.4.0
```

For local development, see [Development](development.md).

## Your first deck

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

== Motivation
Slides are level-two headings.

==
A level-two heading with no title makes a slide without a title.

=== Details
A level-three heading makes a slide that stays out of the table of contents.
```

Build the deck with:

```sh
typst compile main.typ
```

`template/main.typ` is a fully configured example deck, and
`template/bundle.typ` shows how to export speaker notes next to the PDF.

## Documentation map

### Guide

| Page | What it covers |
| - | - |
| [Slides and sections](guide/slides.md) | Page geometry, headings, section metadata, and table-of-contents styles. |
| [Content blocks](guide/blocks.md) | The nine styled blocks and how their colors follow the theme. |
| [Cards](guide/cards.md) | `card` and `card-grid`, including combining them with content blocks, spans, placement, and numbering. |
| [Header and footer](guide/header-footer.md) | Navigation, progress dots, footer sizing, and overflow behavior. |
| [Themes](guide/themes.md) | Presets, every theme key, and the theme accessor API. |
| [Speaker notes](guide/speaker-notes.md) | Notes, `.pdfpc` export, and presenting with pdfpc. |

### Reference

| Page | What it covers |
| - | - |
| [Configuration](reference/configuration.md) | Every `setup-presentation` option and its default. |
| [API reference](reference/api.md) | The public functions and their signatures. |

### Project

| Page | What it covers |
| - | - |
| [Gallery](gallery.md) | Screenshots of the template. |
| [Development](development.md) | Local setup, tests, screenshots, and releases. |
| [Upgrading](upgrading.md) | Changes between releases. |
| [Troubleshooting](troubleshooting.md) | Common build and presentation problems. |

## Getting help

Report bugs and request features in the
[GitHub repository](https://github.com/Pepengu/pepentation/issues). The
[changelog](../CHANGELOG.md) lists every release.
