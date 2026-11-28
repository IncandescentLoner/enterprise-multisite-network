# Deployment guide

Create a disposable Ubuntu ARM64 VM in UTM, allocate 4 vCPU and 6 GB RAM. Install FRR, Ansible, iproute2 and ping. Run lab.sh from repository root. Each router is a Linux network namespace with separate FRR sockets. HQ redistributes OSPF into BGP and BGP into OSPF. Inspect routing tables before testing connectivity.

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

Record OS, dependency versions and actual results. Run one VM lab at a time on the M1 16 GB Mac.
