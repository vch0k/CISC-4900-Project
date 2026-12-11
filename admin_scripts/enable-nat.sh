#!/bin/sh

# Create an IPv4 nftables table named "nat" to hold the NAT chains and rules.
nft add table ip nat

# Create a "postrouting" chain of type nat that runs just before packets leave, at the standard source-NAT priority of 100.
nft 'add chain ip nat postrouting { type nat hook postrouting priority 100 ; }'

# Rewrite the source address of every packet that leaves through eth1 to 146.245.249.159.
nft add rule ip nat postrouting oifname "eth1" snat to 146.245.249.159

# Turn on IPv4 forwarding so that the kernel passes packets between interfaces instead of dropping them.
echo 1 > proc/sys/net/ipv4/ip_forward
