# Activity diagram (new syntax)

Use this syntax only (NOT the legacy `(*) --> "x"` form).

## Basics
```
start
:Action text;      ' every action ends with ;
stop               ' or: end
```
Multi-line action: `:line1\nline2;`

## Condition
```
if (cond?) then (yes)
  :A;
elseif (other?) then (maybe)
  :B;
else (no)
  :C;
endif
```

## Loops
```
while (more?) is (yes)
  :work;
endwhile (no)

repeat
  :step;
repeat while (again?) is (yes)
```
`break` leaves a loop.

## Switch
```
switch (value?)
case (A)
  :a;
case (B)
  :b;
endswitch
```

## Parallel
```
fork
  :x;
fork again
  :y;
end fork
```
(`end merge` instead of `end fork` for "or" join.)

## Swimlanes
```
|Customer|
start
:Order;
|Shop|
:Ship;
```

## Other
- Notes: `note right: text`
- Connector: `(A)` ; `detach`; `kill`
- Color: `#palegreen:Action;`
- Partition: `partition Name { :a; }`
- Arrow label: `-> label;`

## Example
```
@startuml
start
:Read input;
if (valid?) then (yes)
  :Process;
else (no)
  :Show error;
  stop
endif
:Save;
stop
@enduml
```
