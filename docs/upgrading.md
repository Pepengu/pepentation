# Upgrading

[← Documentation](README.md)

## 0.3 to 0.4

### Minimum compiler

Pepentation 0.4 requires Typst 0.15.0 or newer.

### Theme accessors renamed

The accessors now share the `theme-` prefix:

| 0.3 name | 0.4 name |
| - | - |
| `block-code-background(type)` | `theme-block-code-background(type)` |
| `card-code-background()` | `theme-card-code-background()` |
| `header-dim-color()` | `theme-header-dim-color()` |

### `theme-state` removed

The top-level `theme-state` binding is no longer exported. Read the live theme
with `active-theme()`, or use one of the helpers:

```typst
#context rect(fill: active-theme().primary, width: 2em)
#context rect(fill: theme-color("primary"), width: 2em)
```

### Internal modules are private

`import ...: *` now brings the documented API and the `themes` presets only. The
`utils`, `layout`, `blocks`, `cards`, `notes`, and `toc` modules are implementation
detail.

### Configuration keys are strict

`title-slide`, `footer`, and `theme` reject unknown keys. A typo that used to be
ignored now fails the build with the key name and the list of valid keys. Check
your configuration against [Configuration](reference/configuration.md).

### The footer no longer truncates

The footer shrinks text to `footer.min-text-size`, then wraps up to
`footer.max-lines` rows. If it still does not fit, the build fails instead of
dropping information. Shorten the labels, lower `min-text-size`, or raise
`max-lines`; every row reserves `line-height` of slide height on every content
page. See [Header and footer](guide/header-footer.md#footer).

### New in 0.4

- `card` and `card-grid` with grid placement, spans, numbering, and per-cell
  options.
- `speaker-note` and `pdfpc-bundle-assets` for `.pdfpc` sidecars.
- Clickable header section names and progress dots.
- `tracker: false` to hide only the dots.
- `theme-*` accessors for reading the resolved theme.

## 0.2 to 0.3

- Section subtitles, set with heading metadata or `section-slide`.
- `section-slide: false` to keep a section in the header and table of contents
  without giving it a slide.
- Per-section header labels with `metadata((header: ".."))`.
- A bounded header: titles wrap to at most two lines, trackers to three rows.

See the [changelog](../CHANGELOG.md) for the full release history.
