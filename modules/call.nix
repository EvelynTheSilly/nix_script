{lib, ...}: let
  # Nix string literal escaping for values baked into the generated Nix
  # expression. `${` must be escaped so the consumer expression is not
  # interpolated while it is being parsed.
  nixStr = s: let
    escaped = builtins.replaceStrings ["\\" "\""] ["\\\\" "\\\""] s;
  in "\"${builtins.replaceStrings ["\${"] ["\\\${"] escaped}\"";

  # Nu double-quoted string literal. Plain double-quoted Nu strings do not
  # interpolate `$` or `(...)`, so only `\` and `"` need escaping.
  nuStr = s:
    "\""
    + builtins.replaceStrings ["\\" "\""] ["\\\\" "\\\""] s
    + "\"";

  exprFor = {name, system, storePath}: ''
    let
      flake = builtins.getFlake ${nixStr "path:${storePath}"};
      pkg = builtins.getAttr ${nixStr name} flake.packages.${system};
    in
    pkg.passthru.script (builtins.fromJSON (builtins.getEnv "NIX_SCRIPT_FLAGS"))
  '';

  call = {
    name,
    system,
    storePath,
    nix ? "nix",
  }: let
    expr = exprFor {inherit name system storePath;};
  in ''
    # call
    $env.NIX_SCRIPT_FLAGS = $__ns_flags_json

    let __ns_expr = ${nuStr expr}

    let __ns_out = (^${nix} build
      --impure
      --no-link
      --print-out-paths
      --extra-experimental-features "nix-command flakes"
      --expr $__ns_expr
      | str trim)

    exec $__ns_out ...$__ns_pos
  '';
in {
  options.nix_script.call = lib.mkOption {
    type = lib.types.functionTo lib.types.str;
    readOnly = true;
    default = call;
    description = ''
      Nushell call generator. Consumes `$__ns_flags_json` and
      `$__ns_pos`, builds the consumer package's `passthru.script`, and execs
      it.
    '';
  };
}
