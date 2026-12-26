# Component diagram

## Elements
- Component: `[Name]` or `component Name` or `component "Long" as C`
- Interface: `() "Name" as I` or `interface Name`; short form `() Name`
- Port: `port p1` (inside a component)
- Grouping: `package "P" { }`, `node`, `folder`, `frame`, `cloud`, `database "DB"`, `rectangle`
- Stereotype: `component C <<Service>>`

## Links
- `[A] --> [B]` ; `[A] -- [B]` ; `[A] ..> [B]`
- Provide/require interface: `[A] - I` (provides) ; `[B] ..> I : use`
- Label: `[A] --> [B] : calls`
- Direction: `-up->`, `-down->`, `-left->`, `-right->`
- Layout: `left to right direction`

## Notes
`note right of [A] : text`

## Example
```
@startuml
package "Backend" {
  [API] as api
  database "DB" as db
}
[Web App] as web
interface REST
web --> REST
REST - api
api --> db : SQL
note right of api : stateless
@enduml
```
