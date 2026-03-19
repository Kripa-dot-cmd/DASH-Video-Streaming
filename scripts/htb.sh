#!/bin/bash
# Apply HTB traffic shaping
sudo tc qdisc del dev enp0s8 root
sudo tc qdisc add dev enp0s8 root handle 1: htb default 10
sudo tc class add dev enp0s8 parent 1: classid 1:10 htb rate 2.5mbit ceil 5mbit burst 20k
sudo tc qdisc show dev enp0s8
