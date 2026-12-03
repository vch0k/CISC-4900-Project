#!/bin/sh
nft delete table ip nat
echo 0 > /proc/sys/net/ipv4/ip_forward
