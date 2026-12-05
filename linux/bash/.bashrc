
# Load shared aliases
DOTFILES_DIR="$HOME/dotfiles"

if [ -f "$DOTFILES_DIR/shared/aliases/common.sh" ]; then
    source "$DOTFILES_DIR/shared/aliases/common.sh"
fi

# Bash history
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# Better completion
shopt -s checkwinsize

# Oh My Posh
export PATH="$HOME/.local/bin:$PATH"

if command -v oh-my-posh >/dev/null 2>&1; then
    eval "$(oh-my-posh init bash --config "$HOME/.config/oh-my-posh/custom.omp.json")"
fi

# Colored output
alias grep='grep --color=auto'
alias diff='diff --color=auto'
