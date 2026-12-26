# Common commands

## Text
`title X`, `header X`, `footer X`, `legend right ... end legend`, `caption X`.
Multi-line title: `title` newline text newline `end title`.

## Notes
`note left|right|top|bottom of X : text`; floating: `note "text" as N`.

## Creole (text formatting)
`**bold**`, `//italic//`, `""mono""`, `--strike--`, `__underline__`, `<color:red>text</color>`, `<size:20>big</size>`, `\n` newline.
Lists: `* item`, `# numbered`. Table: `|= H1 |= H2 |` then `| a | b |`.

## Skinparam
```
skinparam backgroundColor white
skinparam monochrome true
skinparam shadowing false
skinparam defaultFontName Arial
skinparam ClassBackgroundColor #EEF
skinparam handwritten true
```
Per element: `skinparam sequence { ArrowColor red }`.

## Layout
`left to right direction`, `top to bottom direction`, `scale 1.5`, `hide footbox` (sequence), `hide empty members` (class).

## Preprocessor
```
!$name = "value"
!procedure P($x)
  A -> $x
!endprocedure
!include file.puml
```
Conditions: `!if ... !else ... !endif`.

## Pitfalls
- Always close the diagram (`@enduml`).
- Quote names with spaces or special characters.
- Don't put Markdown fences inside the diagram.
