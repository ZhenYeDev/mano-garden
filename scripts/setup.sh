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
sudo apt install python3-setuptools python3-wheel

# 3. Enter the following commands to install the installer script for Ubuntu version 24.04.

sudo apt update
wget https://repo.radeon.com/amdgpu-install/7.1.1/ubuntu/noble/amdgpu-install_7.1.1.70101-1_all.deb
sudo apt install ./amdgpu-install_7.1.1.70101-1_all.deb


# 4. 
amdgpu-install -y --usecase=graphics,rocm


# 2. Install Zsh and basic tools
echo "Installing dev tools..."
sudo apt install -y curl wget build-essential python3-pip python3-venv

# 4. Install ROCm (AMD GPU Support for 6700XT)
# Note: For ComfyUI to use AMD GPU, ROCm is essential
echo "Installing ROCm components for AMD GPU..."
sudo apt install -y libstdc++-12-dev # Common dependency for ROCm
# You might need to add the ROCm repository for specific versions
# But basic ComfyUI on Linux often works with the following python steps
