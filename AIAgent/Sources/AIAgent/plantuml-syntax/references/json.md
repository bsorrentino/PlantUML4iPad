# JSON data diagram

Wrap valid JSON with `@startjson` / `@endjson`. Not `@startuml`.
Use strict JSON: double quotes, no trailing commas.

```
@startjson
{
  "name": "Alice",
  "age": 30,
  "active": true,
  "tags": ["a", "b"],
  "address": { "city": "Rome", "zip": null }
}
@endjson
```

Optional: `#highlight "address" / "city"` before the JSON to highlight a path; `title`, `skinparam` also allowed.
