# Entity-Relationship (Information Engineering)

Same as class diagram, using `entity`. Inside `@startuml`.

## Entity
```
entity User {
  * id : number <<PK>>
  --
  * name : text
  email : text
}
```
- `*` before a field = mandatory.
- `--` separates the primary key block from other fields.
- Stereotypes `<<PK>>`, `<<FK>>`, `<<generated>>`.

## Relations (crow's foot)
| Symbol | Meaning |
|---|---|
| `\|o--` | zero or one |
| `\|\|--` | exactly one |
| `}o--` | zero or many |
| `}\|--` | one or many |

Use left side + `--` + right side: `A ||--o{ B` (one A has zero-or-many B).
Dotted: replace `--` with `..`. Label: `A ||--o{ B : places`.

## Example
```
@startuml
entity Customer {
  * id : number <<PK>>
  --
  * name : text
}
entity Order {
  * id : number <<PK>>
  --
  * customer_id : number <<FK>>
  total : number
}
Customer ||--o{ Order : places
@enduml
```
