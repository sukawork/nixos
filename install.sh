#!/usr/bin/env bash
# NixOS Installation Script
# Clean, automated, production-ready

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
DISK="/dev/nvme0n1"  # Change if different
HOSTNAME="t480"
USERNAME="cizen"

# Functions
log() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }

confirm() {
    read -p "$1 (y/n): " -n 1 -r
    echo
    [[ $REPLY =~ ^[Yy]$ ]]
}

check_root() {
    if [[ $EUID -ne 0 ]]; then
        error "This script must be run as root"
    fi
}

detect_system() {
    log "Detecting system..."
    
    # Check if EFI
    if [ -d /sys/firmware/efi ]; then
        BOOT_MODE="UEFI"
        log "Boot mode: UEFI"
    else
        error "Only UEFI systems supported"
    fi
    
    # List disks
    log "Available disks:"
    lsblk -d -o NAME,SIZE,TYPE | grep disk
    
    # Confirm disk
    warning "Will install on ${DISK}"
    warning "ALL DATA WILL BE DESTROYED!"
    
    if ! confirm "Continue with installation on ${DISK}?"; then
        error "Installation cancelled"
    fi
}

partition_disk() {
    log "Partitioning ${DISK}..."
    
    # Clear disk
    wipefs -af ${DISK}
    sgdisk --zap-all ${DISK}
    
    # Create partitions
    sgdisk -n 1:1M:+512M -t 1:EF00 -c 1:"EFI" ${DISK}
    sgdisk -n 2:0:+32G -t 2:8200 -c 2:"SWAP" ${DISK}
    sgdisk -n 3:0:0 -t 3:8300 -c 3:"ROOT" ${DISK}
    
    # Wait for devices
    sleep 2
    
    # Format
    mkfs.fat -F32 ${DISK}p1
    mkswap ${DISK}p2
    mkfs.ext4 -L nixos ${DISK}p3
    
    # Mount
    mount ${DISK}p3 /mnt
    mkdir -p /mnt/boot
    mount ${DISK}p1 /mnt/boot
    swapon ${DISK}p2
    
    success "Disk partitioned and mounted"
}

generate_config() {
    log "Generating hardware configuration..."
    nixos-generate-config --root /mnt
    
    # Move hardware config to correct location
    mkdir -p /mnt/etc/nixos/hosts/${HOSTNAME}
    mv /mnt/etc/nixos/hardware-configuration.nix /mnt/etc/nixos/hosts/${HOSTNAME}/hardware.nix
    
    success "Hardware configuration generated"
}

clone_config() {
    log "Copying configuration..."
    
    # Copy all config files
    cp -r * /mnt/etc/nixos/
    
    # Ensure git directory is not copied
    rm -rf /mnt/etc/nixos/.git
    
    success "Configuration installed"
}

install_nixos() {
    log "Installing NixOS..."
    
    # Install with flake
    nixos-install --flake /mnt/etc/nixos#${HOSTNAME} --no-root-passwd
    
    success "NixOS installed successfully!"
}

post_install() {
    log "Post-installation setup..."
    
    # Set user password
    log "Setting password for user ${USERNAME}"
    nixos-enter --root /mnt -c "passwd ${USERNAME}"
    
    success "Post-installation complete"
}

main() {
    clear
    echo "================================"
    echo "   NixOS Automated Installer"
    echo "================================"
    echo
    echo "System: ThinkPad T480"
    echo "Disk: ${DISK}"
    echo "RAM: 16GB"
    echo "User: ${USERNAME}"
    echo
    
    check_root
    detect_system
    partition_disk
    generate_config
    clone_config
    install_nixos
    post_install
    
    echo
    echo "================================"
    echo "   Installation Complete!"
    echo "================================"
    echo
    echo "Remove installation media and reboot:"
    echo "  umount -R /mnt"
    echo "  reboot"
    echo
}

# Run if not sourced
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi