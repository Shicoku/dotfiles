
#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Installing dotfiles for Linux..."

# Backup directory
BACKUP_DIR="$HOME/.dotfiles-backup"
mkdir -p "$BACKUP_DIR"

# Backup and link helper
link_file() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"

    if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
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

# Git configuration
GIT_CONFIG="$DOTFILES_DIR/shared/git/.gitconfig"
git config --global --get-all include.path 2>/dev/null |
    grep -Fxq "$GIT_CONFIG" || git config --global --add include.path "$GIT_CONFIG"

# Bash configuration
link_file "$DOTFILES_DIR/linux/bash/.bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/linux/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/linux/starship/starship.toml" "$HOME/.config/starship.toml"

echo "Installation completed!"
echo "Restart your terminal or run: source ~/.zshrc"
