{
  description = "nix_script example consumer";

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

      perSystem = {
        config,
        self',
        pkgs,
        ...
      }: {
        packages.demo = config.nix_script.mkScript {
          name = "demo";
          spec = {
            debug = {
              type = "bool";
              short = "-d";
              default = false;
            };
          };
          script = {debug}:
            pkgs.writeShellScript "demo" ''
              echo "debug=${if debug then "on" else "off"}"
            '';
        };

        apps.demo = {
          type = "app";
          program = "${self'.packages.demo}/bin/demo";
        };
      };
    };
}
