# Network diagram (nwdiag)

Inside `@startuml`, use a `nwdiag { ... }` block.

## Elements
- Network: `network dmz { address = "210.x.x.x/24" ... }`
- Server in network: `web01 [address = "210.x.x.1"];`
- Server in two networks: declare it in both networks.
- Group: `group { color = "#FFAAAA"; web01; web02; }`
- Description / shape: `web01 [description = "Web", shape = database];`
- Network color: `color = "pink";`

## Example
```
@startuml
nwdiag {
  network dmz {
    address = "210.x.x.x/24"
    web01 [address = "210.x.x.1"];
    web02 [address = "210.x.x.2"];
  }
  network internal {
    address = "172.x.x.x/24"
    web01 [address = "172.x.x.1"];
    db01 [address = "172.x.x.100", shape = database];
  }
}
@enduml
```
