# NixOS Configuration

Clean, minimal NixOS configuration with Flakes for ThinkPad T480.

## Features

- **Minimal** - Only essential packages (~50 packages base)
- **Modular** - Clean separation of concerns
- **Fast** - Optimized for quick boot and responsiveness
- **Reproducible** - Flakes ensure exact same system anywhere
- **Modern** - Hyprland (Wayland), PipeWire, latest tools

## Quick Start

### From NixOS Live USB

```bash
# Clone configuration
git clone https://github.com/YOUR_USERNAME/nixos-config
cd nixos-config

# Run installer
sudo ./install.sh
```

### From existing NixOS

```bash
# Clone to /etc/nixos
sudo git clone https://github.com/YOUR_USERNAME/nixos-config /etc/nixos
cd /etc/nixos

# Build and switch
make switch
```

## Structure

```
.
├── flake.nix           # Entry point with inputs/outputs
├── hosts/
│   └── t480/          # Host-specific configuration
│       └── default.nix
├── modules/
│   ├── core/          # Base system (boot, networking, hardware)
│   ├── desktop/       # Hyprland + Wayland tools
│   └── develop/       # Development environment
├── home/              # Home Manager configuration
│   ├── shell/         # Zsh + Starship + aliases
│   ├── programs/      # Git, Tmux, CLI tools
│   └── desktop/       # Hyprland, Waybar, Kitty
└── install.sh         # Automated installer
```

## Hardware

Optimized for ThinkPad T480:
- Intel CPU with microcode updates
- Intel graphics with VA-API
- TLP battery management (75-85% charge)
- TrackPoint and TouchPad support
- 16GB RAM, 1TB NVMe configuration

## Key Bindings

| Key | Action |
|-----|--------|
| `Super + Return` | Terminal |
| `Super + D` | Launcher |
| `Super + Q` | Close |
| `Super + [1-9]` | Workspace |
| `Super + H/J/K/L` | Focus (Vim-style) |
| `Super + F` | Fullscreen |
| `Super + V` | Float |
| `Print` | Screenshot region |

## Daily Commands

```bash
make switch    # Apply configuration
make update    # Update flake inputs
make test      # Test changes without applying
make clean     # Garbage collect old generations
make rollback  # Revert to previous generation
```

## Customization

### Add System Package

Edit appropriate module in `modules/`:
```nix
environment.systemPackages = with pkgs; [
  package-name
];
```

### Add User Package

Edit `home/default.nix`:
```nix
home.packages = with pkgs; [
  package-name
];
```

### Change Git Config

Edit `home/programs/default.nix`:
```nix
programs.git = {
  userName = "Your Name";
  userEmail = "email@example.com";
};
```

## Installation

The installer (`install.sh`) will:
1. Partition disk (EFI + 32GB Swap + Root)
2. Generate hardware configuration
3. Install NixOS with Flakes
4. Setup user account

Default disk layout:
- `/dev/nvme0n1p1` - 512MB EFI
- `/dev/nvme0n1p2` - 32GB Swap
- `/dev/nvme0n1p3` - Rest for Root

## Stack

- **OS**: NixOS 24.05
- **WM**: Hyprland (Wayland)
- **Bar**: Waybar
- **Terminal**: Kitty
- **Shell**: Zsh + Starship
- **Editor**: Neovim
- **Browser**: Firefox
- **Theme**: Tokyo Night

## Troubleshooting

### WiFi Setup
```bash
wpa_cli
> add_network
> set_network 0 ssid "NAME"
> set_network 0 psk "PASSWORD"
> enable_network 0
```

### Check Logs
```bash
journalctl -xe
journalctl -u display-manager
```

### Rollback
```bash
make rollback
```

## Tips

- Use `nix search nixpkgs <package>` to find packages
- Run `nix flake update` weekly for updates
- Use `nix-tree` to visualize dependencies
- Enable `nix-direnv` for per-project environments

## License

MIT