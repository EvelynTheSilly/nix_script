---
title: Introduction
layout: default
nav_order: 1
---

# Introduction

i personally do and always have found dev tools both extremely useful and
annoying as hell to make, this is further exacerbated by nix as a build system
due to packages being harder to build dynamically from a build tool.

so thats why i made `nix_script` it allows for me to implement scripts that
call nix directly and let me handle everything inside nix, aswell as handling args for me

## The mental model

`nix_script` is a derive macro for command-line wrappers. You give it a flag
spec, and Nix emits a wrapper specialised to that spec. The generated wrapper
does not read a spec at runtime; it contains literal parsing code and literal
help text.

## What you get

- A normal package: `nix build`, `nix run`, and `bin/<name>` all work.
- A parser generated from your spec.
- A `script` function that receives your parsed flags and returns the
  derivation to run.

```nix
packages.demo = config.nix_script.mkScript {
  name = "demo";
  spec = {
    debug = { type = "bool"; short = "-d"; default = false; };
  };
  script = {debug}:
    pkgs.writeShellScript "demo" ''
      echo "debug=${if debug then "on" else "off"}"
    '';
};
```

```sh
nix run .#demo -- -d
debug=on
```

Next: [Installation](installation.md).
