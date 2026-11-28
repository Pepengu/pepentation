# Themes

[← Documentation](../README.md) · [Guide](slides.md)

A theme is a dictionary of colors and a few layout values. Pepentation merges
your dictionary over its defaults, so you only need to set the keys you want to
change. Unknown keys fail the build with a message listing the valid ones.

## Presets

Every preset has a `-dark` variant. The `themes` module is exported alongside
the public API:

```typst
#import "@preview/pepentation:0.4.0": *

#show: setup-presentation.with(
  theme: themes.theme-azure-breeze,
)
```

| Preset | Variant | Description |
| - | - | - |
| `theme-azure-breeze` | `theme-azure-breeze-dark` | Light blue with an airy feel. |
| `theme-crimson-dawn` | `theme-crimson-dawn-dark` | Warm red with energetic tones. |
| `theme-forest-canopy` | `theme-forest-canopy-dark` | Natural green with calming tones. |
| `theme-deep-ocean` | `theme-deep-ocean-dark` | Blue; an enhanced version of the default theme. |
| `theme-twilight-violet` | `theme-twilight-violet-dark` | Purple with elegant, muted tones. |
| `theme-golden-hour` | `theme-golden-hour-dark` | Warm sunset amber. |
| `theme-emerald-glow` | `theme-emerald-glow-dark` | Vibrant emerald green. |
| `theme-ferris` | `theme-ferris-dark` | Warm Rust-orange with a neutral gray backdrop. |

## Customizing a preset

Spread a preset into your theme and override individual keys:

```typst
#show: setup-presentation.with(
  theme: (
    ..themes.theme-azure-breeze,
    primary: rgb("#0055aa"),
    blocks: (
      ..themes.theme-azure-breeze.blocks,
      warning-color: rgb("#f97316"),
    ),
  ),
)
```

Nested dictionaries such as `blocks` merge recursively, so you can also write
only the nested keys you want to change:

```typst
#show: setup-presentation.with(
  theme: (
    blocks: (
      warning-color: rgb("#f97316"),
    ),
  ),
)
```

## Theme keys

### Appearance

| Key | Type | Default | Description |
| - | - | - | - |
| `primary` | color | `rgb("#003365")` | Header, footer edges, title boxes, and the default card accent. |
| `secondary` | color | `rgb("#00649F")` | Secondary accents and the centre footer block. |
| `background` | color | `rgb("#FFFFFF")` | Page background. |
| `main-text` | color | `rgb("#000000")` | Body text. |
| `sub-text` | color | `rgb("#FFFFFF")` | Text on `primary` backgrounds. |
| `sub-text-dimmed` | color | `rgb("#FFFFFF")` | Dimmed text on `primary` backgrounds. |
| `code-background` | color | `luma(240)` | Background of inline code. |
| `code-text` | color or `none` | `none` | Inline-code text color; `none` inherits the surrounding color. |
| `dark` | boolean | `false` | Marks a dark theme; affects derived code-chip and card-accent colors. |

### Sections, table of contents, and cards

| Key | Type | Default | Description |
| - | - | - | - |
| `section-subtitle-size` | length | `1em` | Font size of a section subtitle. |
| `section-subtitle-position` | `"inside"` or `"below"` | `"inside"` | Whether the subtitle sits inside or below the section title box. |
| `toc-background` | color | `primary` at 5% opacity | Background of table-of-contents entries. |
| `toc-text` | color | `primary` | Text color of table-of-contents entries. |
| `toc-stroke` | color | `primary` lightened by 50% | Border of table-of-contents entries. |
| `card-background` | color | black at 6% opacity | Default card background. |

### Blocks

| Key | Default |
| - | - |
| `blocks.definition-color` | `gray` |
| `blocks.warning-color` | `red` |
| `blocks.remark-color` | `orange` |
| `blocks.hint-color` | `green` |
| `blocks.info-color` | `blue` |
| `blocks.example-color` | `purple` |
| `blocks.quote-color` | `luma(200)` |
| `blocks.success-color` | `rgb("#22c55e")` |
| `blocks.failure-color` | `rgb("#ef4444")` |

The `dark` flag also changes the code-chip colors derived for blocks and cards:
light themes darken the chip against their tint, dark themes lighten it.

## Reading the theme

Use `resolve-theme` when you want the complete theme as plain values:

```typst
#let my-theme = resolve-theme(themes.theme-azure-breeze)

#show: setup-presentation.with(theme: my-theme)

#rect(fill: my-theme.primary, width: 2em)
```

| Function | Needs `context`? | Description |
| - | - | - |
| `resolve-theme(theme)` | No | Resolve a preset or dictionary over the defaults and return plain values. |
| `active-theme()` | Yes | The theme the current presentation resolved to. |
| `theme-color(key, fallback: none)` | Yes | One color by top-level or dotted key, such as `"primary"` or `"blocks.info-color"`. |
| `theme-text(key, fallback: none)[..]` | No | Text in a theme color. |
| `theme-box(key, fallback: none, radius: 1em, inset: 1em)[..]` | No | A box filled with a theme color. |
| `with-theme(t => ..)` | No | Run a function with the resolved theme; the function receives the theme dictionary. |
| `theme-block-code-background(type)` | Yes | The inline-code background a block of `type` uses, e.g. `"warning"`. |
| `theme-card-code-background()` | Yes | The inline-code background a card uses. |
| `theme-header-dim-color()` | Yes | The dimmed color the header uses for inactive sections. |

```typst
#show: setup-presentation.with(theme: themes.theme-forest-canopy)

#context rect(fill: theme-color("blocks.info-color"), width: 2em)

#theme-text("primary")[Highlighted text]

#with-theme(t => [
  #rect(fill: t.secondary, width: 2em)
])
```

All accessors validate their keys. A typo reports the invalid segment and the
valid keys instead of failing with a bare dictionary error.

See [Content blocks](blocks.md#colors) for the block color overrides and the
[API reference](../reference/api.md#themes) for signatures.
