# Aliases and helpers that are safe on any Mac, including one whose ~/.zshrc is
# managed by someone else. No PATH changes, credentials, or company settings.
# Load it from ~/.zshrc:
#   [ -f "$HOME/dotfiles/zsh/shared.zsh" ] && source "$HOME/dotfiles/zsh/shared.zsh"

# Zsh
alias r='source ~/.zshrc'

# Git
alias gs='git status'
alias gcd='git checkout develop'
alias gcm='git checkout main'
alias gmd="git merge develop"

# Faster git switching
alias gsw='git switch'
alias gswc='git switch -c'
alias gco='git checkout'
alias gcb='git checkout -b'

# Smart branch switching - prioritizes recent branches
git-branch-recent() {
  if [ -z "$1" ]; then
    echo "Recent branches:"
    git for-each-ref --sort=-committerdate refs/heads/ --format='%(refname:short) %(committerdate:relative)'
  else
    git switch "$1" 2>/dev/null || git checkout "$1"
  fi
}
alias gbr='git-branch-recent'

# Common
alias json="pbpaste | jq '.'"

# Bun
alias bt='bun typecheck'
alias bd='bun dev'
alias bi='bun install'

# An existing `z` alias would break the function definition below.
unalias z 2>/dev/null

# Zoxide - Lazy loaded
z() {
  unfunction "$0"
  if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    $0 "$@"
  else
    echo "zoxide not installed" >&2
    return 1
  fi
}
alias j='z'
