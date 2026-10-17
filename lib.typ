#import "src/utils.typ"
#import "src/layout.typ"
#import "src/blocks.typ"
#import "src/cards.typ"
#import "src/themes.typ" as themes
#import "src/toc.typ"

/// A styled block for displaying definitions.
///
/// This function creates a gray-colored block suitable for highlighting
/// definitions, theorems, or important concepts in your presentation.
///
/// # Example
/// ```typ
/// #definition[
///   *Euclid's Algorithm*
///   An efficient method for computing the GCD.
/// ]
/// ```
#let definition = blocks.definition

/// A styled block for displaying warnings.
///
/// This function creates a red-colored block suitable for highlighting
/// warnings, cautions, or important notices in your presentation.
///
/// # Example
/// ```typ
/// #warning[
///   *Warning – undefined case*
///   `gcd(0, 0)` is mathematically undefined.
/// ]
/// ```
#let warning = blocks.warning

/// A styled block for displaying remarks.
///
/// This function creates an orange-colored block suitable for highlighting
/// remarks, notes, or additional observations in your presentation.
///
/// # Example
/// ```typ
/// #remark[
///   *Remark – symmetry property*
///   `gcd(a, b)` should always equal `gcd(b, a)`.
/// ]
/// ```
#let remark = blocks.remark

/// A styled block for displaying hints.
///
/// This function creates a green-colored block suitable for highlighting
/// hints, tips, or helpful suggestions in your presentation.
///
/// # Example
/// ```typ
/// #hint[
///   *Hint – simplifying fractions*
///   Once `gcd(a,b)` works, you can reduce fractions to lowest terms.
/// ]
/// ```
#let hint = blocks.hint

/// A styled block for displaying informational content.
///
/// This function creates a blue-colored block suitable for highlighting
/// informational content, facts, or additional details in your presentation.
///
/// # Example
/// ```typ
/// #info[
///   *Information – Time Complexity*
///   The algorithm runs in `O(n log n)` time.
/// ]
/// ```
#let info = blocks.info

/// A styled block for displaying examples.
///
/// This function creates a purple-colored block suitable for highlighting
/// examples, demonstrations, or sample code in your presentation.
///
/// # Example
/// ```typ
/// #example[
///   *Example – Usage*
///   ```python
///   result = gcd(48, 18)
///   ```
/// ]
/// ```
#let example = blocks.example

/// A styled block for displaying quotations.
///
/// This function creates a neutral gray-colored block suitable for displaying
/// quotes, citations, or referenced text in your presentation.
///
/// # Example
/// ```typ
/// #quote[
///   "The best way to understand an algorithm is to implement it yourself."
///   — Computer Science Professor
/// ]
/// ```
#let quote = blocks.quote

/// A styled block for displaying success messages.
///
/// This function creates a green-colored block suitable for highlighting
/// successful outcomes, achievements, or positive results in your presentation.
///
/// # Example
/// ```typ
/// #success[
///   *Success – Implementation Complete*
///   All test cases pass!
/// ]
/// ```
#let success = blocks.success

/// A styled block for displaying failure messages.
///
/// This function creates a red-colored block suitable for highlighting
/// failures, errors, or issues that need attention in your presentation.
///
/// # Example
/// ```typ
/// #failure[
///   *Failure – Test Failed*
///   The implementation does not handle edge cases correctly.
/// ]
/// ```
#let failure = blocks.failure

