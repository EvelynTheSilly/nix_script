---
title: Installation
layout: default
nav_order: 2
---

# Installation

## Add the flake input

Add `nix_script` to your flake inputs.

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    nix_script.url = "github:EvelynTheSilly/nix_script";
  };
}
```

## Import the module

```nix
{
  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = [inputs.nix_script.flakeModules.default];

      perSystem = {config, pkgs, ...}: {
        # config.nix_script.mkScript is now available.
      };
    };
}
```

Next: [Quick Start](quickstart.md).
