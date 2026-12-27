# YAML data diagram

Wrap valid YAML with `@startyaml` / `@endyaml`. Indent with spaces.

```
@startyaml
name: Alice
age: 30
tags:
  - a
  - b
address:
  city: Rome
  zip: "00100"
@endyaml
```

Optional: `#highlight "address" / "city"` before the YAML to highlight a path.
