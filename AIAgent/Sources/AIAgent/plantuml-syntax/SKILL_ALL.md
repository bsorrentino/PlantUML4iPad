---
name: plantuml-syntax
description: Write valid PlantUML code. Use when asked to create, fix or edit any PlantUML diagram (sequence, class, activity, state, gantt, mindmap, ...).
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

|Name | Need | Start/End | Reference |
|---|---|---|---|
| Sequence | Messages between actors over time | `@startuml` | references/sequence.md |
| Use Case | Actors and use cases | `@startuml` | references/usecase.md |
| Class | Classes, interfaces, inheritance | `@startuml` | references/class.md |
| Object | Instances with values | `@startuml` | references/object.md |
| Activity | Process / workflow / flowchart | `@startuml` | references/activity.md |
| Component | Components, interfaces, ports | `@startuml` | references/component.md |
| Deployment | Servers, nodes, cloud, infrastructure | `@startuml` | references/deployment.md |
| State | States and transitions | `@startuml` | references/state.md |
| Signals | Signals / events over time | `@startuml` | references/timing.md |
| JSON Data | Show JSON data | `@startjson` / `@endjson` | references/json.md |
| YAML Data | Show YAML data | `@startyaml` / `@endyaml` | references/yaml.md |
| Network | Network topology | `@startuml` + `nwdiag {}` | references/nwdiag.md |
| Salt | UI wireframe | `@startsalt` / `@endsalt` | references/salt.md |
| ArchiMate | Enterprise architecture | `@startuml` | references/archimate.md |
| Gantt | Project schedule | `@startgantt` / `@endgantt` | references/gantt.md |
| MindMap | Mind map | `@startmindmap` / `@endmindmap` | references/mindmap.md |
| WBS | Work breakdown tree | `@startwbs` / `@endwbs` | references/wbs.md |
| Maths | Math formula | `@startmath` / `@endmath` | references/maths.md |
| Entity-Relationship | Database / entity-relationship | `@startuml` | references/er.md |

Styling, skinparam and shared commands: references/common.md