/// Creates a card: a tinted panel with an accent bar, a title and a body.
///
/// Cards are for laying out a slide in pieces rather than running text: a row of
/// short facts, a comparison, a set of named steps. The panel is tinted with the
/// theme's `card-background`, and an accent bar is drawn along one edge in the
/// accent color.
///
/// # Example
/// ```typ
/// #card("Ownership", [
///   Every value has exactly one owner. A second one is a *move*, not a copy.
/// ])
/// ```
///
/// A card with a numbered label, as used for a set of steps:
///
/// ```typ
/// #card(
///   "Borrowing",
///   [many readers or one writer, but never both at once],
///   num: "01",
/// )
/// ```
///
/// The accent bar can sit on any side, or be left out entirely:
///
/// ```typ
/// #card("Formatted", [a bar on the top edge], edge: top)
/// #card("Plain", [no bar at all], edge: none)
/// ```
///
/// `accent` takes a color or a theme key, so a card can borrow the palette:
///
/// ```typ
/// #card("Careful", [a warning-coloured bar], accent: "blocks.warning-color")
/// ```
///
/// See also [`card-grid`](#card-grid), which lays cards out in a grid.
///
/// # Parameters
/// - `title` (str, content or none): The card's title.
/// - `body` (content or none): The card's body.
/// - `num` (str, content or none): A label set before the title, e.g. `"01"`.
/// - `accent` (color, string or none): The bar's color, given as a color or as
///   a theme key. Defaults to the theme's `primary`.
/// - `edge` (alignment or none, default: `left`): Which side the accent bar is
///   drawn on — `left`, `right`, `top`, `bottom`, or `none` for no bar.
/// - `fill` (color, string or none): The card's background, given as a color or
///   as a theme key. Defaults to the theme's `card-background`.
/// - `width` (relative, auto or length, default: `100%`): The card's width.
///   `card-grid` sets this to the column it measured the card at; leave it alone
///   otherwise.
/// - `height` (auto or length): The card's height. `card-grid` sets this itself;
///   leave it alone otherwise.
///
/// # Returns
/// A styled box containing the card.
#let card = cards.card

/// Creates a grid in which every cell is drawn as a card.
///
/// `card-grid` is to `grid` what a card is to a plain box: the cells are laid
/// out exactly where `grid` would place them — including through `grid.cell`'s
/// `colspan`, `rowspan`, `x` and `y` — but each is drawn as a card, with the
/// accent bar, the tinted background and the equal row heights that cards need.
///
/// A cell is written in one of four ways:
///
/// - a `(title, body)` pair, the common case;
/// - a dictionary of the same options `card` takes, with the placement keywords
///   of `grid.cell` (`colspan`, `rowspan`, `x`, `y`) added;
/// - `none`, which leaves one slot empty the way a bare `none` does;
/// - `grid`'s own elements (`grid.cell`, `grid.hline`, `grid.vline`,
///   `grid.header`, `grid.footer`), which are passed through untouched.
///
/// # Example
/// ```typ
/// #card-grid(
///   columns: 2,
///   ("Ownership", [every value has exactly one owner]),
///   ("Borrowing", [many readers, or one writer]),
/// )
/// ```
///
/// Set `numbered: true` to number the cards in reading order:
///
/// ```typ
/// #card-grid(
///   columns: 3,
///   numbered: true,
///   ("Ownership", [one owner per value]),
///   ("Borrowing", [readers or a writer]),
///   ("Lifetimes", [a reference cannot outlive its subject]),
/// )
/// ```
///
/// `edge` takes an array the way `grid`'s own `fill` and `align` do — cycled over
/// the cards in reading order — so a row of cards can differ in where its bar
/// sits:
///
/// ```typ
/// #card-grid(
///   columns: 4,
///   edge: (left, top, top, right),
///   ("cargo", [build, test, publish]),
///   ("rustc", [the compiler itself]),
///   ("clippy", [a linter that does not break the build]),
///   ("rustfmt", [the formatter]),
/// )
/// ```
///
/// A dictionary cell can span columns or rows, or name its own coordinates.
/// `none` leaves a slot empty, and `numbered` and a cycling `edge` count the
/// cards only, so a hole costs neither a number nor a bar:
///
/// ```typ
/// #card-grid(
///   columns: 3,
///   numbered: true,
///   ("Ownership", [one owner per value]),
///   (: title: [Widened], body: [spans two], colspan: 2),
///   ("Left", [row two, first slot]),
///   none,
///   ("Right", [row two, third slot]),
/// )
/// ```
///
/// A cell that names no option of its own inherits the grid's `edge`, `accent`
/// and `fill`, so a row of identical cards states them once. A [`card`](#card)
/// given as a cell is only a body to `card-grid`, which draws one of its own
/// cards around the drawn one — a card inside a grid carries its options on the
/// cell itself.
///
/// Every card in a row is given the height of the tallest card in that row, so a
/// row lines up along its bottom edge. A card spanning several rows is given the
/// summed height of those rows, and the rows themselves grow to make that add up.
///
/// A passthrough cell — `grid.cell`, `grid.hline`, `grid.vline`, `grid.header`
/// or `grid.footer` — keeps whatever size the caller drew it at: it is part of
/// the layout but is not cardified, and it costs neither a number nor an `edge`
/// slot.
///
/// # Parameters
/// - `columns` (int or array, default: `2`): Column track sizes, as in `grid`.
/// - `gutter` (length, default: `card-grid-gutter`): Gap between the columns.
/// - `row-gutter` (length): Gap between the rows. Defaults to `gutter`.
/// - `edge` (alignment, none or array): The side the accent bar is drawn on. An
///   array is cycled over the cards in reading order.
/// - `accent` (color, string or none): The bar's color, for cells that do not
///   set their own.
/// - `numbered` (boolean, default: `false`): Number the cards in reading order,
///   starting at `01`.
/// - `fill` (color, string or none): The card background, as a color or a
///   theme key, for cells that do not set their own.
/// - `..cells` (content, array or dictionary): The cells of the grid. A
///   dictionary cell takes the options `card` does plus `colspan`, `rowspan`,
///   `x` and `y`.
///
/// # Returns
/// A grid whose cells are cards.

