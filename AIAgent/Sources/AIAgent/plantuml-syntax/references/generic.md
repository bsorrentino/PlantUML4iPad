# Generic diagram

## Participants
- Element: `rectangle Name` or  `rectangle "Long Name" as R1`
- Actor: `actor User` or `actor "Long Name" as U1`
- Boundary: `rectangle System { ... }` (also `package`, `frame`, `cloud`)

## Links
- `User --> Login` ; `User -- Login` plain line
- Label: `User --> Login : call`
- Weak/Reference: `Login ..> Check : reference`
- Direction: `-up->`, `-down->`, `-left->`, `-right->`
- Left-to-right layout: `left to right direction`

## Notes
`note right of (Login) : text` or `note "text" as N1` then `N1 .. (Login)`.

## Example
```
@startuml
left to right direction
actor User
rectangle "E-Commerce Portal" as EC1
rectangle System {
  rectangle "Browse" as UC1
  rectangle "Pay" as UC2
  rectangle "Check card" as UC3
}
User --> EC1
EC1 --> UC1
EC1 --> UC2
UC2 .> UC3 : needs
@enduml
```

