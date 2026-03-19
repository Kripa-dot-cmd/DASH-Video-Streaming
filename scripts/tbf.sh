#!/bin/bash
# Apply TBF traffic shaping
sudo tc qdisc add dev enp0s8 root tbf rate 2.5mbit burst 20k latency 50ms
sudo tc qdisc show dev enp0s8
