# 📖 Complete Setup Guide - Repeatable Development Environment

**A comprehensive guide to setting up and maintaining your cross-platform development environment.**

---

## 📑 Table of Contents

1. [Overview](#overview)
2. [Prerequisites](#prerequisites)
3. [Quick Start](#quick-start)
4. [Platform-Specific Instructions](#platform-specific-instructions)
5. [What Gets Installed](#what-gets-installed)
6. [Configuration Details](#configuration-details)
7. [Customization](#customization)
8. [Troubleshooting](#troubleshooting)
9. [Maintenance & Updates](#maintenance--updates)
10. [Advanced Usage](#advanced-usage)

---

## Overview

This setup provides a **fully reproducible development environment** across:
- macOS (Intel & Apple Silicon)
- Linux (Arch, Debian, Ubuntu, Fedora)
- WSL (Windows Subsystem for Linux)

### Architecture

```
┌─────────────────────────────────────────────────────────────┐
│  Ansible Playbook (Cross-Platform Orchestration)            │
│  ├── Detects OS & WSL                                        │
│  ├── Installs applications via package managers             │
│  └── Clones & configures dotfiles                           │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│  Dotfiles Repository (Your Configs)                          │
│  ├── Ghostty config + cursor shaders                         │
│  ├── Neovide settings                                        │
│  ├── NvChad customizations                                   │
│  ├── Shell config (zsh)                                      │
│  └── Tool configs (uv, starship)                             │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│  Upstream Repos (Fetched Automatically)                      │
│  ├── NvChad/starter                                          │
│  ├── sahaj-b/ghostty-cursor-shaders                          │
│  └── Package repos (Homebrew, AUR, etc.)                     │
└─────────────────────────────────────────────────────────────┘
```

---

## Prerequisites

### 🔑 Required on All Platforms

1. **Git** - Version control
   ```bash
   git --version  # Should show v2.x or higher
   ```

2. **SSH Key for GitHub** - To clone private dotfiles repo
   ```bash
   # Check if you have an SSH key
   ls -la ~/.ssh/id_*.pub

   # If not, generate one
   ssh-keygen -t ed25519 -C "your_email@example.com"

   # Add to GitHub
   cat ~/.ssh/id_ed25519.pub
   # Copy output and add at: https://github.com/settings/keys
   ```

3. **Ansible** - Automation tool
   - See platform-specific installation below

### 📦 Platform-Specific Prerequisites

#### macOS
```bash
# 1. Install Xcode Command Line Tools
xcode-select --install

# 2. Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 3. Add Homebrew to PATH (Apple Silicon)
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"

# 4. Install Ansible
brew install ansible
```

#### Arch Linux / CachyOS
```bash
# Install Ansible and dependencies
sudo pacman -S ansible git python-pip base-devel
```

#### Debian / Ubuntu
```bash
# Install Ansible
sudo apt update
sudo apt install ansible git python3-pip software-properties-common
```

#### Fedora / RHEL
```bash
# Install Ansible
sudo dnf install ansible git python3-pip
```

#### WSL (Ubuntu-based)
```bash
# 1. Install WSL 2 on Windows
# In PowerShell (Admin):
wsl --install

# 2. Inside WSL, install Ansible
sudo apt update
sudo apt install ansible git python3-pip

# 3. For GUI apps, ensure WSLg is enabled (Windows 11)
wsl --version  # Should show WSL version 2.x with WSLg support

# 4. Test GUI support
wslview https://example.com  # Should open Windows browser
```

---

## Quick Start

### 🚀 Method 1: Automated Script (Recommended)

```bash
# 1. Clone the playbook repository
cd ~
git clone <your-playbook-repo-url> repeatable-environment
cd repeatable-environment

# 2. Install Ansible Galaxy requirements
ansible-galaxy collection install -r requirements.yml

# 3. Run the interactive setup script
./setup.sh
```

The script will:
- ✅ Detect your platform (macOS/Linux/WSL)
- ✅ Check for Ansible
- ✅ Let you choose full or partial installation
- ✅ Run the playbook with appropriate tags

### 🛠️ Method 2: Manual Ansible

```bash
# 1. Clone and prepare
cd ~
git clone <your-playbook-repo-url> repeatable-environment
cd repeatable-environment
ansible-galaxy collection install -r requirements.yml

# 2. Review and customize variables
nano group_vars/all.yml

# 3. Run the playbook
ansible-playbook playbook.yml --ask-become-pass

# 4. Reload your shell
exec $SHELL
```

---

## Platform-Specific Instructions

### 🍎 macOS (Complete Walkthrough)

```bash
# === Step 1: Prerequisites ===
# Install Xcode tools
xcode-select --install

# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

# Install Ansible
brew install ansible

# === Step 2: Setup SSH Key ===
# Generate SSH key if needed
ssh-keygen -t ed25519 -C "11626756+buggerman@users.noreply.github.com"
cat ~/.ssh/id_ed25519.pub  # Add to GitHub

# === Step 3: Clone Playbook ===
cd ~
git clone <playbook-repo-url> repeatable-environment
cd repeatable-environment

# === Step 4: Install Dependencies ===
ansible-galaxy collection install -r requirements.yml

# === Step 5: Run Full Installation ===
./setup.sh
# Choose option 1 (Full install)

# === Step 6: Verify ===
# Open new terminal or reload
exec $SHELL

# Check installations
ghostty --version
nvim --version
neovide --version
uv --version
fnm --version
starship --version

# === Step 7: Launch Applications ===
# Open Ghostty from Applications or:
open -a Ghostty

# Open Neovim (plugins auto-install on first run)
nvim

# Open Neovide
neovide
```

### 🐧 Linux (Arch/CachyOS)

```bash
# === Step 1: Install Ansible ===
sudo pacman -S ansible git python-pip base-devel

# Optional: Install yay (AUR helper) for Ghostty
cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

# === Step 2: Setup SSH Key ===
ssh-keygen -t ed25519 -C "your_email@example.com"
cat ~/.ssh/id_ed25519.pub  # Add to GitHub

# === Step 3: Clone and Run ===
cd ~
git clone <playbook-repo-url> repeatable-environment
cd repeatable-environment
ansible-galaxy collection install -r requirements.yml

# === Step 4: Run Playbook ===
ansible-playbook playbook.yml --ask-become-pass

# === Step 5: Reload Shell ===
exec $SHELL

# === Step 6: Launch Apps ===
ghostty &
neovide &
```

### 🐧 Linux (Debian/Ubuntu)

```bash
# === Step 1: Install Ansible ===
sudo apt update
sudo apt install ansible git python3-pip software-properties-common

# === Step 2: Install Rust (needed for some tools) ===
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.cargo/env

# === Step 3: Clone and Run ===
cd ~
git clone <playbook-repo-url> repeatable-environment
cd repeatable-environment
ansible-galaxy collection install -r requirements.yml

# === Step 4: Run Playbook ===
# Note: Ghostty will be built from source (takes ~5 minutes)
ansible-playbook playbook.yml --ask-become-pass

# === Step 5: Reload Shell ===
exec $SHELL
```

### 🪟 WSL (Ubuntu)

```bash
# === Step 1: Verify WSL Version ===
# In Windows PowerShell:
wsl --version
# Should show WSL 2.x with WSLg support

# === Step 2: Inside WSL ===
sudo apt update
sudo apt install ansible git python3-pip

# === Step 3: Check GUI Support ===
# Test if WSLg works
wslview https://example.com  # Should open Windows browser

# === Step 4: Clone and Run ===
cd ~
git clone <playbook-repo-url> repeatable-environment
cd repeatable-environment
ansible-galaxy collection install -r requirements.yml

# === Step 5: Choose Installation Type ===
# If WSLg works (Windows 11):
./setup.sh  # Choose full install

# If NO GUI support:
ansible-playbook playbook.yml --skip-tags "gui,terminal" --ask-become-pass

# === Step 6: Fonts (Manual) ===
# Fonts must be installed on Windows, not WSL:
# 1. Download from: https://github.com/ryanoasis/nerd-fonts/releases
# 2. Install JetBrainsMono Nerd Font on Windows
# 3. Configure Windows Terminal to use it
```

---

## What Gets Installed

### 📦 Applications

| App | macOS | Arch | Debian | Fedora | WSL | Purpose |
|-----|-------|------|--------|--------|-----|---------|
| **Ghostty** | ✅ Homebrew | ✅ AUR | ✅ Source | ✅ Source | ⚠️ WSLg only | Terminal |
| **Neovim** | ✅ Homebrew | ✅ pacman | ✅ apt | ✅ dnf | ✅ apt | Editor |
| **Neovide** | ✅ Homebrew | ✅ pacman | ✅ cargo | ✅ cargo | ⚠️ WSLg only | GUI Neovim |
| **uv** | ✅ Homebrew | ✅ cargo | ✅ curl | ✅ curl | ✅ curl | Python |
| **fnm** | ✅ Homebrew | ✅ cargo | ✅ curl | ✅ curl | ✅ curl | Node.js |
| **starship** | ✅ Homebrew | ✅ pacman | ✅ cargo | ✅ cargo | ✅ cargo | Prompt |
| **eza** | ✅ Homebrew | ✅ pacman | ✅ cargo | ✅ cargo | ✅ cargo | Better ls |
| **bat** | ✅ Homebrew | ✅ pacman | ✅ apt | ✅ dnf | ✅ apt | Better cat |
| **ripgrep** | ✅ Homebrew | ✅ pacman | ✅ apt | ✅ dnf | ✅ apt | Fast grep |
| **direnv** | ✅ Homebrew | ✅ pacman | ✅ apt | ✅ dnf | ✅ apt | Auto-env |

### 🎨 Fonts

- **JetBrainsMono Nerd Font** (primary, used in Ghostty)
- **Monaspace Neon Nerd Font** (alternative)

### 📁 File Structure After Installation

```
~/
├── .zshrc                    → Symlink to ~/dotfiles/zsh/.zshrc
├── dotfiles/                 # Your dotfiles repo (cloned)
│   ├── config/
│   │   ├── ghostty/
│   │   ├── neovide/
│   │   ├── nvim/
│   │   ├── starship/
│   │   └── uv/
│   ├── zsh/
│   └── bootstrap.sh
│
└── .config/
    ├── ghostty/
    │   ├── config            → Symlink to ~/dotfiles/config/ghostty/config
    │   └── shaders/
    │       ├── neovide.glsl  → Symlink to ~/dotfiles/config/ghostty/shaders/neovide.glsl
    │       └── ghostty-cursor-shaders/  # Cloned repo
    │
    ├── neovide/
    │   └── config.toml       → Symlink to ~/dotfiles/config/neovide/config.toml
    │
    ├── nvim/                 # NvChad starter (cloned)
    │   ├── init.lua
    │   ├── lua/
    │   │   ├── neovide_settings.lua  → Symlink to ~/dotfiles/...
    │   │   └── ...
    │   └── lazy-lock.json
    │
    ├── starship.toml         → Symlink to ~/dotfiles/config/starship/starship.toml
    │
    └── uv/
        └── config.toml       → Symlink to ~/dotfiles/config/uv/config.toml
```

---

## Configuration Details

### 🖥️ Ghostty Terminal

**Config Location:** `~/.config/ghostty/config`

```toml
# Font
font-family = "JetBrainsMono Nerd Font"
font-size = 14

# Theme
theme = Dracula

# Transparency
background-opacity = 0.85
background-blur-radius = 20

# Cursor Animation
custom-shader = "./shaders/ghostty-cursor-shaders/cursor_warp.glsl"
custom-shader-animation = always
shell-integration-features = no-cursor

# Window
window-padding-x = 10
window-padding-y = 10
```

**Available Cursor Shaders:**
- `cursor_warp.glsl` - Neovide-like (default)
- `cursor_sweep.glsl` - Sweep effect
- `cursor_tail.glsl` - Kitty-like trail
- `ripple_cursor.glsl` - Ripple effect
- `sonic_boom_cursor.glsl` - Sonic boom

**Change shader:**
```bash
# Edit config
nano ~/.config/ghostty/config

# Change this line:
custom-shader = "./shaders/ghostty-cursor-shaders/cursor_sweep.glsl"

# Restart Ghostty
```

### 🎨 Neovide GUI

**Config Location:** `~/.config/neovide/config.toml`

```toml
# Titlebar
frame = "transparent"
idle = true

[font]
normal = ["JetBrainsMono Nerd Font"]
size = 14.0
```

**Cursor Effects:** `~/.config/nvim/lua/neovide_settings.lua`

```lua
-- Current settings:
vim.g.neovide_cursor_vfx_mode = "railgun"          -- Effect style
vim.g.neovide_cursor_animation_length = 0.02       -- Animation speed
vim.g.neovide_cursor_trail_size = 1.0              -- Trail length
vim.g.neovide_cursor_vfx_particle_density = 8.0    -- Particle count
vim.g.neovide_opacity = 0.85                       -- Background opacity
vim.g.neovide_window_blurred = true                -- Blur behind window
```

**Available effects:**
- `railgun` (current)
- `torpedo`
- `pixiedust`
- `sonicboom`
- `ripple`
- `wireframe`

### 📝 NvChad (Neovim)

**Config Location:** `~/.config/nvim/`

**First Launch:**
```bash
nvim
# Wait 1-2 minutes for plugins to install
# Press 'q' if a dashboard appears
# Plugins compile automatically
```

**Key Bindings:**
- `<Space>` - Leader key
- `<Space>ff` - Find files
- `<Space>fw` - Live grep
- `<Space>th` - Change theme
- `<Space>e` - Toggle file explorer

**In Neovide (GUI):**
- `Cmd+V` / `Ctrl+V` - Paste (macOS/Linux)
- `Cmd+C` / `Ctrl+C` - Copy
- `Cmd+X` / `Ctrl+X` - Cut

### 🐍 Python (uv)

**Config Location:** `~/.config/uv/config.toml`

```toml
[python]
default = "3.14"
```

**Usage:**
```bash
# Create virtual environment
cd myproject
uv venv --python 3.14

# Activate (or use direnv)
source .venv/bin/activate

# Install packages
uv add requests pytest

# Run script
uv run python script.py

# Install different Python version
uv python install 3.12
```

### 🟢 Node.js (fnm)

**Auto-configured in:** `~/.zshrc`

**Usage:**
```bash
# Install Node version
fnm install 22
fnm install 20

# Set default
fnm default 22

# List installed versions
fnm list

# Use specific version
fnm use 20

# Auto-switch on cd (already enabled)
# Just create .node-version in project:
echo "20" > .node-version
cd .  # Automatically switches to Node 20
```

### ⭐ Starship Prompt

**Config Location:** `~/.config/starship.toml`

**Current format:**
```
directory git_branch python node ❯
```

**Customize:**
```bash
# Edit config
nano ~/.config/starship.toml

# See full docs:
# https://starship.rs/config/
```

---

## Customization

### 🔧 Change Python Version

**Method 1: Edit Ansible vars (before running playbook)**
```bash
# Edit group_vars/all.yml
nano ~/repeatable-environment/group_vars/all.yml

# Change:
python_version: "3.12"  # Instead of 3.14

# Re-run playbook
ansible-playbook playbook.yml --tags "python"
```

**Method 2: Manual (after installation)**
```bash
# Install different version
uv python install 3.12

# Update config
nano ~/.config/uv/config.toml
# Change: default = "3.12"
```

### 🔧 Change Node.js Version

**Method 1: Edit Ansible vars**
```bash
# Edit group_vars/all.yml
nano ~/repeatable-environment/group_vars/all.yml

# Change:
nodejs_version: "20"  # Instead of 22

# Re-run playbook
ansible-playbook playbook.yml --tags "nodejs"
```

**Method 2: Manual**
```bash
fnm install 20
fnm default 20
```

### 🔧 Use Different Dotfiles Repo

```bash
# Edit group_vars/all.yml
nano ~/repeatable-environment/group_vars/all.yml

# Change:
dotfiles_repo: "git@github.com:yourusername/dotfiles.git"

# Re-run playbook
ansible-playbook playbook.yml --tags "common"
```

### 🔧 Skip GUI Apps (Headless Server)

```bash
# Method 1: Use setup script
./setup.sh
# Choose option 2 (CLI only)

# Method 2: Manual
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

### 🔧 Install Only Specific Components

```bash
# Only Neovim and Python
ansible-playbook playbook.yml --tags "neovim,python"

# Only terminal tools
ansible-playbook playbook.yml --tags "common,terminal"

# Everything except GUI
ansible-playbook playbook.yml --skip-tags "gui"
```

---

## Troubleshooting

### 🔍 General Issues

#### Ansible Command Not Found
```bash
# macOS
brew install ansible

# Linux
sudo apt install ansible     # Debian/Ubuntu
sudo pacman -S ansible       # Arch
sudo dnf install ansible     # Fedora
```

#### Ansible Module Not Found (community.general)
```bash
ansible-galaxy collection install community.general
```

#### SSH Key Issues (Can't Clone Dotfiles)
```bash
# Generate new key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Test GitHub connection
ssh -T git@github.com
# Should see: "Hi username! You've successfully authenticated..."

# If fails, add key to GitHub:
cat ~/.ssh/id_ed25519.pub
# Copy and add at: https://github.com/settings/keys
```

### 🍎 macOS Specific

#### Homebrew Not in PATH
```bash
# Apple Silicon
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"

# Intel
echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/usr/local/bin/brew shellenv)"

# Reload shell
exec $SHELL
```

#### Command Not Found After Install
```bash
# Reload shell to update PATH
exec $SHELL

# Or source zshrc
source ~/.zshrc
```

#### Ghostty Won't Open
```bash
# Check if installed
brew list ghostty

# If not, reinstall
brew install --cask ghostty

# Launch from terminal first time
open -a Ghostty
```

### 🐧 Linux Specific

#### eza/starship Not Found (Debian/Ubuntu)
```bash
# Install Rust if not present
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.cargo/env

# Install via cargo
cargo install eza
cargo install starship --locked

# Add to PATH
export PATH="$HOME/.cargo/bin:$PATH"
```

#### Ghostty Build Fails
```bash
# Install dependencies (Debian/Ubuntu)
sudo apt install build-essential libgtk-4-dev libadwaita-1-dev git zig

# Arch - use AUR instead
yay -S ghostty
```

#### Permission Denied Errors
```bash
# Make sure you use --ask-become-pass
ansible-playbook playbook.yml --ask-become-pass

# Or add your user to sudoers without password (not recommended)
```

### 🪟 WSL Specific

#### GUI Apps Not Working
```bash
# Check WSL version
wsl --version  # Should be 2.x with WSLg

# Test GUI support
wslview https://example.com

# If not working, skip GUI apps
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

#### Fonts Not Showing
```bash
# Fonts must be installed on Windows, not WSL:
# 1. Download: https://github.com/ryanoasis/nerd-fonts/releases/latest
# 2. Download JetBrainsMono.zip
# 3. Extract and install on Windows
# 4. Configure Windows Terminal or your WSL terminal to use the font
```

#### Slow File System Performance
```bash
# Work in /home/ not /mnt/c/
cd ~
# /mnt/c/ is Windows filesystem (slow)
# ~ is Linux filesystem (fast)
```

### 📝 Neovim Issues

#### Plugins Not Installing
```bash
# Open Neovim
nvim

# Manually trigger plugin install
:Lazy sync

# If errors, check internet connection
# Or clear cache and retry:
rm -rf ~/.local/share/nvim
nvim  # Plugins will reinstall
```

#### Neovide Cursor Effects Not Working
```bash
# Check if settings file is loaded
nvim ~/.config/nvim/init.lua

# Should contain:
if vim.g.neovide then
    require('neovide_settings')
end

# Verify symlink exists
ls -la ~/.config/nvim/lua/neovide_settings.lua
```

### 🐍 Python Issues

#### uv Not Found
```bash
# macOS
brew install uv

# Linux - reinstall via curl
curl -LsSf https://astral.sh/uv/install.sh | sh

# Add to PATH
export PATH="$HOME/.cargo/bin:$PATH"
source ~/.zshrc
```

#### Python Version Not Installing
```bash
# Check uv is working
uv --version

# Manually install Python
uv python install 3.14

# List available versions
uv python list
```

### 🟢 Node.js Issues

#### fnm Not Found
```bash
# macOS
brew install fnm

# Linux - reinstall
curl -fsSL https://fnm.vercel.app/install | bash

# Source zshrc
source ~/.zshrc
```

#### Node Not Auto-Switching
```bash
# Check if fnm env is loaded
which fnm

# Verify .zshrc has:
eval "$(fnm env --use-on-cd --corepack-enabled)"

# Reload shell
exec $SHELL
```

---

## Maintenance & Updates

### 🔄 Update Everything

```bash
# 1. Update playbook repo
cd ~/repeatable-environment
git pull

# 2. Update dotfiles repo
cd ~/dotfiles
git pull

# 3. Re-run playbook
cd ~/repeatable-environment
ansible-playbook playbook.yml --ask-become-pass

# 4. Reload shell
exec $SHELL
```

### 🔄 Update Specific Components

#### Update Neovim Plugins
```bash
nvim
:Lazy sync
:Lazy update
```

#### Update Python
```bash
# List available versions
uv python list --all-versions

# Install new version
uv python install 3.15

# Update config
nano ~/.config/uv/config.toml
# Change: default = "3.15"
```

#### Update Node.js
```bash
# Install new version
fnm install 24

# Set as default
fnm default 24
```

#### Update Homebrew Packages (macOS)
```bash
brew update
brew upgrade
```

#### Update System Packages (Linux)
```bash
# Debian/Ubuntu
sudo apt update && sudo apt upgrade

# Arch
sudo pacman -Syu

# Fedora
sudo dnf upgrade
```

### 🔄 Sync Dotfiles Changes

**Scenario: You edited configs locally and want to sync to repo**

```bash
cd ~/dotfiles

# Check what changed
git status
git diff

# Commit and push
git add .
git commit -m "Update Ghostty theme"
git push

# Now other machines can pull changes
```

**Scenario: Pull changes from another machine**

```bash
cd ~/dotfiles
git pull --rebase
```

---

## Advanced Usage

### 🎯 Partial Installations

#### Install Only CLI Tools (No GUI)
```bash
ansible-playbook playbook.yml \
  --tags "common,fonts,neovim,python,nodejs" \
  --ask-become-pass
```

#### Install Only Development Tools
```bash
ansible-playbook playbook.yml \
  --tags "python,nodejs" \
  --ask-become-pass
```

#### Install Only Neovim Setup
```bash
ansible-playbook playbook.yml \
  --tags "neovim" \
  --ask-become-pass
```

### 🎯 Testing in Docker

**Test on Ubuntu:**
```bash
# Run Ubuntu container
docker run -it --rm ubuntu:22.04 bash

# Inside container:
apt update && apt install -y ansible git sudo
git clone <playbook-repo> /tmp/setup
cd /tmp/setup
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

**Test on Arch:**
```bash
docker run -it --rm archlinux bash

# Inside container:
pacman -Syu --noconfirm
pacman -S ansible git sudo --noconfirm
git clone <playbook-repo> /tmp/setup
cd /tmp/setup
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

### 🎯 Using on Multiple Machines

**Setup on Machine 1:**
```bash
# On first machine
cd ~/repeatable-environment
./setup.sh

# Customize configs
cd ~/dotfiles
# Edit files...
git add .
git commit -m "My custom setup"
git push
```

**Setup on Machine 2:**
```bash
# On second machine
cd ~
git clone <playbook-repo> repeatable-environment
cd repeatable-environment
./setup.sh

# Your custom dotfiles are automatically pulled!
```

### 🎯 Environment Variables

**Customize installation paths:**
```bash
# Override dotfiles location
ansible-playbook playbook.yml \
  -e "dotfiles_dir=$HOME/my-configs" \
  --ask-become-pass

# Skip GUI on specific run
ansible-playbook playbook.yml \
  -e "skip_gui=true" \
  --ask-become-pass
```

### 🎯 Dry Run (See What Would Change)

```bash
# Check mode - no changes made
ansible-playbook playbook.yml --check

# Diff mode - show what would change
ansible-playbook playbook.yml --check --diff
```

---

## 📚 Additional Resources

### Documentation
- **Ansible Docs**: https://docs.ansible.com/
- **NvChad**: https://nvchad.com/
- **Ghostty**: https://ghostty.org/
- **Neovide**: https://neovide.dev/
- **uv**: https://docs.astral.sh/uv/
- **fnm**: https://github.com/Schniz/fnm
- **Starship**: https://starship.rs/

### Repositories
- **Your Dotfiles**: https://github.com/buggerman/dotfiles
- **NvChad Starter**: https://github.com/NvChad/starter
- **Ghostty Shaders**: https://github.com/sahaj-b/ghostty-cursor-shaders

### Community
- **NvChad Discord**: https://discord.gg/gADmkJb9Fb
- **Neovim Reddit**: https://reddit.com/r/neovim

---

## 🆘 Getting Help

### Before Asking for Help

1. **Check this guide** - Most issues are covered here
2. **Read error messages** - They usually point to the problem
3. **Check GitHub Issues** - Someone may have had the same issue
4. **Google the error** - Often there's a StackOverflow answer

### Reporting Issues

When reporting an issue, include:

```
**Platform:** macOS 14.2 / Ubuntu 22.04 / WSL2 Ubuntu 22.04
**Ansible Version:** [output of `ansible --version`]
**Error Message:** [full error output]
**Steps to Reproduce:**
1.
2.
3.

**Expected:** What should happen
**Actual:** What actually happened
```

---

**Happy coding! 🚀**

*Last Updated: February 2026*
