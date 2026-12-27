# Class diagram

## Declarations
`class A`, `abstract class A`, `abstract A`, `interface I`, `enum E`, `annotation N`, `entity E`.
Generics: `class Foo<T>`. Stereotype: `class A <<Service>>`. Alias: `class "Long name" as A`.

## Members
```
class Dog {
  - name : String
  # age : int
  ~ id : long
  + speak() : void
  {static} count : int
  {abstract} run()
}
```
Visibility: `-` private, `#` protected, `~` package, `+` public.
Quick add: `Dog : +bark()`.
Enum body: lines of constants.
Separators inside class: `--`, `..`, `==`, `__`.

## Relations
| Syntax | Meaning |
|---|---|
| `A <|-- B` | B extends A (inheritance) |
| `A <|.. B` | B implements A |
| `A *-- B` | composition |
| `A o-- B` | aggregation |
| `A --> B` | association (directed) |
| `A -- B` | association |
| `A ..> B` | dependency |
| `A .. B` | dotted link |

Label and multiplicity: `A "1" --> "0..*" B : has`
Direction hint: `A -up-> B`, `-down-`, `-left-`, `-right-`.
Direction of layout: `left to right direction`.

## Grouping
`package "Name" { class A }`  (also `namespace`, `folder`, `rectangle`, `frame`).

## Notes
`note left of A : text`, `note top of A`, `note "text" as N` + `N .. A`.

## Hide
`hide empty members`, `hide circle`, `hide A methods`, `show A fields`.

## Example
```
@startuml
abstract class Animal {
  - name : String
  + {abstract} speak() : void
}
class Dog {
  + speak() : void
}
interface Pet
Animal <|-- Dog
Pet <|.. Dog
class Owner
Owner "1" o-- "*" Dog : owns
@enduml
```
