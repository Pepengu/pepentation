# Speaker notes

[← Documentation](../README.md) · [Guide](slides.md)

Speaker notes stay invisible on the slide and travel with the deck into a
`.pdfpc` sidecar that presenter consoles such as [pdfpc](https://pdfpc.github.io/)
show on the speaker screen.

## Adding notes

Place a note anywhere in a slide body:

```typst
== Motivation
#speaker-note[Spend a minute on the problem statement.]

First slide content.
```

A note can also be written as a raw block. A `raw` block is passed through as
Markdown, which pdfpc renders on the speaker screen; any other content is
flattened to plain text.

````typst
#speaker-note(```md
## Reminders
- speak slowly
- mention the demo
```)
````

Notes are grouped by the page they appear on. Several notes on one slide are
joined with a blank line. Notes are invisible in the PDF itself.

Enable collection in the setup:

```typst
#show: setup-presentation.with(speaker-notes: true)
```

## Exporting the sidecar

Bundle export is the recommended path. One command writes both the PDF and the
`.pdfpc` sidecar:

```sh
typst compile --features bundle --format bundle bundle.typ out/
# -> out/main.pdf and out/main.pdfpc
```

`bundle.typ` calls `pdfpc-bundle-assets()` at the top level, outside every
`#document(..)`, and pulls the deck into a document:

```typst
// bundle.typ
#import "@preview/pepentation:0.4.0": pdfpc-bundle-assets

#pdfpc-bundle-assets()

#document("main.pdf", include "main.typ")
```

`pdfpc-bundle-assets(pretty: false)` writes compact JSON instead of indented
JSON. The function writes one sidecar per PDF document that carries a
`<pepentation-pdfpc>` payload, named after the document: `slides/deck.pdf` gets
`slides/deck.pdfpc`.

Bundle export is experimental and requires `--features bundle` (or
`TYPST_FEATURES=bundle`). It is not available in the Typst web app. Outside a
bundle export, `pdfpc-bundle-assets()` does nothing, so the same file still
compiles to a plain PDF.

## Fallback without a bundle

If you do not use a bundle, compile the deck and extract the payload with
`typst eval`:

```sh
typst compile main.typ main.pdf
typst eval --root . --pretty \
  'query(<pepentation-pdfpc>).first().value' --in main.typ > main.pdfpc
```

`typst query` is deprecated; `typst eval` is the replacement.

## Presenting

Install [pdfpc](https://pdfpc.github.io/) with your package manager — for example
`apt install pdfpc`, `dnf install pdfpc`, or `pacman -S pdfpc` — and open the PDF:

```sh
pdfpc main.pdf
```

pdfpc reads the sidecar automatically when it sits next to the PDF.

[pympress](https://github.com/Cimbali/pympress) does not read `.pdfpc`. It shows
notes from PDF annotations or rendered notes pages instead; that layout is not
produced by Pepentation yet.

## Notes and pages

A note belongs to the physical page it is written on, not to the heading that
started the slide. Put the note after the slide heading and before the next slide
starts. If a section slide or the table of contents sits between two content
slides, the page numbers in the sidecar account for it.