#let card-grid = cards.card-grid

/// Resolves a theme against the defaults and returns the complete theme.
///
/// This is the same resolution `setup-presentation` performs, exposed as a plain
/// function so document code can get the colors a theme will actually render
/// with. The result is an ordinary dictionary of plain values, which is what
/// makes it usable anywhere — including in places that expect a color rather
/// than content.
///
/// Bind it once and read colors off it directly:
///
/// # Example
/// ```typ
/// #import "@preview/pepentation:0.3.1": *
///
/// #let my-theme = resolve-theme(themes.theme-azure-breeze)
///
/// #show: setup-presentation.with(theme: my-theme)
///
/// #let accent = my-theme.primary
/// #rect(fill: accent, width: 2em)
///
/// #text(fill: my-theme.blocks.info-color)[matches the info block]
/// ```
///
/// Keys the theme does not define are dropped, so partial dictionaries are fine:
///
/// ```typ
/// #let my-theme = resolve-theme((
///   ..themes.theme-azure-breeze,
///   primary: rgb("#FF0000"),
/// ))
/// ```
///
/// # Parameters
/// - `theme` (dictionary or none): A theme dictionary, a preset, or a
///   `..`-spread of one. `none` yields the default theme.
///
/// # Returns
/// A dictionary containing every theme key, with defaults filled in.
#let resolve-theme(theme) = themes.resolve(theme)

/// The live state holding the theme the presentation resolved to.
///
/// `setup-presentation` updates this before any document content is laid out.
/// Reading it requires a `context` block in Typst, so in most cases prefer
/// `resolve-theme`, or use `active-theme` / `theme-color`, which wrap the read.
///
/// # Example
/// ```typ
/// #context rect(fill: theme-color("primary"), width: 2em)
/// ```
#let theme-state = themes.theme-state

/// Returns the theme the presentation resolved to.
///
/// Useful when you need several colors at once, or a color plus a non-color
/// token such as `dark` or `section-subtitle-position`.
///
/// Typst can only read state inside a `context` block, so this function must be
/// called from one. If you can bind the theme up front instead, use
/// `resolve-theme` and read the fields directly — that form needs no `context`.
///
/// # Example
/// ```typ
/// #context {
///   let t = active-theme()
///   rect(fill: t.primary)
///   rect(fill: t.secondary)
/// }
/// ```
///
/// # Returns
/// A dictionary containing every theme key, with defaults filled in.
#let active-theme() = theme-state.get()

/// Returns one color from the theme the presentation resolved to.
///
/// Accepts either a top-level token or a dotted path into `blocks`, and reports
/// the valid keys if the name is wrong, rather than failing with a bare
/// "dictionary does not contain key".
///
/// Typst can only read state inside a `context` block, so this function must be
/// called from one. For a color you can hold onto without a `context`, use
/// `resolve-theme`, or `theme-text` / `theme-box` which supply one for you.
///
/// # Parameters
/// - `key` (string): The token to read, e.g. `"primary"`, `"sub-text-dimmed"`
///   or `"blocks.info-color"`.
/// - `fallback` (any, default: `none`): Returned when the token is `none`, which
///   is how `code-text` means "inherit the surrounding text color".
///
/// # Example
/// ```typ
/// #context rect(fill: theme-color("primary"), width: 2em)
///
/// #context rect(fill: theme-color("blocks.warning-color"), width: 2em)
///
/// #text(fill: theme-color("main-text"))[...]  // inside a context block
/// ```
///
/// # Returns
/// The color stored under `key`.
#let theme-color(key, fallback: none) = themes.color-at(theme-state.get(), key, fallback: fallback)

