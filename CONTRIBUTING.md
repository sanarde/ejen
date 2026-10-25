# Contributing

## Building

See the Build section of [README.md](README.md).

## Source layout

- `src/agent`: polkit listener and authentication state.
- `src/qml`: interface only, no authentication logic.

## Icons

The icon font is a subset of Material Symbols. Add the icon name to `tools/icon-names.txt` (sorted, one name per line) and regenerate the font with `tools/subset-icons.sh`.

## Commits

Commits use Conventional Commits with a single-line message, for example `feat: add authentication dialog`. Each commit contains one logical change and the project builds after it.

## Before submitting

Build the project and run `qmllint` on the changed QML files. There is no automated test suite.
