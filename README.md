# Buildroot + QEMU (vexpress-a9) Embedded Linux Simulation

This project builds a minimal ARM Linux system using **Buildroot** and runs it
on **QEMU** simulating a `vexpress-a9` board.

## 1. Install prerequisites
```bash
sudo apt update
sudo apt install -y build-essential git qemu-system-arm \
    libncurses-dev flex bison bc python3 unzip

2. Clone Buildroot
bash
Copy
Edit
git clone https://github.com/buildroot/buildroot.git
cd buildroot
3. Select the target board (vexpress-a9)
bash
Copy
Edit
make qemu_arm_vexpress_defconfig
This loads a default configuration optimized for QEMU with the vexpress-a9 ARM platform.

4. Build the system
bash
Copy
Edit
make -j$(nproc)
This will:

Build the Linux kernel

Build the root filesystem (BusyBox-based)

Build a cross-toolchain

The output files will be inside:

bash
Copy
Edit
output/images/
5. Run in QEMU
bash
Copy
Edit
qemu-system-arm \
  -M vexpress-a9 \
  -m 512M \
  -kernel output/images/zImage \
  -dtb output/images/vexpress-v2p-ca9.dtb \
  -drive if=sd,format=raw,file=output/images/rootfs.ext2 \
  -append "root=/dev/mmcblk0 console=ttyAMA0" \
  -nographic
You should see the Linux boot process, ending with a BusyBox shell prompt:

bash
Copy
Edit
/ #
Press Ctrl+A then X to exit QEMU.

Optional script for automation
If you want a single script to build and run:

bash
Copy
Edit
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
Save this file as run_qemu.sh, make it executable:

bash
Copy
Edit
chmod +x run_qemu.sh
Run:

bash
Copy
Edit
./run_qemu.sh
