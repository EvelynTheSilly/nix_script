{parseLib, ...}: {
  config.nix_script.types.bool = {
    default = flag:
      if flag.default or false then "true" else "false";

    handler = key: flag: ''
      if ${parseLib.matchExact key flag} {
        $__ns_flags.${parseLib.nuKey key} = true
        $__ns_i += 1
        continue
      }
    '';
  };
}