/// Styles text in one of the theme's colors.
///
/// A shorthand for `text(fill: theme-color(key), ..)`, so it works in content
/// position without wrapping the call site in a `context` block.
///
/// # Parameters
/// - `key` (string): The theme token to color the text with, e.g. `"primary"`
///   or `"blocks.info-color"`.
/// - `fallback` (any, default: `none`): Returned when the token is `none`.
/// - `body` (content): The text to style.
///
/// # Example
/// ```typ
/// #theme-text("primary")[Section highlight]
/// #theme-text("blocks.success-color")[Passed]
/// ```
#let theme-text(key, fallback: none, body) = context {
  text(fill: themes.color-at(theme-state.get(), key, fallback: fallback), body)
}

/// Fills a box with one of the theme's colors.
///
/// The defaults match how the built-in presentation blocks are drawn, so a
/// `theme-box` with no further arguments reads like one of them.
///
/// # Parameters
/// - `key` (string): The theme token to fill with, e.g. `"primary"` or
///   `"blocks.quote-color"`.
/// - `fallback` (any, default: `none`): Returned when the token is `none`.
/// - `body` (content): The content to place inside the box.
/// - `radius` (length, default: `1em`): Corner radius, matching presentation blocks.
/// - `inset` (length, default: `1em`): Padding, matching presentation blocks.
///
/// # Example
/// ```typ
/// #theme-box("primary", inset: 0.6em)[Callout]
/// #theme-box("blocks.info-color")[A block-styled note]
/// ```
#let theme-box(
  key,
  fallback: none,
  radius: 1em,
  inset: 1em,
  body,
) = context {
  box(
    fill: themes.color-at(theme-state.get(), key, fallback: fallback),
    radius: radius,
    inset: inset,
    body,
  )
}

/// Runs a function with the resolved theme, providing the `context` for you.
///
/// The callback receives the theme dictionary, so colors read inside it are
/// plain values usable in any position. This is the ergonomic form of
/// `active-theme` for code that needs several colors at once.
///
/// # Parameters
/// - `body` (function): Called with the resolved theme dictionary; its result
///   is returned.
///
/// # Example
/// ```typ
/// #with-theme(t => [
///   #rect(fill: t.primary, width: 2em)
///   #rect(fill: t.blocks.info-color, width: 2em)
/// ])
/// ```
#let with-theme(body) = context body(active-theme())

/// Returns the inline-code background a presentation block uses for its own code.
///
/// A derived color rather than a stored token: it is computed from the block's
/// color and the theme's `dark` flag. Use it to style code that should sit
/// inside a block of the same type and match it exactly.
///
/// Typst can only read state inside a `context` block, so this function must be
/// called from one.
///
/// # Parameters
/// - `block-type` (string): The block type, e.g. `"warning"` or `"info"`.
///
/// # Example
/// ```typ
/// #context rect(fill: block-code-background("info"), width: 2em)
/// ```
///
/// # Returns
/// The background color for inline code inside that block.
#let block-code-background(block-type) = {
  blocks.block-code-background(block-type, theme-state.get())
}

/// Returns the inline-code background a card uses for its own code.
///
/// The counterpart of `block-code-background` for cards: a derived color rather
/// than a stored token, computed from the theme's `card-background` and its
/// `dark` flag. A card already draws its code with it, so reach for this only
/// when styling code that should match a card from the outside.
///
/// Typst can only read state inside a `context` block, so this function must be
/// called from one.
///
/// # Example
/// ```typ
/// #context rect(fill: card-code-background(), width: 2em)
/// ```
///
/// # Returns
/// The background color for inline code inside a card.
#let card-code-background() = {
  cards.card-code-background(theme-state.get())
}

