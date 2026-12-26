# ArchiMate diagram

Inside `@startuml`.

## Element
`archimate #Layer "Label" as alias <<icon-stereotype>>`
Layer colors: `#Business`, `#Application`, `#Technology`, `#Motivation`, `#Strategy`, `#Physical`, `#Implementation`.
Common stereotypes: `<<business-process>>`, `<<business-actor>>`, `<<application-component>>`, `<<application-service>>`, `<<technology-device>>`, `<<technology-node>>`.

Plain boxes also work: `rectangle "X" as X #Business`.

## Junctions
```
!define Junction_Or circle #black
!define Junction_And circle #whitesmoke
Junction_And J1
```

## Relations (like component links)
`A -up-> B`, `A *-down- B` (composition), `A -right->> B` (triggering), `A ..> B`.

## Example
```
@startuml
archimate #Business "Handle claim" as hc <<business-process>>
archimate #Application "Claims app" as app <<application-component>>
archimate #Technology "Server" as srv <<technology-device>>
app -up-> hc
srv -up-> app
@enduml
```
