# Use case diagram

## Elements
- Use case: `(Login)` or `usecase UC1 as "Do login"`
- Actor: `:User:` or `actor User` or `actor "Long Name" as U`
- Business variants: `actor/` , `usecase/` (add `/` suffix)
- Boundary: `rectangle System { ... }` (also `package`, `frame`, `cloud`)

## Links
- `User --> (Login)` ; `User -- (Login)` plain line
- Label: `User --> (Login) : uses`
- Inheritance: `Admin --|> User`
- Include / extend: `(Login) .> (Check) : include` ; `(Help) ..> (Login) : extend`
- Direction: `-up->`, `-down->`, `-left->`, `-right->`
- Left-to-right layout: `left to right direction`

## Notes
`note right of (Login) : text` or `note "text" as N1` then `N1 .. (Login)`.

## Example
```
@startuml
left to right direction
actor Customer
actor Admin
Admin --|> Customer
rectangle Shop {
  usecase "Browse" as UC1
  usecase "Pay" as UC2
  usecase "Check card" as UC3
}
Customer --> UC1
Customer --> UC2
UC2 .> UC3 : include
@enduml
```