/// Returns the dimmed color the navigation header draws inactive entries with.
///
/// A derived color rather than a stored token: it is `sub-text` at 50%
/// transparency. Use it for anything meant to sit alongside the header's
/// inactive labels.
///
/// Typst can only read state inside a `context` block, so this function must be
/// called from one.
///
/// # Example
/// ```typ
/// #context text(fill: header-dim-color())[Matches the header]
/// ```
///
/// # Returns
/// The dimmed header text color.
#let header-dim-color() = layout.header-dim-color(theme-state.get())

/// Creates a section slide with an optional subtitle.
///
/// This function creates a dedicated section title slide with a title and
/// optional subtitle. The slide is styled with the primary theme color.
/// The title will appear in the table of contents.
///
/// # Example
/// ```typ
/// #section-slide(title: "Introduction", subtitle: "Overview of the topic")
/// ```
///
/// # Parameters
/// - `title` (string or content): The section title (required).
/// - `subtitle` (string or content, default: `none`): Optional subtitle displayed below the title.
#let section-slide(title: none, subtitle: none) = {
  assert(title != none, message: "section-slide requires a title")
  if subtitle != none {
    heading(level: 1, [#title #metadata(subtitle) <section-subtitle>])
  } else {
    heading(level: 1, title)
  }
}

/// Sets up the presentation with customizable options.
///
/// This is the main function that configures the entire presentation layout,
/// including page dimensions, theme colors, headers, footers, and slide structure.
/// It should be called at the beginning of your document using `#show: setup-presentation.with(...)`.
///
/// # Parameters
/// - `title-slide` (dictionary): Configuration for the title slide.
///   - `enable` (boolean, default: `false`): Whether to show a title slide.
///   - `title` (string or none, default: `none`): Full title displayed on title page.
///   - `authors` (array of strings, default: `()`): Array of author names.
///   - `institute` (string or none, default: `none`): Institute or organization name.
///
/// - `footer` (dictionary): Configuration for the footer on each slide.
///   - `enable` (boolean, default: `false`): Whether to show footer on slides.
///   - `title` (string or none, default: `none`): Short title displayed in center of footer.
///   - `authors` (array of strings, default: `()`): Array of short author names (left side).
///   - `institute` (string or none, default: `none`): Short institute name (left side).
///   - `date` (string or content, default: current date): Date displayed (right side).
///   - `text-size` (length, default: `9pt`): Font size of the names and the title.
///   - `secondary-size` (length, default: `7.5pt`): Font size of the institute,
///     the date and the page number, which read as supporting labels.
///   - `min-text-size` (length, default: `7pt`): Smallest size the text is
///     shrunk to before it is allowed to wrap onto another row.
///   - `line-height` (length, default: `13pt`): Height of one footer row. The
///     colored band is `2 * 2pt + line-height * rows` tall for the rows used.
///   - `max-lines` (integer, default: `2`): How many rows the footer may use
///     before compilation fails. The page reserves this much room below the
///     content for every slide, so a taller footer pushes the body up instead of
///     covering it. No label is ever cut: if the footer does not fit into
///     `max-lines` rows, the build fails with a message naming the labels.
///
/// - `theme` (dictionary): Color scheme for the presentation.
///   - `primary` (color, default: `rgb("#003365")`): Primary brand color for headers/footers/titles.
///   - `secondary` (color, default: `rgb("#00649F")`): Secondary accent color.
///   - `background` (color, default: `rgb("#FFFFFF")`): Slide background color.
///   - `main-text` (color, default: `rgb("#000000")`): Body text color.
///   - `sub-text` (color, default: `rgb("#FFFFFF")`): Text color on dark backgrounds.
///   - `sub-text-dimmed` (color, default: `rgb("#FFFFFF")`): Dimmed text color.
///   - `section-subtitle-size` (length, default: `1em`): Font size for section subtitles.
///   - `section-subtitle-position` (string, default: `"inside"`): Where to display section subtitles. Options: `"inside"` (within title box with separator), `"below"` (below title box).
///   - `code-background` (color, default: `luma(240)`): Background color for inline code.
///   - `code-text` (color or none, default: `none`): Text color for inline code.
///   - `blocks` (dictionary): Block-specific colors.
///     - `definition-color`, `warning-color`, `remark-color`, `hint-color`
///     - `info-color`, `example-color`, `quote-color`, `success-color`, `failure-color`
///
/// - `height` (length, default: `12cm`): Slide height (aspect ratio fixed at 16:10).
/// - `table-of-contents` (string, default: `"detailed"`): Style for the table of contents. Options: `"none"`, `"detailed"`, `"simple"`. Use `"none"` to disable the table of contents.
/// - `header` (boolean, default: `true`): Whether to show the navigation header with progress tracker.
/// - `tracker` (boolean, default: `true`): Whether to draw the slide progress dots in the navigation header.
///   With `tracker: false` the header keeps only the section titles. Has no effect when `header` is `false`.
/// - `locale` (string, default: `"EN"`): Language locale, either `"EN"` or `"RU"`.
/// - `content` (content): The content of your presentation.
///
/// # Slide Structure
/// The presentation uses standard Typst headings to structure slides:
/// - Level 1 headings (`= Section`): Creates a dedicated section title slide.
/// - `#section-slide(title: "Title", subtitle: "Subtitle")`: Creates a section slide with optional subtitle.
/// - Level 2 headings (`== Slide Title`): Creates a new main slide with title.
/// - Empty Level 2 headings (`== `): Creates a slide without a title (excluded from ToC).
/// - Level 3 headings (`=== Subsection`): Creates a slide with title, excluded from ToC.
///
/// # Example
/// ```typ
/// #show: setup-presentation.with(
///   title-slide: (
///     enable: true,
///     title: "My Presentation",
///     authors: ("John Doe", "Jane Smith"),
///     institute: "University of Example",
///   ),
///   footer: (
///     enable: true,
///     title: "Short Title",
///     authors: ("J. Doe", "J. Smith"),
///   ),
///   table-of-contents: "detailed",  // or "simple" or "none"
///   header: true,
///   tracker: true,  // or false to show only the section titles
///   locale: "EN"
/// )
///
/// = Introduction
/// == First Slide
/// Your content here...
/// ```
#let setup-presentation(
  title-slide: none,
  footer: none,
  theme: none,
  height: 12cm,
  table-of-contents: "detailed",
  header: true,
  tracker: true,
  locale: "EN",
  content
) = {
  assert(locale in ("RU", "EN"))
  assert(table-of-contents in ("none", "detailed", "simple"))

  let theme-state = themes.theme-state

  let title-slide-config = utils.merge-dictionary((
    enable: false, title: none, authors: (), institute: none
  ), title-slide)

  let footer-config = utils.merge-dictionary((
    enable: false,
    title: none,
    institute: none,
    authors: (),
    date: utils.today(locale),
    text-size: layout.footer-text-size,
    secondary-size: layout.footer-secondary-size,
    min-text-size: layout.footer-min-text-size,
    line-height: layout.footer-line-height,
    max-lines: layout.footer-max-lines,
  ), footer)
  // Ensure authors is always an array
  if footer-config.authors == none {
    footer-config.authors = ()
  }

  let theme-config = themes.resolve(theme)

  theme-state.update(theme-config)

  let page-width = height * 16 / 10
  // The reservation is the height of the tallest band the configuration allows,
  // not of the band this footer ends up needing: a page margin cannot depend on
  // measured text, and a footer that outgrew the margin would cover slide
  // content instead of pushing it up. A footer that fits into fewer rows than
  // that leaves the rest of the margin empty above the band.
  let footer-h = layout.footer-reserved-height(footer-config)
  // Absolute on purpose: an `em` here would be relative to the default text
  // size, while the body text below is set to 14pt, and the header needs to do
  // exact arithmetic with the page margins.
  let page-margin = 11pt
  // The margin only has to keep the band off the content, and `footer-gap` is a
  // length instead of an `em` to stay on the same scale as the band.
  let bottom-margin = if footer-config.enable { footer-h + layout.footer-gap } else { 0pt }

  // Centred: the band is as wide as the page, so centring it is what makes it
  // reach both page edges, exactly like the navigation header.
  let footer-content = align(bottom + center,
    layout.create-footer(footer-config, theme-config, page-width)
  )

  set page(
    width: page-width,
    height: height,
    fill: theme-config.background,
    margin: (top: 0em, right: page-margin, left: page-margin, bottom: bottom-margin),
    header: none,
    footer: footer-content,
    // The band is meant to sit on the bottom edge of the page.
    footer-descent: 0pt,
  )

  set text(size: 14pt, fill: theme-config.main-text)
  set par(first-line-indent: (amount: 1em, all: true), justify: true)
  set heading(numbering: "1.")

  let code-bg = theme-config.code-background
  let code-text = theme-config.code-text
  show raw.where(block: false): it => {
    let styled-content = if code-text != none {
      text(fill: code-text, it.text)
    } else {
      it.text
    }
    box(
      fill: code-bg,
      inset: (x: 3pt, y: 0pt),
      outset: (y: 3pt),
      radius: 5pt,
      styled-content
    )
  }

  if title-slide-config.enable {
    set page(header: none, footer: none, margin: 2em)
    align(center + horizon, box(
      fill: theme-config.primary,
      radius: 15pt, inset: 2em, width: 100%,
      text(size: 2.2em, weight: "bold", fill: theme-config.sub-text, title-slide-config.title)
    ))
    align(center, text(size: 1.8em, title-slide-config.authors.join(", ")))
    align(center, text(size: 1.4em, title-slide-config.institute))
  }

  if table-of-contents != "none" {
    pagebreak()
    set page(header: none)
    context toc.render-toc(table-of-contents, theme-config, locale)
  }

show heading.where(level: 1): it => {
  // Read before the page break, because a section that opts out of its slide
  // must not break the page or suppress the header either.
  let parts = utils.heading-parts(it.body)
  if parts.section-slide == false {
    // Structural only: the heading still numbers, still appears in the table of
    // contents and still owns the slides below it.
    return none
  }
  pagebreak(weak: true)
  set page(header: none)
  let title-content = parts.title
  let subtitle = parts.subtitle
  let subtitle-position = theme-config.section-subtitle-position
  align(center + horizon, {
    // A title and a subtitle read as labels, so they are neither hyphenated nor
    // justified. Turning justification off also lets a title that runs over two
    // lines centre itself instead of being stretched.
    set par(justify: false)
    if subtitle != none and subtitle-position == "inside" {
      box(
        fill: theme-config.primary,
        radius: 15pt, inset: 2em, width: 100%,
        [
          #text(
            size: 2.2em,
            weight: "bold",
            fill: theme-config.sub-text,
            hyphenate: false,
            title-content,
          )
          #line(length: 50%, stroke: theme-config.sub-text-dimmed + 1pt)
          #v(0.3em)
          #text(
            size: theme-config.section-subtitle-size,
            weight: "regular",
            fill: theme-config.sub-text-dimmed,
            hyphenate: false,
            subtitle,
          )
        ]
      )
    } else if subtitle != none and subtitle-position == "below" {
      box(
        fill: theme-config.primary,
        radius: 15pt, inset: 2em, width: 100%,
        text(
          size: 2.2em,
          weight: "bold",
          fill: theme-config.sub-text,
          hyphenate: false,
          title-content,
        )
      )
      v(0.5em)
      align(center, text(
        size: theme-config.section-subtitle-size,
        weight: "regular",
        fill: theme-config.sub-text-dimmed,
        hyphenate: false,
        subtitle,
      ))
    } else {
      box(
        fill: theme-config.primary,
        radius: 15pt, inset: 2em, width: 100%,
        text(
          size: 2.2em,
          weight: "bold",
          fill: theme-config.sub-text,
          hyphenate: false,
          title-content,
        )
      )
    }
  })
}

  let render-slide(title) = {
    pagebreak(weak: true)
    if header {
      grid(box(
        width: 100%,
        outset: (left: 2em, right: 2em, top: 1em, bottom: 0.2em),
        fill: theme-config.primary,
        layout.create-header(theme-config, page-width - page-margin * 2, tracker: tracker)
      ))
    }

    if title != [] {
      set align(center)
      set text(size: 20pt)
      box(inset: 0.2em, text(weight: "bold", title))
      v(-0.6em)
    }
  }
  
  show heading.where(level: 2): it => render-slide(it.body)
  show heading.where(level: 3): it => render-slide(it.body)

  content
}
