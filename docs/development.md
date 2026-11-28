# Development

[← Documentation](README.md)

## Requirements

- Typst 0.15 or newer.
- Python 3 for the package-version snippet used by CI (optional for local work).

## Repository layout

| Path | Contents |
| - | - |
| `lib.typ` | Package entrypoint; re-exports the public API. |
| `src/` | Implementation modules. Only `src/api.typ` and the `themes` presets are public. |
| `template/` | The example deck and the bundle entrypoint. |
| `tests/` | Small decks used by CI. |
| `screenshots/` | README and package screenshots. |
| `docs/` | This documentation. |
| `typst.toml` | Package metadata and the template declaration. |

## Local package setup

The template imports `@preview/pepentation:0.4.0`, so a local checkout has to be
staged under a package path. CI uses this pattern:

```sh
PACKAGE_PATH=/tmp/pepentation-packages
VERSION=0.4.0

rm -rf "$PACKAGE_PATH"
mkdir -p "$PACKAGE_PATH/preview/pepentation/$VERSION"
cp -r typst.toml lib.typ src template screenshots \
  "$PACKAGE_PATH/preview/pepentation/$VERSION/"

mkdir -p out
typst compile --package-path "$PACKAGE_PATH" template/main.typ out/main.pdf
```

For a persistent local install, place the repository at the matching path in
your Typst data directory. `{data-dir}` is `$XDG_DATA_HOME` (or
`~/.local/share`) on Linux, `~/Library/Application Support` on macOS, and
`%APPDATA%` on Windows:

```text
{data-dir}/typst/packages/local/pepentation/0.4.0
```

Then import `@local/pepentation:0.4.0`. The template and docs use the registry
path because that is what users get from Typst Universe.

## Building

Compile the example deck:

```sh
mkdir -p out
typst compile --package-path "$PACKAGE_PATH" template/main.typ out/main.pdf
```

Compile it through the bundle entrypoint and write the pdfpc sidecar:

```sh
typst compile --package-path "$PACKAGE_PATH" \
  --features bundle --format bundle template/bundle.typ out/
```

## Tests

CI compiles every test deck, checks the pdfpc payload, and verifies that unknown
configuration keys fail. Run the same checks locally:

```sh
for test in smoke styles config notes dark; do
  typst compile --root . "tests/$test.typ" "/tmp/$test.pdf"
done

typst eval --root . --pretty \
  'query(<pepentation-pdfpc>).first().value' --in tests/notes.typ > /tmp/notes.pdfpc

for test in config-unknown theme-unknown; do
  if typst compile --root . "tests/$test.typ" "/tmp/$test.pdf" 2>/tmp/$test.err; then
    echo "$test.typ compiled, but an unknown key must fail the build" >&2
    exit 1
  fi
  grep -q "pepentation: unknown key" "/tmp/$test.err" || exit 1
done
```

The unknown-key tests must print `pepentation: unknown key`.

## Screenshots

Screenshots are exported from the example deck with Typst's PNG export. Use
`--pages` to select the page and `--ppi 254` to get `1920 × 1200` images. The
example deck currently uses these pages:

| File | Page |
| - | - |
| `screenshots/TitleSlide.png` | 1 |
| `screenshots/ToC.png` | 2 |
| `screenshots/SectionSlide.png` | 3 |
| `screenshots/ContentBlocks.png` | 7 |
| `screenshots/Cards.png` | 9 |
| `screenshots/Thumbnail.png` | 1 |

```sh
typst compile --package-path "$PACKAGE_PATH" --format png --ppi 254 \
  --pages 1 template/main.typ screenshots/TitleSlide.png
typst compile --package-path "$PACKAGE_PATH" --format png --ppi 254 \
  --pages 2 template/main.typ screenshots/ToC.png
typst compile --package-path "$PACKAGE_PATH" --format png --ppi 254 \
  --pages 3 template/main.typ screenshots/SectionSlide.png
typst compile --package-path "$PACKAGE_PATH" --format png --ppi 254 \
  --pages 7 template/main.typ screenshots/ContentBlocks.png
typst compile --package-path "$PACKAGE_PATH" --format png --ppi 254 \
  --pages 9 template/main.typ screenshots/Cards.png

cp screenshots/TitleSlide.png screenshots/Thumbnail.png
```

Adjust the page numbers if the example deck changes. Regenerate
`template/main.pdf` in the same pass:

```sh
typst compile --package-path "$PACKAGE_PATH" template/main.typ template/main.pdf
```

## CI

`.github/workflows/ci.yml` runs on every push and pull request with Typst 0.15.0
and 0.15.1. It:

1. Compiles the template against a staged package.
2. Exports the pdfpc sidecar through a bundle.
3. Initializes a project from the package with `typst init`.
4. Compiles the test decks.
5. Extracts and validates the pdfpc payload.
6. Rejects unknown configuration keys.

## Release checklist

1. Bump `version` in `typst.toml`.
2. Update the import version in `README.md`, `docs/`, `template/main.typ`, and
   `template/bundle.typ`.
3. Move the `[Unreleased]` section in `CHANGELOG.md` under the new version with
   today's date, and add the comparison links.
4. Compile the template, tests, and bundle export.
5. Regenerate `template/main.pdf` and the screenshots.
6. Submit the package to [`typst/packages`](https://github.com/typst/packages).

## Documentation style

- Use neutral placeholders: `Presenter One`, `Presenter Two`,
  `Example organization`, `Example org.`
- Do not use real names, surnames, or institutional affiliations in examples.
- Keep code snippets compilable and consistent with `template/main.typ`.
- Keep the README a landing page; detailed material belongs in `docs/`.
- README links to `docs/` use absolute GitHub URLs so they also work on Typst
  Universe.
