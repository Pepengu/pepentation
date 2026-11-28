# Cards

[← Documentation](../README.md) · [Guide](slides.md)

A card is a tinted panel with an accent bar along one edge, a title, and a body.
Cards are for laying a slide out in short pieces rather than running text.
`card-grid` draws a grid of them with the placement rules of Typst's `grid`.

## A single card

```typst
#card(
  "Reading a result",
  [
    The header stays at a fixed height, so a long section name never pushes the
    body down. A card is for one short piece of that, not for a paragraph.
  ],
  accent: "blocks.info-color",
)
```

### `card` parameters

| Parameter | Type | Default | Description |
| - | - | - | - |
| `title` | string, content, or `none` | required | The card's title. |
| `body` | content or `none` | required | The card's body. |
| `num` | string, content, or `none` | `none` | A label set before the title, such as `"01"` or `"A"`. |
| `accent` | color, theme key, or `none` | `none` | The accent bar color. The number uses a legible shade of it. `none` uses the theme's `primary`. |
| `edge` | `left`, `right`, `top`, `bottom`, or `none` | `left` | The side the accent bar is drawn on. `none` draws no bar. |
| `fill` | color, theme key, or `none` | `none` | The card background. `none` uses the theme's `card-background`. |
| `width` | length, relative, or `auto` | `100%` | The card's width. |
| `height` | length or `auto` | `auto` | The card's height. `card-grid` sets this itself. |

The body uses a slightly smaller font than the slide, and its text is slightly
dimmed. Inline code inside a card gets a chip derived from the card background so
it stays readable.

## A grid of cards

```typst
#card-grid(
  columns: 3,
  ("Problem", [What needs to change?]),
  ("Approach", [How will you do it?]),
  ("Result", [What did you learn?]),
)
```

Every card in a row gets the height of the tallest card in that row, so the row
lines up along its bottom edge.

### `card-grid` parameters

| Parameter | Type | Default | Description |
| - | - | - | - |
| `columns` | integer or array | `2` | The number of equal columns, or an array of track sizes as in `grid`. |
| `gutter` | length | `10pt` | Gap between columns. |
| `row-gutter` | length or `none` | `none` | Gap between rows. `none` uses `gutter`. |
| `edge` | alignment, `none`, or array | `left` | The accent-bar side. An array is cycled over the cards in reading order. |
| `accent` | color, theme key, or `none` | `none` | The accent for cards that do not set their own. |
| `numbered` | boolean | `false` | Number the cards in reading order, starting at `01`. |
| `fill` | color, theme key, or `none` | `none` | The background for cards that do not set their own. |
| `..cells` | cells | required | The cards, skips, and grid elements to place. |

`card-grid` sets each card's width and height. Do not set `width` or `height` on
a card inside a grid.

### Cell forms

A cell is written in one of these forms:

| Form | Meaning |
| - | - |
| `("Title", [Body])` | A titled card. |
| `[Body]` | A card with no title. |
| `(title: [..], body: [..], edge: left, ...)` | A card with per-cell options. |
| `none` | An empty slot. It costs no number and no accent-bar position. |
| `grid.cell(...)`, `grid.hline(...)`, `grid.vline(...)`, `grid.header(...)`, `grid.footer(...)` | Passed through to the underlying grid. |

A dictionary cell accepts `title`, `body`, `num`, `edge`, `accent`, `fill`,
`colspan`, `rowspan`, `x`, and `y`.

### Numbering and cycling edges

```typst
#card-grid(
  columns: 4,
  numbered: true,
  edge: (left, top, bottom, right),
  ("Collect", [Gather the inputs]),
  ("Analyze", [Look for patterns]),
  ("Decide", [Choose a direction]),
  ("Report", [Share the result]),
)
```

`numbered: true` numbers every card in reading order; an explicit `num` on a
cell overrides the automatic number. The `edge` array is cycled over the cards
only, so a `none` slot does not shift the next card's bar.

### Per-cell options

```typst
#card-grid(
  columns: 2,
  edge: top,
  (title: [Takes a bar on the left], body: [This cell names its own edge.], edge: left),
  ([Inherits the top bar], [This cell uses the grid's options.]),
)
```

### Spans, skips, and placement

A dictionary cell can span columns or rows, or name its own column and row the
way `grid.cell` does.

```typst
#card-grid(
  columns: 3,
  numbered: true,
  ("Overview", [One column]),
  (: title: [Details], body: [Spans two columns], colspan: 2),
  ("Left", [Row two, first slot]),
  none,
  ("Right", [Row two, third slot]),
)
```

- `colspan` and `rowspan` must be integers of at least `1`.
- `x` is a zero-based column, and `y` is a zero-based row.
- With both `x` and `y`, the cell is placed exactly there and the build fails if
  it does not fit.
- With only `x`, the cell takes the first row where it fits in that column.
- With only `y`, the cell takes the first free column in that row.
- With neither, the cell flows in reading order.
- `none` leaves an empty slot. In an explicit-coordinate grid it is a placed
  empty cell; in a flowing grid it is an empty cell in reading order.

### Grid passthrough

A `grid.cell` keeps its own coordinates and size. Lines, headers, and footers are
passed through to the underlying grid; they are not cards, so they do not receive
a number or an accent bar.

## Cards with content blocks

Cards and content blocks solve different problems. A block is one idea across
the full width; cards are parallel ideas of equal weight. Combine them when a
slide needs one takeaway and a set of supporting pieces.

```typst
#warning[
  *Cards are for parallel pieces, not for one long point.*
  Use a content block when a single idea needs the whole width.
]

#card-grid(
  columns: 3,
  edge: (left, top, right),
  numbered: true,
  ("Plan", [pick the message]),
  ("Build", [write the slide]),
  ("Check", [read it aloud]),
)
```

The `edge` array moves the accent bar from the left side of the first card to
the top of the second and the right of the third.

## Multiple cards on one slide

`card-grid` sizes cards to the available text width. A slide can hold more than
one grid; separate them with ordinary content or vertical spacing.

```typst
#card-grid(
  columns: 2,
  ("Before", [The problem as it stands]),
  ("After", [The result after the change]),
)

#v(0.5em)

#card("Takeaway", [One short sentence that the audience should remember])
```

See the [API reference](../reference/api.md#cards) for signatures and the
[template](https://github.com/Pepengu/pepentation/blob/master/template/main.typ)
for a complete deck that exercises every placement option.
