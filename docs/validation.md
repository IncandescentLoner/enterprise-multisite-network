# Validation and troubleshooting

Expected checks only; no measured results claimed.

| Scenario | Expected evidence | Verification |
|---|---|---|
| OSPF | HQ and branch neighbor FULL | sudo vtysh -N hq -c 'show ip ospf neighbor' |
| BGP | HQ and cloud established | sudo vtysh -N hq -c 'show bgp summary' |
| Reachability | Branch reaches cloud transit IP | sudo ip netns exec branch ping -c 3 10.0.13.2 |
| Backup | Three running configs saved | sudo ansible-playbook -i localhost, backup.yml |

## Troubleshooting

If adjacency fails inspect ip -n hq addr and ip -n branch addr. Check FRR daemon processes and /run/frr namespace sockets. If BGP establishes but routes are absent inspect show bgp ipv4 unicast and show ip route. Test a link outage using ip -n hq link set hb down, then restore with up. Run cleanup.sh after experiments.

## Evidence template

- Date and environment:
- Software versions:
- Command and actual output:
- Pass/fail and reason:
- Remediation and retest:
