{lib, config, parseLib, ...}: let
  inherit (builtins) attrNames;
  inherit (lib) concatMapStringsSep;

  parse = spec: let
    keys = attrNames spec;
    defaults = concatMapStringsSep "\n" (k: "  " + config.nix_script.defaultFor k spec.${k}) keys;
    handlers = concatMapStringsSep "\n" (k: parseLib.indent (config.nix_script.handlerFor k spec.${k})) keys;
  in ''
    # defaults
    mut __ns_flags = {
    ${defaults}
    }
    mut __ns_pos = []

    # parse
    mut __ns_i = 0
    while $__ns_i < ($args | length) {
      let __ns_arg = ($args | get $__ns_i)

      if $__ns_arg == "--" {
        $__ns_pos = ($__ns_pos ++ ($args | skip ($__ns_i + 1)))
        break
      }

    ${handlers}

      $__ns_pos = ($__ns_pos | append $__ns_arg)
      $__ns_i += 1
    }

    let __ns_flags_json = ($__ns_flags | to json --raw)
  '';
in {
  imports = [
    ./lib.nix
    ./types
  ];

  options.nix_script.parse = lib.mkOption {
    type = lib.types.functionTo lib.types.str;
    readOnly = true;
    default = parse;
    description = ''
      Nushell arg-parser generator. Emits a snippet that assumes `$args` and
      leaves `$__ns_flags_json` and `$__ns_pos` behind.
    '';
  };
}
