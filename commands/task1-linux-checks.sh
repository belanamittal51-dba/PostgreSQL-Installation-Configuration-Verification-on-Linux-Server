#!/usr/bin/env bash
# Read-only Linux information checks for Amazon Linux 2023
set -e
cat /etc/os-release
hostname
hostnamectl
hostname -I
ip addr
lscpu
free -h
df -h
lsblk
