# Header and footer

[← Documentation](../README.md) · [Guide](slides.md)

The navigation header sits at the top of every content slide, and the footer
optionally sits at the bottom. The title slide disables both; section title
slides and the table-of-contents page disable only the header.

## Header

The header is a fixed-height navigation aid: one left-aligned column per section,
with the current section highlighted and the others dimmed. A progress tracker
under each section title shows the slides in that section.

- Section titles are set at `9pt`, are never shrunk, wrap to at most two lines,
  and are truncated with `…` after that.
- The current section uses the theme's `sub-text` color; the others use the same
  color at 50% transparency.
- The tracker uses `•` for slides already passed, `●` for the current slide, and
  `◦` for upcoming slides.
- The tracker is capped at three rows. If at most a quarter of the slides do not
  fit, a trailing `…` marks the omitted ones; otherwise the slides are bucketed
  into equal runs, one glyph per run.
- Clicking a section title jumps to the start of that section. Clicking a dot
  jumps to the slide it marks. The collapsed glyphs of an overlong tracker are
  not clickable.

Disable the whole header with `header: false`:

```typst
#show: setup-presentation.with(header: false)
```

Or keep the header and hide only the dots with `tracker: false`:

```typst
#show: setup-presentation.with(tracker: false)
```

Long section titles can be shortened for the header without changing the section
slide or table of contents:

```typst
= A very long section title #metadata((header: "Short label"))
```

## Footer

The footer is a band of three blocks with fixed width shares:

| Block | Width | Contents | Text size |
| - | - | - | - |
| Left | 40% | Presenters, with the organization at the right edge | `9pt` / `7.5pt` |
| Centre | 35% | Short title | `9pt` |
| Right | 25% | Date and page number | `7.5pt` |

The left and right blocks use the theme's `primary` color; the centre block uses
`secondary`. The band is as wide as the page, so it reaches both page edges.

```text
+---------------------------------------------------------------------------+
| Presenter One        |    Short title    |  Example org.  May 2026  3/12 |
+---------------------------------------------------------------------------+
```

### Sizing and overflow

The footer never truncates a label.

- Text starts at `footer.text-size` and `footer.secondary-size`.
- Both tiers shrink in half-point steps down to `footer.min-text-size` while the
  labels fit.
- Only after shrinking may a label wrap, up to `footer.max-lines` rows.
- One row is `footer.line-height` plus `2pt` of padding above and below, so the
  default single-row band is `17pt` and a two-row band is `30pt`.
- The content pages always reserve room for `max-lines` rows, even when a
  particular page needs fewer. Unused reservation shows as page background.
- If the footer cannot fit within `max-lines` at `min-text-size`, the build fails
  with a message naming the authors, title, and date and suggesting the knobs to
  turn. Nothing is silently dropped.

### Footer options

| Option | Default | Description |
| - | - | - |
| `enable` | `false` | Show the footer. |
| `title` | `none` | Short title in the centre block. |
| `authors` | `()` | Presenter names in the left block. |
| `institute` | `none` | Organization name in the left block. |
| `date` | Current month and year | Date in the right block. |
| `text-size` | `9pt` | Size of the presenters and title. |
| `secondary-size` | `7.5pt` | Size of the organization, date, and page number. |
| `min-text-size` | `7pt` | Lower bound for automatic shrinking. |
| `line-height` | `13pt` | Height of one footer row. |
| `max-lines` | `2` | Rows the footer may use before the build fails. Also the room reserved on every content page. |

```typst
#show: setup-presentation.with(
  footer: (
    enable: true,
    title: "Short title",
    authors: ("Presenter One", "Presenter Two"),
    institute: "Example org.",
    text-size: 9pt,
    secondary-size: 7.5pt,
    min-text-size: 7pt,
    line-height: 13pt,
    max-lines: 2,
  ),
)
```

A deck whose footer always fits on one row can reclaim body height with
`max-lines: 1`; each row costs `line-height` of slide height on every content
page.

The header and footer share a common sizing model, so the two bands scale
together. See [Configuration](../reference/configuration.md) for all options and
[Themes](themes.md) for the colors they use.
