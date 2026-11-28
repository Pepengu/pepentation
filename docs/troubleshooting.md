# Troubleshooting

[← Documentation](README.md)

## The build says `pepentation: unknown key`

A configuration dictionary contains a key the package does not define. The error
lists the valid keys. Common causes:

- A typo such as `titel` instead of `title`.
- A nested theme key that is not under `blocks`.
- A key placed at the top level instead of inside `title-slide` or `footer`.

See [Configuration](reference/configuration.md) for the accepted keys.

## The footer build fails

The footer needs more than `footer.max-lines` rows at `footer.min-text-size`.
The error names the labels that did not fit. Try:

- Shorten `footer.authors`, `footer.institute`, or `footer.title`.
- Lower `footer.min-text-size`.
- Raise `footer.max-lines` (every row reserves `footer.line-height` of slide
  height on every content page).
- Raise `footer.line-height` if the band is reported as too short for its
  reserved space.

Nothing is truncated by design. See
[Header and footer](guide/header-footer.md#sizing-and-overflow).

## A header title is truncated

Header columns are narrow and titles are capped at two lines. Give the section a
shorter label; the full title stays on the section slide and in the table of
contents:

```typst
= A very long section title #metadata((header: "Short label"))
```

The progress tracker also collapses when a section has many slides. The
collapsed glyphs are not clickable by design.

## The table of contents is missing a slide

Only level-one sections and level-two slides are listed. Check that:

- The slide uses `==`, not `===`.
- An untitled slide (`==` with no title) is expected to be skipped.
- A `section-slide: false` section still appears as a section entry; its slides
  appear only if they are level-two headings with titles.

See [Slides and sections](guide/slides.md#table-of-contents).

## `@preview/pepentation:0.4.0` is not found

The version in the import must match a published package or the local package
directory. For local work, stage the repository under
`{data-dir}/typst/packages/local/pepentation/0.4.0` and import
`@local/pepentation:0.4.0`, or use `--package-path` as described in
[Development](development.md#local-package-setup).

## The bundle export does not work

Bundle export is experimental and requires Typst 0.15 with the feature enabled:

```sh
typst compile --features bundle --format bundle bundle.typ out/
```

It is not available in the Typst web app. Outside a bundle, compile the PDF and
extract the payload with `typst eval` instead. See
[Speaker notes](guide/speaker-notes.md#fallback-without-a-bundle).

## pdfpc shows no notes

Check that:

- `speaker-notes: true` is set in `setup-presentation`.
- The `.pdfpc` file has the same base name as the PDF and sits next to it.
- The notes were attached to the correct slide page.
- The bundle output contains the sidecar (`out/main.pdfpc`).

If the sidecar exists but contains no notes, confirm that the notes are attached
to the slides you expect and that the build regenerated the sidecar after the
notes were added.

## pympress shows no notes

pympress does not read `.pdfpc` sidecars. It expects notes in PDF annotations or
rendered notes pages, which Pepentation does not produce yet. Use pdfpc for
`.pdfpc` support.

## A theme color is rejected

Theme keys are validated. Use a top-level key such as `"primary"` or a dotted key
such as `"blocks.info-color"`:

```typst
#context rect(fill: theme-color("blocks.info-color"), width: 2em)
```

The error names the invalid segment and lists the valid keys at that level. See
[Themes](guide/themes.md#theme-keys).

## A card grid looks wrong

- `columns` must be at least `1`.
- `gutter` and `row-gutter` are lengths, not arrays.
- A cell's `colspan` cannot exceed the grid's column count.
- With both `x` and `y`, the cell must fit at that exact position.
- `width` and `height` are set by `card-grid`; do not set them on a cell.

See [Cards](guide/cards.md#spans-skips-and-placement).
