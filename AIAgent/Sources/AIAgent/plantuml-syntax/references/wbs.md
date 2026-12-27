# WBS (Work Breakdown Structure)

Use `@startwbs` ... `@endwbs`. Level = number of `*`. One root only.

- `*` root, `**` child, `***` grandchild.
- Side: `**<` left, `**>` right (when root has children on both sides).
- Remove box: `*_ text`.
- Color: `**[#lightblue] text`.
- Multi-line: `**:line 1\nline 2;`

## Example
```
@startwbs
* Product
** Phase 1
*** Analysis
*** Design
** Phase 2
*** Development
*** Testing
@endwbs
```
