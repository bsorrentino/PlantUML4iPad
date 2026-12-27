# Timing diagram

## Signal types
| Keyword | Use |
|---|---|
| `robust` | many named states |
| `concise` | compact states / data |
| `binary` | only `high` / `low` |
| `clock` | periodic: `clock "C" as C with period 50` (opt. `pulse 15 offset 10`) |
| `analog` | numeric values |

Declare: `robust "Web Browser" as WB`.

## Changes
Time marker `@<time>` then `<signal> is <state>`:
```
@0
WU is Idle
@100
WU is Waiting
```
Relative time: `@+50`. Named time: `@0 as :start`, then `@:start+10`.
Message between signals: `WU -> WB : URL` (after a time marker).
Highlight: `highlight 100 to 200 #Gold : text`.
Constraint: `WB@100 <-> @300 : {200 ms}`.
Initial state: `WB is Idle` at `@0`.

## Example
```
@startuml
robust "Browser" as WB
concise "User" as WU
binary "Enable" as EN
@0
WU is Idle
WB is Idle
EN is low
@100
WU is Waiting
WB is Processing
EN is high
@300
WB is Waiting
EN is low
@enduml
```
