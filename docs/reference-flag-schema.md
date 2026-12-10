---
title: Flag Schema
layout: default
nav_order: 7
---

# Flag Schema

A spec is an attrset of flags. The attribute name becomes the key passed to
`script`, while the CLI spelling lives in `short` / `long`.

## `bool`

```nix
debug = {
  type = "bool";
  short = "-d";
  default = false;
};
```

| Field     | Type     | Default | Notes                          |
|-----------|----------|---------|--------------------------------|
| `type`    | `"bool"` | —       | Required.                      |
| `short`   | string   | —       | e.g. `"-d"`. One of short/long required. |
| `long`    | string   | —       | e.g. `"--debug"`. One of short/long required. |
| `default` | bool     | `false` | Initial value.                 |

## `string`

```nix
name = {
  type = "string";
  long = "--name";
  default = "world";
};
```

| Field     | Type       | Default | Notes                          |
|-----------|------------|---------|--------------------------------|
| `type`    | `"string"` | —       | Required.                      |
| `short`   | string     | —       | e.g. `"-n"`. One of short/long required. |
| `long`    | string     | —       | e.g. `"--name"`. One of short/long required. |
| `default` | string     | `""`    | Initial value.                 |

Accepted forms:

```text
--name value
--name=value
-n value
-nvalue
```

A value must follow the flag; otherwise the wrapper exits with status 2.

## Future types

```nix
path = { type = "path"; long = "--init-file"; valueName = "PATH"; };
int = { type = "int"; long = "--jobs"; valueName = "N"; default = 1; };
enum = { type = "enum"; long = "--mode"; values = ["debug" "release"]; };
list = { type = "list"; long = "--include"; itemType = "path"; };
count = { type = "count"; short = "-v"; };
args = { type = "args"; };
```
