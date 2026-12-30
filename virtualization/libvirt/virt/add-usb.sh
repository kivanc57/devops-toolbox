#!/bin/bash
set -euo pipefail

# connect device via USB

# activate sockets
sudo systemctl enable --now virtnodedevd.socket
sudo systemctl enable --now virtnodedevd-ro.socket
sudo systemctl enable --now virtnodedevd-admin.socket

# confirm
sudo virsh -c qemu:///system nodedev-list --cap usb_device

# libvirt: choose VM → 'Open' -> show VM details (bulb icon) → add hardware → USB host device -> add

