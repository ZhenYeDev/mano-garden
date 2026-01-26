#!/bin/bash

# =================================================================
# Ubuntu Development & AI Art Environment Setup Script
# Target: Ubuntu 24.04/22.04 | Hardware: AMD 6700XT
# =================================================================

set -e # Exit on error

echo "Starting environment setup..."

# 1. Update System
echo "Updating system packages..."
sudo apt update && sudo apt upgrade -y


# 2. Install kernel headers and development packages.
sudo apt install python3-setuptools python3-wheel libstdc++-12-dev

# 2. Install Zsh and basic tools
echo "Installing dev tools..."
sudo apt install -y curl wget build-essential python3-pip python3-venv

# important
OS_CODENAME=$(lsb_release -cs)
wget https://repo.radeon.com/amdgpu-install/6.2/ubuntu/$OS_CODENAME/amdgpu-install_6.2.60200-1_all.deb
sudo apt install ./amdgpu-install_6.2.60200-1_all.deb -y
sudo amdgpu-install -y --usecase=graphics,rocm --no-dkms
sudo apt install libnuma-dev

sudo usermod -a -G render,video $USER

echo "Install finished, please reboot your device."


