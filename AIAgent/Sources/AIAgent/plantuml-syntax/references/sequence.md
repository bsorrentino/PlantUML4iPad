# Sequence diagram

## Participants (optional; auto-created from messages)
Keywords: `participant actor boundary control entity database collections queue`
```
actor User #red
participant "Long Name" as L
database DB
```
Order: `participant B order 20`.

## Messages
- `A -> B: text` solid, `A --> B: text` dotted, `A ->> B` thin head, `A -\ B` half head
- `A ->x B` lost, `A -> ] : text` to boundary, `[-> A` from boundary
- Self message: `A -> A: think`
- Colored arrow: `A -[#red]> B: hi`
- Autonumber: `autonumber` (put before messages)

## Activation
```
A -> B: call
activate B
B --> A: return
deactivate B
```
Shortcuts: `A -> B++: call` and `B --> A--: ret`. Also `create B`, `destroy B`.

## Grouping
```
alt ok
  A -> B: x
else error
  A -> B: y
end
opt cond ... end
loop 10 times ... end
par ... else ... end
break cond ... end
group My label ... end
```

## Notes, dividers, delay
```
note left of A: text
note over A, B: text
note right: text        ' after a message
== Section ==
...
... 5 minutes later ...
|||  ' spacing
```
Multi-line note: `note over A` newline text newline `end note`.

## Other
`title X`, `header`, `footer`, `box "Group" #LightBlue ... end box`, `hide footbox`, `ref over A, B : see other`, `return value` (auto reply).

## Example
```
@startuml
autonumber
actor User
User -> Web: login
activate Web
Web -> DB: query
DB --> Web: rows
alt valid
  Web --> User: welcome
else invalid
  Web --> User: error
end
deactivate Web
@enduml
```
