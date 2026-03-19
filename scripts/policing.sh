#!/bin/bash
# Apply traffic policing on client ingress
sudo tc qdisc add dev enp0s8 ingress
sudo tc filter add dev enp0s8 parent ffff: protocol ip u32 match u32 0 0 police rate 3.5mbit burst 20k drop flowid :1
sudo tc qdisc show dev enp0s8

