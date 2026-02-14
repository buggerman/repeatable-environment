# 🚀 Repeatable Development Environment

**Cross-platform Ansible playbook** for setting up a consistent development environment across **macOS**, **Linux**, and **WSL**.

Sets up: **Ghostty** terminal, **NvChad** (Neovim), **Neovide** (GUI Neovim), **uv** (Python), **fnm** (Node.js), **starship** prompt, and dotfiles.

---

## ✨ What This Does

This Ansible playbook automates the complete setup of your development environment:

### 🖥️ Applications Installed
- **Ghostty** - Modern terminal with custom cursor shaders
- **Neovide** - GUI Neovim with animated cursor effects
- **NvChad** - Feature-rich Neovim distribution (v2.5)

### 🛠️ Development Tools
- **uv** - Fast Python package and project manager (default: Python 3.14)
- **fnm** - Fast Node.js version manager (default: Node 22)
- **starship** - Minimal, blazing-fast shell prompt
- **eza**, **bat**, **ripgrep** - Modern CLI tools

### 📦 Configurations
- Clones your [dotfiles repo](https://github.com/buggerman/dotfiles)
- Clones [NvChad starter](https://github.com/NvChad/starter)
- Clones [ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders)
- Symlinks all configs to correct locations

---

## 🌍 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| **macOS** (Apple Silicon & Intel) | ✅ Fully supported | Via Homebrew |
| **Arch Linux / CachyOS** | ✅ Fully supported | Native packages |
| **Debian / Ubuntu** | ✅ Supported | Some tools built from source |
| **Fedora / RHEL** | ✅ Supported | Some tools built from source |
| **WSL (Ubuntu)** | ✅ Supported | GUI apps require WSLg (Windows 11) |
| **WSL (Other)** | ⚠️ Partial | May need adjustments |

---

## 📋 Prerequisites

### All Platforms
1. **Git** installed
2. **SSH key** added to GitHub (for dotfiles clone)
3. **Ansible** installed

### macOS
```bash
# Install Homebrew if not present
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Ansible
brew install ansible
```

### Arch Linux / CachyOS
```bash
sudo pacman -S ansible git
```

### Debian / Ubuntu
```bash
sudo apt update
sudo apt install ansible git python3-pip
```

### Fedora / RHEL
```bash
sudo dnf install ansible git python3-pip
```

### WSL (Ubuntu)
```bash
sudo apt update
sudo apt install ansible git python3-pip

# For GUI apps, ensure WSLg is working (Windows 11)
wsl --version  # Should show WSL 2 and WSLg support
```

---

## 🚀 Quick Start

### 1. Clone This Repository

```bash
git clone <this-repo-url> ~/repeatable-environment
cd ~/repeatable-environment
```

### 2. Review Variables

Edit `group_vars/all.yml` to customize:
- Python version (default: 3.14)
- Node.js version (default: 22)
- Git user info
- Skip GUI apps if needed

```bash
nano group_vars/all.yml
```

### 3. Run the Playbook

#### Full Installation (Everything)
```bash
ansible-playbook playbook.yml --ask-become-pass
```

#### Selective Installation (Tags)
```bash
# Install only CLI tools (no GUI)
ansible-playbook playbook.yml --tags "common,fonts,neovim,python,nodejs" --ask-become-pass

# Install only Neovim and Python
ansible-playbook playbook.yml --tags "neovim,python" --ask-become-pass

# Install everything except GUI apps
ansible-playbook playbook.yml --skip-tags "gui,terminal" --ask-become-pass
```

### 4. Reload Shell

```bash
exec $SHELL
```

### 5. Launch Applications

```bash
# Open Ghostty terminal
ghostty  # or launch from applications menu

# Open Neovim (plugins auto-install on first launch)
nvim

# Open Neovide (GUI Neovim)
neovide
```

---

## 🏷️ Available Tags

Use tags to control what gets installed:

| Tag | Description |
|-----|-------------|
| `common` | Essential CLI tools, dotfiles, shell config |
| `fonts` | Nerd Fonts (JetBrainsMono, Monaspace) |
| `terminal` | Ghostty terminal and cursor shaders |
| `neovim` | NvChad and Neovim setup |
| `gui` | Neovide (GUI Neovim) |
| `python` | uv and Python 3.14 |
| `nodejs` | fnm and Node.js 22 |

**Examples:**
```bash
# Everything
ansible-playbook playbook.yml --ask-become-pass

# Only terminal tools (no GUI)
ansible-playbook playbook.yml --tags "common,neovim,python,nodejs"

# Only GUI apps
ansible-playbook playbook.yml --tags "gui,terminal"

# Skip GUI on WSL without WSLg
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

---

## 🎯 What Gets Installed Where

### Dotfiles
```
~/dotfiles/                          # Your dotfiles repo
├── config/
│   ├── ghostty/config               → ~/.config/ghostty/config
│   ├── neovide/config.toml          → ~/.config/neovide/config.toml
│   ├── nvim/
│   │   ├── init.lua                 → ~/.config/nvim/init.lua
│   │   └── lua/
│   │       ├── neovide_settings.lua → ~/.config/nvim/lua/neovide_settings.lua
│   │       ├── chadrc.lua           → ~/.config/nvim/lua/chadrc.lua
│   │       ├── options.lua          → ~/.config/nvim/lua/options.lua
│   │       ├── mappings.lua         → ~/.config/nvim/lua/mappings.lua
│   │       └── autocmds.lua         → ~/.config/nvim/lua/autocmds.lua
│   ├── starship/starship.toml       → ~/.config/starship.toml
│   └── uv/config.toml               → ~/.config/uv/config.toml
└── zsh/.zshrc                       → ~/.zshrc
```

### Cloned Repos
```
~/.config/nvim/                      # NvChad starter
~/.config/ghostty/shaders/ghostty-cursor-shaders/  # Cursor effects
```

### Binaries
- **macOS**: Via Homebrew in `/opt/homebrew/bin/`
- **Linux**: System packages + `~/.cargo/bin/` + `~/.local/bin/`

---

## 🐛 Troubleshooting

### macOS: Command not found after install
```bash
# Reload shell
exec $SHELL

# Or manually source
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### Linux: Ansible module not found
```bash
# Install Ansible Galaxy collections
ansible-galaxy collection install community.general
```

### WSL: GUI apps not working
```bash
# Check WSLg support (Windows 11)
wsl --version

# Test X server
wslview https://example.com  # Should open in Windows browser

# If not working, skip GUI apps
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

### Neovim plugins not installing
```bash
# Open Neovim and wait
nvim

# Or manually trigger lazy.nvim
nvim --headless "+Lazy! sync" +qa
```

### Ghostty shader not loading
```bash
# Check shader path in config
cat ~/.config/ghostty/config | grep custom-shader

# Should be relative path:
# custom-shader = "./shaders/ghostty-cursor-shaders/cursor_warp.glsl"
```

### uv or fnm not in PATH
```bash
# Reload shell
exec $SHELL

# Check if tools are installed
which uv
which fnm

# Manually add to PATH if needed (already in .zshrc)
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
```

---

## 🔧 Customization

### Change Python Version
Edit `group_vars/all.yml`:
```yaml
python_version: "3.12"  # Change from 3.14
```

### Change Node.js Version
Edit `group_vars/all.yml`:
```yaml
nodejs_version: "20"  # Change from 22
```

### Skip GUI Apps on Headless Server
```bash
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

### Use Different Dotfiles Repo
Edit `group_vars/all.yml`:
```yaml
dotfiles_repo: "git@github.com:yourusername/dotfiles.git"
```

---

## 📦 Repository Structure

```
repeatable-environment/
├── ansible.cfg           # Ansible configuration
├── playbook.yml          # Main orchestration playbook
├── inventory/
│   └── localhost         # Local host inventory
├── group_vars/
│   └── all.yml           # Global variables
└── roles/
    ├── common/           # Dotfiles, shell, essential tools
    ├── fonts/            # Nerd Fonts installation
    ├── terminal/         # Ghostty + cursor shaders
    ├── neovim/           # NvChad setup
    ├── gui/              # Neovide installation
    ├── python/           # uv + Python 3.14
    └── nodejs/           # fnm + Node.js 22
```

---

## 🔄 Updating Your Environment

### Update Everything
```bash
cd ~/repeatable-environment
git pull
ansible-playbook playbook.yml --ask-become-pass
```

### Update Only Dotfiles
```bash
cd ~/dotfiles
git pull
bash bootstrap.sh  # macOS only, or re-run Ansible
```

### Update Specific Tool
```bash
# Update only Python setup
ansible-playbook playbook.yml --tags "python"

# Update only Neovim
ansible-playbook playbook.yml --tags "neovim"
```

---

## 🧪 Testing on a Fresh System

### macOS (Virtual Machine or New Mac)
```bash
# 1. Install Ansible
brew install ansible

# 2. Clone and run
git clone <this-repo> ~/repeatable-environment
cd ~/repeatable-environment
ansible-playbook playbook.yml --ask-become-pass
```

### Linux (Docker Container)
```bash
# Test in Ubuntu container
docker run -it --rm ubuntu:22.04 bash

# Inside container:
apt update && apt install -y ansible git
git clone <this-repo> /tmp/repeatable-environment
cd /tmp/repeatable-environment
ansible-playbook playbook.yml --skip-tags "gui,terminal"
```

---

## 📚 Related Repositories

- **Dotfiles**: [buggerman/dotfiles](https://github.com/buggerman/dotfiles)
- **NvChad Starter**: [NvChad/starter](https://github.com/NvChad/starter)
- **Ghostty Shaders**: [sahaj-b/ghostty-cursor-shaders](https://github.com/sahaj-b/ghostty-cursor-shaders)

---

## 🧑‍💻 Author

**buggerman**
- 📧 11626756+buggerman@users.noreply.github.com
- 💻 GitHub: [buggerman](https://github.com/buggerman)

---

## 🪄 License

MIT

---

**One playbook. Three platforms. Zero hassle.**
