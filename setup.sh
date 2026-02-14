#!/usr/bin/env bash
# ============================================================================
# Quick Setup Script - Repeatable Development Environment
# ============================================================================
# Detects platform and runs Ansible playbook with appropriate options
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=========================================="
echo "🚀 Repeatable Environment Setup"
echo "=========================================="
echo ""

# Detect platform
if [[ "$(uname -s)" == "Darwin" ]]; then
    PLATFORM="macOS"
elif grep -qi microsoft /proc/version 2>/dev/null; then
    PLATFORM="WSL"
elif [[ "$(uname -s)" == "Linux" ]]; then
    PLATFORM="Linux"
else
    PLATFORM="Unknown"
fi

echo "Detected platform: $PLATFORM"
echo ""

# Check for Ansible
if ! command -v ansible-playbook >/dev/null 2>&1; then
    echo "❌ Ansible not found. Please install Ansible first:"
    echo ""
    case $PLATFORM in
        "macOS")
            echo "  brew install ansible"
            ;;
        "Linux"|"WSL")
            echo "  # Debian/Ubuntu:"
            echo "  sudo apt install ansible"
            echo ""
            echo "  # Arch/CachyOS:"
            echo "  sudo pacman -S ansible"
            echo ""
            echo "  # Fedora/RHEL:"
            echo "  sudo dnf install ansible"
            ;;
    esac
    exit 1
fi

echo "✅ Ansible found: $(ansible --version | head -n1)"
echo ""

# Install Ansible Galaxy requirements
echo "→ Installing Ansible Galaxy collections..."
ansible-galaxy collection install -r requirements.yml

echo ""
echo "=========================================="
echo "Ready to run playbook"
echo "=========================================="
echo ""
echo "Choose installation mode:"
echo "  1) Full install (everything)"
echo "  2) CLI only (skip GUI apps)"
echo "  3) Custom (select tags)"
echo ""
read -p "Enter choice [1-3]: " choice

case $choice in
    1)
        echo ""
        echo "→ Running full installation..."
        ansible-playbook playbook.yml --ask-become-pass
        ;;
    2)
        echo ""
        echo "→ Running CLI-only installation (skipping GUI)..."
        ansible-playbook playbook.yml --skip-tags "gui,terminal" --ask-become-pass
        ;;
    3)
        echo ""
        echo "Available tags: common, fonts, terminal, neovim, gui, python, nodejs"
        read -p "Enter tags to run (comma-separated): " tags
        ansible-playbook playbook.yml --tags "$tags" --ask-become-pass
        ;;
    *)
        echo "Invalid choice. Exiting."
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "✨ Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Reload your shell: exec \$SHELL"
echo "  2. Launch Ghostty (if installed)"
echo "  3. Open Neovim: nvim"
echo "  4. Launch Neovide: neovide (if installed)"
echo ""
echo "Config locations:"
echo "  - Dotfiles: ~/dotfiles"
echo "  - Neovim: ~/.config/nvim"
echo "  - Ghostty: ~/.config/ghostty"
echo ""
