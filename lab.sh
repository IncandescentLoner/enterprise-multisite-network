#!/bin/bash
set -eu
for n in hq branch cloud; do ip netns add "$n"; ip -n "$n" link set lo up; mkdir -p /run/frr/$n; chown frr:frr /run/frr/$n; done
link(){ ip link add "$3" type veth peer name "$4"; ip link set "$3" netns "$1"; ip link set "$4" netns "$2"; ip -n "$1" addr add "$5" dev "$3"; ip -n "$2" addr add "$6" dev "$4"; ip -n "$1" link set "$3" up; ip -n "$2" link set "$4" up; }
link hq branch hb bh 10.0.12.1/30 10.0.12.2/30
link hq cloud hc ch 10.0.13.1/30 10.0.13.2/30
for n in hq branch cloud; do ip netns exec "$n" sysctl -qw net.ipv4.ip_forward=1; for d in zebra ospfd bgpd; do ip netns exec "$n" /usr/lib/frr/$d -d -N "$n" -f /dev/null; done; done
sleep 3
for n in hq branch cloud; do vtysh -N "$n" -f "$PWD/configs/$n.conf"; done
