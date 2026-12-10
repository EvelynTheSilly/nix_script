{
  description = "nix_script example: flags plus positional arguments";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    nix_script.url = "github:EvelynTheSilly/nix_script";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = [inputs.nix_script.flakeModules.default];

      perSystem = {config, self', pkgs, ...}: {
        packages.echo-args = config.nix_script.mkScript {
          name = "echo-args";
          spec = {
            debug = {
              type = "bool";
              short = "-d";
              default = false;
            };
          };
          script = {debug}:
            pkgs.writeShellScript "echo-args" ''
              echo "debug=${if debug then "on" else "off"}"
              for a in "$@"; do echo "arg: $a"; done
            '';
        };

        apps.echo-args = {
          type = "app";
          program = "${self'.packages.echo-args}/bin/echo-args";
        };
      };
    };
}
