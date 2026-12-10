---
title: Positional Arguments
layout: default
nav_order: 6
---

# Positional Arguments

## How it works today

The generated wrapper accepts trailing arguments and forwards them with `exec`:

```text
exec <built-path> ...$__ns_pos
```

Flags are parsed first; everything that is not a recognised flag is collected
as a positional and forwarded. A literal `--` ends flag parsing, and every
argument after it is treated as positional.

## Example

```nix
script = {debug}:
  pkgs.writeShellScript "echo-args" ''
    echo "debug=${if debug then "on" else "off"}"
    for a in "$@"; do echo "arg: $a"; done
  '';
```

```sh
$ nix run .#echo-args -- -d hello world
debug=on
arg: hello
arg: world
```

Next: [Flag Schema](reference-flag-schema.md).
