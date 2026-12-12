{inputs, lib, config, ...}: {
  imports = [
    inputs.flake-parts.flakeModules.nixpkgs
    ./parser
    ./call.nix
  ];

  perSystem = {
    pkgs,
    system,
    ...
  }: let
    parse = config.nix_script.parse;
    call = config.nix_script.call;

    # The consumer flake's source. Because this module is evaluated inside the
    # consumer's flake, `inputs.self` is the consumer, not this library.
    storePath = "${inputs.self.outPath}";
    nix = "${pkgs.nix}/bin/nix";

    # `lib.trim` and `lib.splitString` discard string context, which detaches
    # the consumer's source snapshot from the wrapper. Concatenation and
    # `replaceStrings` preserve it, keeping the snapshot in the closure.
    indent = s: "  " + builtins.replaceStrings ["\n"] ["\n  "] s;

    mkScript = {
      name,
      spec ? {},
      script,
    }: let
      program = ''
        def --wrapped main [...args] {
        ${indent (parse spec)}
        ${indent (call {inherit name system storePath nix;})}
        }
      '';
      drv = pkgs.writers.writeNuBin name program;
    in
      drv
      // {
        passthru = (drv.passthru or {}) // {inherit script;};
      };
  in {
    options.nix_script.mkScript = lib.mkOption {
      type = lib.types.functionTo lib.types.package;
      description = "Generate a runnable Nu wrapper package from a flag spec and a script function.";
    };

    config.nix_script.mkScript = mkScript;
  };
}
