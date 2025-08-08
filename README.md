# Buildroot + QEMU (vexpress-a9) Embedded Linux Simulation

This project builds a minimal ARM Linux system using **Buildroot** and runs it
on **QEMU** simulating a `vexpress-a9` board.

## 1. Install prerequisites
```bash
sudo apt update
sudo apt install -y build-essential git qemu-system-arm \
    libncurses-dev flex bison bc python3 unzip
