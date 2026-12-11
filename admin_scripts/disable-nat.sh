#!/bin/sh

# Delete the IPv4 "nat" table, which also removes its postrouting chain and the source-NAT rule.
nft delete table ip nat

# Turn off IPv4 forwarding so that the kernel drops packets addressed to other hosts instead of passing them on.
echo 0 > /proc/sys/net/ipv4/ip_forward
