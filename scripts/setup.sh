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

# 3. Enter the following commands to install the installer script for Ubuntu version 24.04.

sudo apt update
OS_CODENAME=$(lsb_release -cs)
wget -O amdgpu-install_all.deb https://repo.radeon.com/amdgpu-install/7.1.1/ubuntu/$OS_CODENAME/amdgpu-install_7.1.1.70101-1_all.deb
sudo apt install ./amdgpu-install_all.deb

# 2. Install Zsh and basic tools
echo "Installing dev tools..."
sudo apt install -y curl wget build-essential python3-pip python3-venv

# 3. 动态获取当前内核版本并安装对应的 headers
echo "Installing linux-headers for current kernel: $(uname -r)"
sudo apt install -y linux-headers-$(uname -r)

# 4. 
amdgpu-install -y --usecase=graphics,rocm

echo "Install finished, please reboot your device."


