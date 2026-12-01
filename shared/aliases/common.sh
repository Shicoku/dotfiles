
# Navigation
alias ..='cd ..'
alias ...='cd ../..'

# Listing
alias ll='ls -lah'
alias la='ls -A'

# Git
alias gs='git status -sb'
alias gl='git log --oneline --graph --decorate -15'
alias gp='git push'
alias gpl='git pull'


# Clear terminal
alias c='clear'

# Git repository root
croot() {
    local root
    root=$(git rev-parse --show-toplevel 2>/dev/null) || return 1
    cd "$root"
}
