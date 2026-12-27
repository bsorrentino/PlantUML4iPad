# Sequence diagram

Wrap in `@startuml` ... `@enduml`. One statement per line. Comments: `' text`.

## Participants (optional; auto-created from messages, shown in order of first use)
Types: `participant actor boundary control entity database collections queue`
```
actor User #LightBlue
participant "Long Name" as L <<Service>>
database DB
participant Late order 40
```
Syntax: `<type> "Label with spaces" as Alias`. Use quotes for names with spaces/symbols; use the alias in messages.

## Messages
| Syntax | Meaning |
|---|---|
| `A -> B: text` | solid arrow (call) |
| `A --> B: text` | dotted arrow (reply) |
| `A ->> B` | thin head (async) |
| `A -\ B` / `A -/ B` | half head |
| `A ->x B` | lost message |
| `A ->o B` | circle head |
| `A <-> B` | bidirectional |
| `B <- A` / `B <-- A` | reversed (same as A -> B) |
| `A -[#red]> B` | colored arrow |
| `A -> A: think` | self message |
| `[-> A: in` / `A ->]: out` | incoming / outgoing from diagram edge |
| `?-> A` / `A ->?` | short incoming / outgoing |

Multi-line text: use `\n`. Message label goes after `:`.

## Numbering
`autonumber` (before messages); `autonumber 10 5` start/step; `autonumber stop`, `autonumber resume`.

## Activation / lifecycle
```
A -> B: call
activate B
B --> A: ret
deactivate B
```
Shortcuts after target: `A -> B ++: call` (activate), `B --> A --: ret` (deactivate), `A -> B **: new` (create), `A -> B !!: kill` (destroy). Color: `activate B #LightBlue`.
`create B` before first message to B; `destroy B` ends lifeline. `return text` auto-replies to the last activator.

## Grouping (close each with `end`, can nest)
```
alt success
  A -> B: ok
else failure
  A -> B: error
end
opt condition ... end
loop 10 times ... end
par ... else ... end
break condition ... end
critical ... end
group My label [secondary label] ... end
```

## Notes
```
note left of A: text
note right of A: text
note over A, B: text
note across: text
note left: text          ' right after a message
note over A #FFAAAA
  multi-line
end note
hnote over A: hexagon
rnote over A: rectangle
```

## Layout helpers
- Divider: `== Phase 1 ==`
- Delay: `...` or `... 5 minutes later ...`
- Spacing: `|||` or `||45||`
- Reference: `ref over A, B : see other diagram`
- Box around participants: `box "Internal" #LightBlue` ... `end box`
- Title/header/footer: `title X`, `header H`, `footer F`
- Page split: `newpage`
- Hide bottom boxes: `hide footbox`
- Skin: `skinparam sequenceMessageAlign center`, `skinparam maxMessageSize 150`, `skinparam actorStyle awesome`, `skinparam responseMessageBelowArrow true`

## Rules
- Alias names: no spaces; text labels go after `:`.
- Every `activate` needs `deactivate`; every `alt/opt/loop/par/group/break/critical/box` needs `end`/`end box`.
- Use `-->` for returns and `->` for calls.
- Creole/HTML allowed in text: `**bold**`, `//italic//`, `<color:red>x</color>`.

## Example
```
@startuml
title Login
autonumber
actor User
participant Web
database DB
User -> Web ++: login(user, pwd)
Web -> DB ++: query
DB --> Web --: rows
alt valid
  Web --> User: welcome
else invalid
  Web --> User: error
end
note right of Web: password hashed
deactivate Web
@enduml
```
