#!/bin/bash
set -euo pipefail

read -rp "enter device name: " dev

sshfs "${dev}": "${HOME}/dev/${dev}" \
    -o reconnect \
    -o ServerAliveInterval=15 \
    -o ServerAliveCountMax=3

