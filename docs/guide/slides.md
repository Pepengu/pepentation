# Slides and sections

[← Documentation](../README.md)

Pepentation turns ordinary Typst headings into slides. A level-one heading opens
a section, a level-two heading starts a slide, and a level-three heading starts a
slide that stays out of the table of contents.

## Page geometry

The deck is fixed at a 16:10 aspect ratio. The default `height: 12cm` gives a
page of `19.2cm × 12cm`; changing `height` changes the width in the same
proportion.

```typst
#show: setup-presentation.with(height: 14cm)
```

The top margin holds the navigation header, and the bottom margin reserves room
for the footer when it is enabled.

## Sections

A level-one heading creates a dedicated section title slide and starts a new
section in the header and table of contents.

```typst
= Introduction
```

### Section subtitles

Add a subtitle with heading metadata. The metadata never appears in the heading
text itself.

```typst
= Results #metadata((subtitle: "What we found"))
```

Or use the programmatic form, which is useful when the title is computed:

```typst
#section-slide(title: "Results", subtitle: "What we found")
```

The subtitle placement is controlled by the theme's
`section-subtitle-position` key: `"inside"` (the default) places it inside the
title box, and `"below"` places it under the box.

### Short header labels

Header columns are narrow. Give a long section a shorter header label with
metadata; the full title stays on the section slide and in the table of
contents.

```typst
= A very long section title #metadata((header: "Short label"))
```

A section whose heading has no visible text falls back to its header label in the
header and table of contents.

### Sections without their own slide

A section can be structural only: it appears in the header and table of contents
but does not take a slide of its own.

```typst
= Appendix #metadata((header: "Appendix", section-slide: false))

== Extra material
```

The heading still starts the section and owns the slides below it. It just does
not break the page or draw a section slide.

## Slides

A level-two heading starts a new slide:

```typst
== Motivation
This is the first slide of the section.
```

An empty level-two heading makes a slide without a title:

```typst
==
This slide has no title and is omitted from the table of contents.
```

A level-three heading makes a slide with a title that is not listed in the table
of contents:

```typst
=== Details
This slide has a title, but the outline skips it.
```

Levels four and deeper render as ordinary headings inside the current slide.

## Table of contents

Choose the style with `table-of-contents`:

| Value | Result |
| - | - |
| `"detailed"` | The default. A three-column outline with section titles and their level-two slides, including numbering and page numbers. |
| `"simple"` | A two-column grid of section titles in styled boxes. Only level-one headings appear. |
| `"none"` | No table-of-contents page. |

```typst
#show: setup-presentation.with(table-of-contents: "simple")
```

The table of contents is inserted after the title slide, if one is enabled. It
has no navigation header. Empty-titled slides are skipped. A section that opts
out of its slide with `section-slide: false` still appears as an entry when it
has a title or a header label.

## Locale

`locale` accepts `"EN"` (the default) or `"RU"`. It translates the table of
contents title (`Table of contents` / `Оглавление`) and the month names in the
default footer date. It does not translate your slide content.

```typst
#show: setup-presentation.with(locale: "RU")
```

## A complete skeleton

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
)

= Introduction

== Motivation
The first slide.

==
A slide without a title.

=== Details
A titled slide that is not in the outline.

= Results #metadata((subtitle: "What we found", header: "Results"))

== Summary
The last slide.
```

Next: [Content blocks](blocks.md) and [Cards](cards.md).
