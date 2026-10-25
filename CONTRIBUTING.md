# Contributing

## Building

See the Build section of [README.md](README.md).

## Source layout

- `src/agent`: polkit listener and authentication state.
- `src/qml`: interface only, no authentication logic.

## Commits

Commits use Conventional Commits with a single-line message, for example `feat: add authentication dialog`. Each commit contains one logical change and the project builds after it.

## Before submitting

Build the project and run `qmllint` on the changed QML files. There is no automated test suite.
