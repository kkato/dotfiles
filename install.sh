#!/bin/bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Homebrew
if ! command -v brew &>/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# パッケージ
brew install starship zsh-completions zsh-autosuggestions zsh-syntax-highlighting \
    ghq fzf jq watch gh go
brew install --cask ghostty

# Claude Code / Codex CLI
command -v claude &>/dev/null || curl -fsSL https://claude.ai/install.sh | sh
command -v codex &>/dev/null || curl -fsSL https://chatgpt.com/codex/install.sh | sh

# シンボリックリンク（既存ファイルは上書き）
link() {
    local target="${2:-$1}"
    mkdir -p "$(dirname "$HOME/$target")"
    rm -rf "$HOME/$target"
    ln -s "$DOTFILES_DIR/$1" "$HOME/$target"
    echo "Linked: ~/$target"
}

link .zshrc
link .gitconfig
link .config/starship.toml
link .config/ghostty/config
link .codex/AGENTS.md
link .codex/AGENTS.md .claude/CLAUDE.md
link .claude/settings.json
link .claude/statusline.sh
bash "$DOTFILES_DIR/scripts/configure-codex-statusline.sh"

echo "Done. Run: source ~/.zshrc"
