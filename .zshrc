export PATH="$HOME/.local/bin:$PATH"
setopt interactivecomments

eval "$(starship init zsh)"

# alias
alias ls='ls -G'
alias history='history 0 | fzf'
alias ghqcd='cd "$(ghq list --full-path | fzf --layout=reverse)"'
alias k='kubectl'

# zsh plugins
if type brew &>/dev/null; then
    FPATH=$(brew --prefix)/share/zsh-completions:$FPATH
    autoload -Uz compinit
    compinit
    source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    # zsh-syntax-highlighting は最後に読み込む
    source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# kubectl
command -v kubectl &>/dev/null && source <(kubectl completion zsh)

# Haskell (ghcup)
[ -f "$HOME/.ghcup/env" ] && source "$HOME/.ghcup/env"

# 個人設定
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
