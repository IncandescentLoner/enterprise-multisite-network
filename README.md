# Multi-site routing lab

Reconstructed portfolio lab; not original employer or university code. Use a disposable Ubuntu ARM64 VM on Apple Silicon.

Topology: branch -- OSPF -- HQ -- eBGP -- cloud.

## Setup
```sh
sudo apt update
sudo apt install -y frr ansible iproute2 iputils-ping
sudo bash lab.sh
sudo vtysh -N hq -c 'show ip ospf neighbor'
sudo vtysh -N hq -c 'show bgp summary'
sudo ip netns exec branch ping -c 3 10.0.13.2
sudo ansible-playbook -i localhost, backup.yml
sudo bash cleanup.sh
```

Routing and backup baseline; VLAN segmentation and EVE-NG appliance topology are not implemented. Runtime validation pending. Do not run on production hosts.
