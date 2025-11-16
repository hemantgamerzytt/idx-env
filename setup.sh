#!/bin/bash
set -e

echo "========================================"
echo "           HemantGamerzYT               "
echo "========================================"

# Update system
echo "[+] Updating system..."
apt update && apt upgrade -y

# Install core tools
echo "[+] Installing basic utilities..."
apt install -y \
    git curl wget unzip zip tar \
    nano vim htop neofetch sudo \
    ca-certificates gnupg lsb-release \
    software-properties-common

# Development tools
echo "[+] Installing development packages..."
apt install -y \
    build-essential make cmake \
    gcc g++ python3 python3-pip

# Networking tools
echo "[+] Installing network utilities..."
apt install -y \
    net-tools iproute2 iputils-ping

# QEMU / KVM virtualization (optional)
echo "[+] Installing QEMU virtualization tools..."
apt install -y \
    qemu-system qemu-utils cloud-utils \
    qemu-kvm libvirt-daemon-system \
    libvirt-clients bridge-utils

# Termux compatibility (if running on Android)
if command -v termux-info >/dev/null 2>&1; then
    echo "[+] Termux detected! Adjusting environment..."
    pkg install -y proot-distro
fi

echo "========================================"
echo " Installation Completed Successfully! "
echo "========================================"
echo " You now have an IDX-like development environment."
