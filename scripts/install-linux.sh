
#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Installing dotfiles for Linux..."

# ----------------------------------------
# Backup directory
# ----------------------------------------

BACKUP_DIR="$HOME/.dotfiles-backup"
mkdir -p "$BACKUP_DIR"

# ----------------------------------------
# Dependencies
# ----------------------------------------

if ! command -v git >/dev/null 2>&1; then
    echo "Installing Git..."
    sudo apt-get update
    sudo apt-get install -y git
fi

if ! command -v curl >/dev/null 2>&1 || \
   ! command -v unzip >/dev/null 2>&1; then
    echo "Installing dependencies..."
    sudo apt-get update
    sudo apt-get install -y curl unzip
fi

# ----------------------------------------
# PATH
# ----------------------------------------

mkdir -p "$HOME/.local/bin"

export PATH="$HOME/.local/bin:$PATH"

# ----------------------------------------
# Oh My Posh
# ----------------------------------------

if ! command -v oh-my-posh >/dev/null 2>&1; then
    echo "Installing Oh My Posh..."

    curl -s https://ohmyposh.dev/install.sh |
        bash -s -- -d "$HOME/.local/bin"
else
    echo "Oh My Posh is already installed."
fi

# ----------------------------------------
# Backup and link helper
# ----------------------------------------

link_file() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"

    if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
        echo "Already linked: $target"
        return
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
        local backup="$BACKUP_DIR/$(basename "$target").$(date +%Y%m%d%H%M%S)"
        mv "$target" "$backup"
        echo "Backup: $target -> $backup"
    fi

    ln -s "$source" "$target"
    echo "Linked: $target"
}

# ----------------------------------------
# Git configuration
# ----------------------------------------

GIT_CONFIG="$DOTFILES_DIR/shared/git/.gitconfig"

if ! git config --global --get-all include.path 2>/dev/null |
    grep -Fxq "$GIT_CONFIG"; then

    git config --global --add include.path "$GIT_CONFIG"
    echo "Git configuration linked."
fi

# ----------------------------------------
# Bash configuration
# ----------------------------------------

link_file \
    "$DOTFILES_DIR/linux/bash/.bashrc" \
    "$HOME/.bashrc"

# ----------------------------------------
# Zsh configuration
# ----------------------------------------

link_file \
    "$DOTFILES_DIR/linux/zsh/.zshrc" \
    "$HOME/.zshrc"

# ----------------------------------------
# Oh My Posh theme
# ----------------------------------------

link_file \
    "$DOTFILES_DIR/custom.omp.json" \
    "$HOME/.config/oh-my-posh/custom.omp.json"

echo ""
echo "Installation completed!"
echo ""
echo "Restart your terminal or run:"
echo "  exec zsh"
echo "  exec bash"
