# Object diagram

## Declarations
```
object Alice
object "My Object" as o1
object Order {
  id = 42
  status = "paid"
}
```
Add field later: `Alice : name = "Alice"`.
Also available: `map Config { key => value }` and `map` links `key *-> obj`.

## Relations (same as class diagram)
`A --> B`, `A *-- B`, `A o-- B`, `A <|-- B`, `A .. B`, with label `: text`.
Direction: `-up->`, `-down->`, `-left->`, `-right->`.

## Example
```
@startuml
object Customer {
  name = "Bob"
}
object Order1 {
  id = 1
  total = 99.5
}
Customer --> Order1 : places
@enduml
```
