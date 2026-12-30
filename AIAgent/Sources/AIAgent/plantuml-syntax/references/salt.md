# Salt (UI wireframe)

Use `@startsalt` ... `@endsalt`. Content is inside `{ ... }`.

## Widgets
| Widget | Syntax |
|---|---|
| Text | `Hello` |
| Button | `[OK]` |
| Text field | `"input text"` |
| Radio | `(X) on` / `( ) off` |
| Checkbox | `[X] on` / `[ ] off` |
| Dropdown | `^Choose^item1^item2^` |
| Separator | `..` `==` `~~` `--` (own line) |

## Containers (type after `{`)
- `{` grid, rows = lines, columns separated by `|`
- `{+` with frame, `{#` with all borders, `{!` vertical lines, `{-` horizontal lines
- `{*` menu bar, `{S` scroll, `{T` tree (`+` per depth level), `{/` tabs

## Example
```
@startsalt
{+
  Login    | "admin     "
  Password | "****      "
  [X] Remember me
  [Cancel] | [  OK  ]
}
@endsalt
```
