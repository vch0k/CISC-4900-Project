#!/bin/sh
nft add table ip nat
nft 'add chain ip nat postrouting { type nat hook postrouting priority 100 ; }'
nft add rule ip nat postrouting oifname "eth1" snat to 146.245.249.159
echo 1 > proc/sys/net/ipv4/ip_forward
