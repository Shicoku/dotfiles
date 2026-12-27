
# ----------------------------------------
# Shared aliases
# ----------------------------------------

DOTFILES_DIR="$HOME/dotfiles"

if [ -f "$DOTFILES_DIR/shared/aliases/common.sh" ]; then
    source "$DOTFILES_DIR/shared/aliases/common.sh"
fi

# ----------------------------------------
# History
# ----------------------------------------

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=20000

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# ----------------------------------------
# Completion
# ----------------------------------------

autoload -Uz compinit
compinit

# ----------------------------------------
# Plugins
# ----------------------------------------

if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ----------------------------------------
# Oh My Posh
# ----------------------------------------

export PATH="$HOME/.local/bin:$PATH"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$HOME/.local/bin:$PATH"

if command -v oh-my-posh >/dev/null 2>&1; then
    eval "$(oh-my-posh init zsh --config "$HOME/.config/oh-my-posh/custom.omp.json")"
fi
