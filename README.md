# nix_script

i personally do and always have found dev tools both extremely useful and
annoying as hell to make, this is further exacerbated by nix as a build system
due to packages being harder to build dynamically from a build tool.

so thats why i made `nix_script` it allows for me to implement scripts that
call nix directly and let me handle everything inside nix, aswell as handling args for me

`nix_script` turns a declarative flag spec plus a `flags -> derivation`
function into a normal package. The package contains a generated command-line
wrapper that parses its arguments, evaluates the function, builds only the
resulting derivation, and execs it.

```nix
packages.demo = config.nix_script.mkScript {
  name = "demo";
  spec = {
    debug = { type = "bool"; short = "-d"; default = false; };
  };
  script = {debug}:
    pkgs.writeShellScript "demo" ''
      echo "debug=${if debug then "on" else "off"}"
    '';
};
```

```sh
$ nix run .#demo -- -d
debug=on
```

## Documentation

Start with [the introduction](docs/introduction.md), or jump to the
[table of contents](docs/index.md).
