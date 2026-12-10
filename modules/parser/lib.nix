# Shared helpers for the Nushell parser. These are pure functions, exposed via
# `_module.args.parseLib` so type modules don't need to import each other (they
# are all loaded independently by import-tree).
{lib, ...}: let
  inherit (builtins) filter stringLength concatStringsSep;

  # Nu double-quoted string literal. Plain Nu double-quoted strings do not
  # interpolate `$` or `(...)`, so only `\` and `"` need escaping.
  nuStr = s:
    "\""
    + builtins.replaceStrings ["\\" "\""] ["\\\\" "\\\""] s
    + "\"";

  # Quoted record key / cell path step, so spec keys can be arbitrary strings.
  nuKey = key: nuStr key;

  indent = s:
    concatStringsSep "\n" (
      map (l: "  " + l) (lib.splitString "\n" (lib.trim s))
    );

  spellingsOf = key: flag: let
    spellings = filter (s: s != null) [ (flag.short or null) (flag.long or null) ];
  in
    if spellings == []
    then throw "nix_script.parse: flag '${key}' needs 'short' or 'long'"
    else spellings;

  matchExact = key: flag:
    "("
    + concatStringsSep " or " (map (s: "$__ns_arg == ${nuStr s}") (spellingsOf key flag))
    + ")";
in {
  _module.args.parseLib = {inherit nuStr nuKey indent spellingsOf matchExact stringLength;};
}
