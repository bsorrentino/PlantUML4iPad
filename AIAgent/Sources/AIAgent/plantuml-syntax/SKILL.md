---
name: plantuml-syntax
description: Write valid PlantUML code. Use when asked to create, fix or edit any PlantUML diagram (sequence, usecase, component).
---

# PlantUML syntax

## Rules (always)
1. Output only PlantUML text, wrapped by `@startuml` ... `@enduml` (exceptions in the table below).
2. Pick the diagram type, then read its reference file BEFORE writing code.
3. Comments: `' line comment`. Newline in text: `\n`.
4. Names with spaces: use quotes `"My Name"`; give an alias with `as`.
5. Colors: `#red`, `#99FF99`. Title: `title My title`. Note: `note left: text`.
6. Never mix syntaxes of different diagram types in one diagram.
7. When unsure, use the simplest syntax shown in the reference examples.

## Choose the diagram

|Name | Need  | Reference |
|---|---|---|
| Sequence | Messages between actors over time  | references/sequence.md |
| Usecase | Actors and use cases  | references/usecase.md |
| Component | Components, interfaces, ports  | references/component.md |

Styling, skinparam and shared commands: references/common.md
