#!/usr/bin/env bash
# Quick check script for NixOS configuration

echo "NixOS Configuration Structure:"
echo "=============================="
echo

# Check if we're in the right directory
if [ ! -f "flake.nix" ]; then
    echo "Error: Not in NixOS configuration directory"
    exit 1
fi

# Show structure
echo "📁 Directory structure:"
tree -I '.git|.old|result*' -L 2

echo
echo "📝 Configuration files:"
echo "  - flake.nix: Entry point"
echo "  - hosts/t480: Host configuration"
echo "  - modules/: System modules (core, desktop, develop)"
echo "  - home/: User configuration"

echo
echo "✅ Ready to deploy!"
echo
echo "Next steps:"
echo "  1. Review configuration"
echo "  2. git add ."
echo "  3. git commit -m 'feat: minimal NixOS configuration with Flakes'"
echo "  4. git push origin dev"
echo
echo "To install on NixOS:"
echo "  sudo ./install.sh"
echo
echo "To test on existing system:"
echo "  make test"