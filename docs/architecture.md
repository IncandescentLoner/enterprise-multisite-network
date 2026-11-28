# Architecture

```mermaid
flowchart LR
 B[Branch FRR] <-->|OSPF area 0 / 10.0.12.0-30| H[HQ FRR AS65001]
 H <-->|eBGP / 10.0.13.0-30| C[Cloud FRR AS65002]
 A[Ansible localhost] -. configuration backups .-> H
 A -.-> B
 A -.-> C
```

Routing and backup baseline; VLAN segmentation and EVE-NG appliances pending. Runtime unverified.
