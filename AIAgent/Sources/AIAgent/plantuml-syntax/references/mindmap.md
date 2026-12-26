# MindMap

Use `@startmindmap` ... `@endmindmap`.

## Syntax (OrgMode style)
Level = number of `*`. One root only.
- `*` root, `**` child, `***` grandchild.
- Right side by default; for left side use `<` after the stars, e.g. `**< left child`.
- Remove box: `*_ text` (use `_` after stars).
- Color: `**[#lightgreen] text`.
- Multi-line: `**:line 1\nline 2;`
- Markdown style also allowed: indent with spaces + `*` bullet.

## Example
```
@startmindmap
* Project
** Design
*** UI
*** API
** Build
*** Backend
*** Frontend
**< Risks
***< Time
***< Budget
@endmindmap
```
