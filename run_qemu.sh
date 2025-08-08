#!/bin/bash
set -e

# Step 1: Clone Buildroot if not exists
if [ ! -d "buildroot" ]; then
    git clone https://github.com/buildroot/buildroot.git
fi

cd buildroot

# Step 2: Configure for vexpress-a9
make qemu_arm_vexpress_defconfig

# Step 3: Build
make -j$(nproc)

# Step 4: Run in QEMU
qemu-system-arm \
  -M vexpress-a9 \
  -m 512M \
  -kernel output/images/zImage \
  -dtb output/images/vexpress-v2p-ca9.dtb \
  -drive if=sd,format=raw,file=output/images/rootfs.ext2 \
  -append "root=/dev/mmcblk0 console=ttyAMA0" \
  -nographic
