# Deployment diagram

## Element keywords
`artifact actor agent boundary card circle cloud component control database entity file folder frame hexagon interface label node package queue rectangle stack storage usecase`

Declare: `node "Web Server" as ws`, `database DB`, `cloud Internet`, `artifact app.war`.
Nesting: `node Server { artifact app }`.
Shortcuts: `[Component]`, `() Interface`, `:Actor:`, `(UseCase)`.

## Links
`A --> B`, `A -- B`, `A ..> B`, `A ==> B`, `A -[#red]-> B`, label `: text`.
Direction: `-up->`, `-down->`, `-left->`, `-right->`.

## Example
```
@startuml
actor User
cloud Internet
node "Web Server" as ws {
  artifact "app.war"
}
database "MySQL" as db
User --> Internet : HTTPS
Internet --> ws
ws --> db : JDBC
@enduml
```
