#!/bin/bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

links=(
  ".config:.config"
  ".editorconfig:.editorconfig"
  ".gitignore:.gitignore"
  ".tmux.conf:.tmux.conf"
  ".zprofile:.zprofile"
  ".zshrc:.zshrc"
  ".claude/agents:.claude/agents"
  ".claude/commands:.claude/commands"
  ".claude/skills:.claude/skills"
  ".claude/settings.json:.claude/settings.json"
  ".claude/statusline-command.sh:.claude/statusline-command.sh"
  "agents/AGENTS.md:.claude/CLAUDE.md"
)

link() {
  local source="$DOTFILES_DIR/$1"
  local target="$HOME/$2"

  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    echo "✓ $2"
    return
  fi

  mkdir -p "$(dirname "$target")"
  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "${target}.backup"
  fi
  ln -s "$source" "$target"
  echo "→ $2"
}

command -v brew &> /dev/null || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv bash)"
fi
brew bundle --file="$DOTFILES_DIR/Brewfile"

[[ -d "$HOME/.oh-my-zsh" ]] || sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
[[ -d "$HOME/.tmux/plugins/tpm" ]] || git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

for entry in "${links[@]}"; do
  link "${entry%%:*}" "${entry#*:}"
done

export NVM_DIR="$HOME/.config/nvm"
mkdir -p "$NVM_DIR"
NVM_SH="$(brew --prefix nvm)/nvm.sh" bash -c 'source "$NVM_SH" --no-use; nvm version 25 > /dev/null || nvm install 25'

bat cache --build

defaults write -g InitialKeyRepeat -float 10.0
defaults write -g KeyRepeat -float 1.0

echo "Done. Restart your shell, and log out and back in for key repeat changes."
