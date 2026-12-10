---
title: Contributing
layout: default
nav_order: 8
---

# Contributing

## Repository layout

| Path                  | Purpose                                      |
|-----------------------|----------------------------------------------|
| `flake.nix`           | Flake entry point using `import-tree`.       |
| `modules/main.nix`    | Defines `nix_script.mkScript`.               |
| `modules/parser/`      | Generates the argument parser (per-type modules in `types/`). |
| `modules/call.nix`    | Generates the runtime build/exec step.       |
| `modules/flake_parts.nix` | Exports the flake-parts module.          |
| `modules/parts.nix`   | Shared `systems` list.                       |
| `examples/`           | Consumer flakes used by the docs.            |
| `docs/`               | This book.                                   |

## Working on the docs

- Examples live in `examples/` and are the canonical source for snippets.

## Trying the example

```sh
$ cd examples
$ nix run .#demo -- -d
debug=on
```
