# Content blocks

[← Documentation](../README.md) · [Guide](slides.md)

Pepentation provides nine full-width blocks for highlighting common kinds of
content. Each block is a tinted box with rounded corners, and inline code inside
a block gets a chip derived from the block's color.

| Block | Color | Use it for |
| - | - | - |
| `#definition[..]` | Gray | Definitions, theorems, important concepts. |
| `#warning[..]` | Red | Warnings, cautions, and pitfalls. |
| `#remark[..]` | Orange | Remarks and additional observations. |
| `#hint[..]` | Green | Hints, tips, and suggestions. |
| `#info[..]` | Blue | Facts, details, and context. |
| `#example[..]` | Purple | Worked examples and demonstrations. |
| `#quote[..]` | Neutral gray | Quotations and citations. |
| `#success[..]` | Green | Successful outcomes and positive results. |
| `#failure[..]` | Red | Errors, failures, and things to avoid. |

## Example

```typst
#definition[
  *Greatest common divisor.*
  The function `gcd(a, b)` returns the largest integer that divides both
  arguments.
]

#warning[
  *Undefined case.*
  `gcd(0, 0)` is mathematically undefined; reject it explicitly.
]

#remark[
  *Symmetry.*
  `gcd(a, b)` equals `gcd(b, a)`, which makes a useful test.
]

#hint[
  *Reducing fractions.*
  Divide both parts by their greatest common divisor.
]
```

The blocks accept arbitrary content, including lists, raw blocks, and multiple
paragraphs. They are boxes rather than figures, so they flow with the rest of the
slide body.

## Colors

Each block reads its color from the theme's `blocks` dictionary:

| Block | Theme key |
| - | - |
| Definition | `blocks.definition-color` |
| Warning | `blocks.warning-color` |
| Remark | `blocks.remark-color` |
| Hint | `blocks.hint-color` |
| Info | `blocks.info-color` |
| Example | `blocks.example-color` |
| Quote | `blocks.quote-color` |
| Success | `blocks.success-color` |
| Failure | `blocks.failure-color` |

Override them per deck:

```typst
#show: setup-presentation.with(
  theme: (
    blocks: (
      warning-color: rgb("#f97316"),
      success-color: rgb("#0d9488"),
    ),
  ),
)
```

Theme dictionaries merge over the defaults, so you only need the keys you want to
change. See [Themes](themes.md) for the full theme reference and the
[API reference](../reference/api.md#content-blocks) for the function signatures.
