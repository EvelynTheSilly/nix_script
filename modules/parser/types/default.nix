{lib, config, parseLib, ...}: let
  typeFor = key: flag:
    config.nix_script.types.${flag.type} or
      (throw "nix_script.parse: unsupported flag type '${flag.type}' for '${key}'");
in {
  imports = [
    ./bool.nix
    ./string.nix
  ];

  options.nix_script.types = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule {
      options = {
        default = lib.mkOption {
          type = lib.types.functionTo lib.types.str;
          description = "Flag -> Nu expression for this flag's default.";
        };
        handler = lib.mkOption {
          type = lib.types.functionTo (lib.types.functionTo lib.types.str);
          description = "Key -> flag -> Nu snippet handling this flag.";
        };
      };
    });
    default = {};
    description = "Per-type parser generators keyed by `type`.";
  };

  options.nix_script.defaultFor = lib.mkOption {
    type = lib.types.functionTo (lib.types.functionTo lib.types.str);
    readOnly = true;
    default = key: flag: "${parseLib.nuKey key}: ${(typeFor key flag).default flag}";
    description = "Build a record field default for a flag.";
  };

  options.nix_script.handlerFor = lib.mkOption {
    type = lib.types.functionTo (lib.types.functionTo lib.types.str);
    readOnly = true;
    default = key: flag: (typeFor key flag).handler key flag;
    description = "Build the Nu handler snippet for a flag.";
  };
}
