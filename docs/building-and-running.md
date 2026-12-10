---
title: Building and Running
layout: default
nav_order: 5
---

# Building and Running

due to mkScript outputting a simple package, building it just required a nix build command

## Build

```sh
$ nix build .#demo
$ ./result/bin/demo
debug=off
```

## Run

```sh
$ nix run .#demo
debug=off
$ nix run .#demo -- -d
debug=on
```

## Inspect the wrapper

```sh
$ nix build .#demo
$ cat result/bin/demo
```

Next: [Positional Arguments](positional-arguments.md).
