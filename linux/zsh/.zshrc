# Load shared aliases
DOTFILES_DIR="$HOME/dotfiles"

if [ -f "$DOTFILES_DIR/shared/aliases/common.sh" ]; then
    source "$DOTFILES_DIR/shared/aliases/common.sh"
fi

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=20000

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# Completion
autoload -Uz compinit
compinit

# Plugins
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Prompt
autoload -Uz colors
colors
# Starship
eval "$(starship init zsh)"
# PROMPT='%F{cyan}%n@%m%f:%F{blue}%~%f %# '
