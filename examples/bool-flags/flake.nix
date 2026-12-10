{
  description = "nix_script example: two bool flags";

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
        packages.hello-flags = config.nix_script.mkScript {
          name = "hello-flags";
          spec = {
            loud = {
              type = "bool";
              short = "-l";
              default = false;
            };
            quiet = {
              type = "bool";
              short = "-q";
              default = false;
            };
          };
          script = {loud, quiet}:
            pkgs.writeShellScript "hello-flags" ''
              echo "loud=${if loud then "on" else "off"}"
              echo "quiet=${if quiet then "on" else "off"}"
            '';
        };

        apps.hello-flags = {
          type = "app";
          program = "${self'.packages.hello-flags}/bin/hello-flags";
        };
      };
    };
}
