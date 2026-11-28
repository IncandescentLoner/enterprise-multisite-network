# Multi-Site Enterprise Network

Reconstructed educational portfolio project; not original employer or university code.

## Architecture

```mermaid
flowchart LR
 B[Branch FRR] <-->|OSPF area 0 / 10.0.12.0-30| H[HQ FRR AS65001]
 H <-->|eBGP / 10.0.13.0-30| C[Cloud FRR AS65002]
 A[Ansible localhost] -. configuration backups .-> H
 A -.-> B
 A -.-> C
```

## Quick start

```bash
sudo apt update
sudo apt install -y frr ansible iproute2 iputils-ping
sudo bash lab.sh
sudo vtysh -N hq -c 'show ip ospf neighbor'
sudo vtysh -N hq -c 'show bgp summary'
sudo ip netns exec branch ping -c 3 10.0.13.2
sudo ansible-playbook -i localhost, backup.yml
sudo bash cleanup.sh
```

## Engineering documentation

- [Architecture](docs/architecture.md)
- [Detailed deployment guide](docs/deployment.md)
- [Validation and troubleshooting](docs/validation.md)

## Implementation status

Routing and backup baseline; VLAN segmentation and EVE-NG appliances pending. Runtime unverified.

Use only authorized lab environments. No production or measured performance claims.
