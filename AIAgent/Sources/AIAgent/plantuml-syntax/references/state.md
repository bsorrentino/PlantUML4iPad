# State diagram

## Basics
- Initial: `[*] --> State1` ; Final: `State1 --> [*]`
- Transition: `A --> B : event [guard] / action`
- State: `state "Long name" as S1`; description: `S1 : text`
- Direction: `A -down-> B`, `left to right direction`

## Composite state
```
state Active {
  [*] --> Idle
  Idle --> Busy : start
  Busy --> Idle : done
}
```
Nested transitions to the composite use its name: `Off --> Active`.

## Special states
```
state c <<choice>>
state f <<fork>>
state j <<join>>
state h <<history>>
state e <<entryPoint>>
state x <<exitPoint>>
```
Concurrent regions: separate with `--` (horizontal) or `||` (vertical) inside a composite.

## Notes
`note right of A : text`, `note left of A`, `note top of A`.

## Color
`state A #pink`.

## Example
```
@startuml
[*] --> Idle
Idle --> Running : start
state Running {
  [*] --> Working
  Working --> Paused : pause
  Paused --> Working : resume
}
Running --> Idle : stop
Running --> [*] : crash
@enduml
```
