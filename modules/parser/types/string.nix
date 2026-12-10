{parseLib, ...}: let
  inherit (parseLib) nuStr nuKey spellingsOf stringLength;
  inherit (builtins) concatStringsSep substring toString;

  form = key: spelling: let
    isLong = substring 0 2 spelling == "--";
    attached = if isLong then spelling + "=" else spelling;
    cut = stringLength attached;
  in ''
    if $__ns_arg == ${nuStr spelling} {
      if $__ns_i + 1 >= ($args | length) {
        print -e "nix_script: ${spelling} needs a value"
        exit 2
      }
      $__ns_flags.${nuKey key} = ($args | get ($__ns_i + 1))
      $__ns_i += 2
      continue
    }
    if ($__ns_arg | str starts-with ${nuStr attached}) and (($__ns_arg | str length) >= ${toString cut}) {
      $__ns_flags.${nuKey key} = ($__ns_arg | str substring ${toString cut}..)
      $__ns_i += 1
      continue
    }
  '';
in {
  config.nix_script.types.string = {
    # Nu records are typed by their defaults, so a `null` field could not later
    # hold a string. Use "" when no default is given.
    default = flag:
      if flag ? default then nuStr (toString flag.default) else "\"\"";

    handler = key: flag:
      concatStringsSep "\n" (map (form key) (spellingsOf key flag));
  };
}
